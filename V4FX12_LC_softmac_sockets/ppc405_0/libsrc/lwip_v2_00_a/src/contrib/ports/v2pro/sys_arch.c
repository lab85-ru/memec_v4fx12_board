#include "xmk.h"

#include "arch/sys_arch.h"
#include "lwip/debug.h"

#include <errno.h>
#include <sys/time.h>
#include <sys/types.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>

#include "lwip/sys.h"
#include "lwip/opt.h"
#include "lwip/stats.h"
#include "errno.h"

#define SYS_MBOX_SIZE   100
#define SYS_SEM_MAX     25
#define SYS_MBOX_MAX    25
#define SYS_THREAD_MAX  25

#define SEM_FREE   0xffffffff
#define TID_FREE   0xffffffff

//static struct sys_thread *threads = NULL;

struct sys_mbox_msg {
    struct sys_mbox_msg *next;
    void *msg;
};

struct sys_mbox_s {
    u8_t  used;
    u16_t first, last;
    void *msgs[SYS_MBOX_SIZE];
    sem_t mail;
    sem_t mutex;
};

struct thread_start_param {
    struct sys_thread *thread;
    void (* function)(void *);
    void *arg;
};

struct sys_thread {
    struct sys_timeouts timeouts;
    pthread_t tid;
    struct thread_start_param tp;
};

/* Static allocations */
sem_t           lwip_sem[SYS_SEM_MAX];
struct sys_mbox_s      lwip_mbox[SYS_MBOX_MAX];
struct sys_thread    lwip_thread[SYS_THREAD_MAX];

/* Declarations */

/*-----------------------------------------------------------------------------------*/
/* Definitions                                                                       */
/*-----------------------------------------------------------------------------------*/

/*-----------------------------------------------------------------------------------*/
void lwip_sys_init ()
{
    int i;

    /* Initialize semaphores */
    for (i = 0; i < SYS_SEM_MAX; i++)
        lwip_sem[i] = SEM_FREE;

    /* Initialize mailboxes */
    for (i = 0; i < SYS_MBOX_MAX; i++)
        lwip_mbox[i].used = 0;

    /* Initialize threads */
    for (i = 0; i < SYS_THREAD_MAX; i++)
        lwip_thread[i].tid = TID_FREE;

    /* Other initialization */

}

/*-----------------------------------------------------------------------------------*/
sys_sem_t
sys_sem_new (u8_t count)
{
    int i;
    
    for (i = 0; i < SYS_SEM_MAX; i++)
        if (lwip_sem[i] == SEM_FREE)
            break;

    if (i == SYS_SEM_MAX) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_sem_new: Error --  Out of semaphore resources"));
        return SYS_SEM_NULL;
    }
    
    if (sem_init (&lwip_sem[i], 0, count) < 0 ) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_sem_new: Error while initializing semaphore 1: %d", errno));
        return SYS_SEM_NULL;
    }
    
#if SYS_STATS
  lwip_stats.sys.sem.used++;
  if (lwip_stats.sys.sem.used > lwip_stats.sys.sem.max) {
    lwip_stats.sys.sem.max = lwip_stats.sys.sem.used;
  }
#endif /* SYS_STATS */

    return &lwip_sem[i];
}
/*-----------------------------------------------------------------------------------*/
u32_t
sys_arch_sem_wait (sys_sem_t sem, u32_t timeout)
{
    if (timeout) {                                                      /* Try to acquire the semaphore within timeout. If not return */
        if (!sem_timedwait (sem, timeout))                              /* sem_timedwait returns 0 on success */
            return timeout;
        else {
            /* LWIP_DEBUGF(SYS_DEBUG, ("sys_arch_sem_wait: sem_timedwait ran into error: %d", errno)); */
            return SYS_ARCH_TIMEOUT;
        }
    } else 
        sem_wait (sem);
    
    return 0;
}
/*-----------------------------------------------------------------------------------*/
void
sys_sem_signal (sys_sem_t sem)
{
    sem_post (sem);
}
/*-----------------------------------------------------------------------------------*/
void
sys_sem_free (sys_sem_t sem)
{
    if (*sem != SEM_FREE) { 
#if SYS_STATS
    lwip_stats.sys.sem.used--;
#endif /* SYS_STATS */
        sem_destroy (sem);
        *sem = SEM_FREE;
    } 
}
/*-----------------------------------------------------------------------------------*/
sys_mbox_t
sys_mbox_new ()
{
    int i;
    sys_mbox_t  mbox;

    for (i = 0; i < SYS_MBOX_MAX; i++)
        if (!lwip_mbox[i].used)
            break;

    if (i == SYS_MBOX_MAX) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_mbox_new: Error - Out of mailbox resources."));
        return SYS_MBOX_NULL;
    }
    
    mbox = &lwip_mbox[i];
    mbox->first = mbox->last = 0;

    if (sem_init (&mbox->mail, 0, 0) < 0 ) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_mbox_new: Error - While initializing semaphore 'mail': %d.", errno));
        return SYS_MBOX_NULL;
    }

    if (sem_init (&mbox->mutex, 0, 1) < 0 ) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_mbox_new: Error - While initializing semaphore 'mutex': %d.", errno));
        return SYS_MBOX_NULL;
    }
    mbox->used = 1;

#if SYS_STATS
    lwip_stats.sys.mbox.used++;
    lwip_stats.sys.sem.used += 2;
    if (lwip_stats.sys.mbox.used > lwip_stats.sys.mbox.max) {
       lwip_stats.sys.mbox.max = lwip_stats.sys.mbox.used;
    }
