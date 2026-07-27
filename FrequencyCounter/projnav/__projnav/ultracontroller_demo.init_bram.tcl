cd ..
load xmp system.xmp
if { [catch {run init_bram} result] } {
 exit -1
}
exit 0