#endif /* SYS_STATS */
  
    return mbox;
}
/*-----------------------------------------------------------------------------------*/
void
sys_mbox_free (sys_mbox_t mbox)
{
    if(mbox != SYS_MBOX_NULL) {
#if SYS_STATS
    lwip_stats.sys.mbox.used--;
    lwip_stats.sys.sem.used -= 2;
#endif /* SYS_STATS */
        sem_wait (&mbox->mutex);
        sem_destroy (&mbox->mail);
        sem_destroy (&mbox->mutex);
        mbox->used = 0;
    }
}
/*-----------------------------------------------------------------------------------*/
void
sys_mbox_post (sys_mbox_t mbox, void *msg)
{
    u8_t first;
  
    if (sem_wait(&mbox->mutex)) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_mbox_post: Error - While locking mutex for mbox: %d", errno));
        return;
    }
  
    mbox->msgs[mbox->last] = msg;

    if(mbox->last == mbox->first) 
        first = 1;
    else 
        first = 0;
    
    mbox->last++;
    if(mbox->last == SYS_MBOX_SIZE) 
        mbox->last = 0;
    
    if(first) 
        sem_post (&mbox->mail);
      
    sem_post (&mbox->mutex);
}
/*-----------------------------------------------------------------------------------*/
u32_t
sys_arch_mbox_fetch (sys_mbox_t mbox, void **msg, u32_t timeout)
{
    u32_t time = 1;
  
    /* The mutex lock is quick so we don't bother with the timeout
       stuff here. */
    sem_wait (&mbox->mutex);
  
    while(mbox->first == mbox->last) {
        sem_post (&mbox->mutex);
        
        /* We block while waiting for a mail to arrive in the mailbox. We
           must be prepared to timeout. */
        if (timeout) {                                                      /* Try to acquire the semaphore within timeout. If not return */
            if (sem_timedwait (&mbox->mail, timeout)) {
                /* LWIP_DEBUGF(SYS_DEBUG, ("sys_arch_mbox_fetch: sem_timedwait ran into error: %d", errno)); */
                return SYS_ARCH_TIMEOUT;
            }

        } else 
            sem_wait (&mbox->mail);
        
        sem_wait (&mbox->mutex);
    }
  
    if(msg != NULL) {
        *msg = mbox->msgs[mbox->first];
    }
    
    mbox->first++;
    if(mbox->first == SYS_MBOX_SIZE) {
        mbox->first = 0;
    }    
  
    sem_post (&mbox->mutex);
  
    return time;
}
/*-----------------------------------------------------------------------------------*/
static struct sys_thread *
current_thread (void)
{
    int i;
    pthread_t me;

    me = pthread_self ();

    for (i = 0; i < SYS_THREAD_MAX; i++) {
        if (lwip_thread[i].tid == me)
            return &lwip_thread[i];
    }

    LWIP_DEBUGF(SYS_DEBUG, ("current_thread: Error - could not find current thread"));
    abort();
}
/*-----------------------------------------------------------------------------------*/

static void *
thread_start(void *arg)
{
    struct thread_start_param *tp = arg;
    tp->function(tp->arg);
    tp->thread->tid = TID_FREE;                         /* Free up the thread structure */
    return NULL;
}
/*-----------------------------------------------------------------------------------*/
sys_thread_t
sys_thread_new(void (* function)(void *arg), void *arg, int prio)
{
    int i, ret;
    sys_thread_t thread;

    for (i = 0; i < SYS_THREAD_MAX; i++)
        if (lwip_thread[i].tid == TID_FREE)
            break;

    if (i == SYS_THREAD_MAX) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_thread_new: Out of lwip thread structures"));
        return thread;
    }

    thread = &lwip_thread[i];

    thread->timeouts.next = NULL; 
    thread->tp.function = function;
    thread->tp.arg = arg;
    thread->tp.thread = thread;

    if((ret = pthread_create(&(thread->tid), NULL, thread_start, &(thread->tp))) != 0) {
        LWIP_DEBUGF(SYS_DEBUG, ("sys_thread_new: Error in pthread_create: %d", ret));
        abort();
    }

    return thread;
    
}
/*-----------------------------------------------------------------------------------*/
struct sys_timeouts *
sys_arch_timeouts(void)
{
    struct sys_thread *thread;
  
    thread = current_thread();
    return &thread->timeouts;  
}
/*-----------------------------------------------------------------------------------*/


/*
 * This optional function does a "fast" critical region protection and returns
 * the previous protection level. This function is only called during very short
 * critical regions. An embedded system which supports ISR-based drivers might
 * want to implement this function by disabling interrupts. Task-based systems
 * might want to implement this by using a mutex or disabling tasking. This
 * function should support recursive calls from the same task or interrupt. In
 * other words, sys_arch_protect() could be called while already protected. In
 * that case the return value indicates that it is already protected.
 * sys_arch_protect() is only required if your port is supporting an operating
 * system.
 */

/*
sys_prot_t sys_arch_protect (void)
{
}
*/

/*
 * This optional function does a "fast" set of critical region protection to the
 * value specified by pval. See the documentation for sys_arch_protect() for
 * more information. This function is only required if your port is supporting
 * an operating system.
 */
/* void sys_arch_unprotect(sys_prot_t pval) */


