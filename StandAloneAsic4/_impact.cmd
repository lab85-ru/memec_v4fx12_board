setPreference -pref UserLevel:EXPERT
setPreference -pref MessageLevel:DETAILED
setPreference -pref ConcurrentMode:FALSE
setPreference -pref UseHighz:FALSE
setPreference -pref ConfigOnFailure:STOP
setPreference -pref StartupCLock:AUTO_CORRECTION
setPreference -pref AutoSignature:FALSE
setPreference -pref KeepSVF:FALSE
setPreference -pref svfUseTime:FALSE
setPreference -pref UserLevel:EXPERT
setPreference -pref MessageLevel:DETAILED
setPreference -pref ConcurrentMode:FALSE
setPreference -pref UseHighz:FALSE
setPreference -pref ConfigOnFailure:STOP
setPreference -pref StartupCLock:AUTO_CORRECTION
setPreference -pref AutoSignature:FALSE
setPreference -pref KeepSVF:FALSE
setPreference -pref svfUseTime:FALSE
setMode -bs
setPreference -pref UserLevel:Novice
setMode -pff
addConfigDevice -size 0 -name "xcf08p" -path "D:\Devel\MEMEC_FX12LC\StandAloneAsic4/"
setAttribute -configdevice -attr size -value "0"
setAttribute -configdevice -attr reseveSize -value "0"
setSubmode -pffserial
setAttribute -configdevice -attr activeCollection -value "asic4"
addCollection -name "asic4"
addDesign -version 0 -name "0"
addDeviceChain -index 0
addDevice -position 1 -file "D:\Devel\MEMEC_FX12LC\StandAloneAsic4\asic4.bit"

addPromDevice -position 1 -size 0 -name "xcf08p"
setAttribute -configdevice -attr fileFormat -value "mcs"
setAttribute -configdevice -attr swapBit -value "FALSE"
setAttribute -configdevice -attr fillValue -value "FF"
setAttribute -collection -attr dir -value "UP"
setMode -mpm
setMode -cf
setMode -dtconfig
setMode -bsfile
setMode -sm
setMode -ss
setMode -bs
addDevice -position 1 -part "xcf08p"
setAttribute -position 1 -attr configFileName -value "D:\Devel\MEMEC_FX12LC\StandAloneAsic4\asic4.mcs"

addDevice -position 2 -file "D:\Devel\MEMEC_FX12LC\V4FX12_LC_ADSC\projnav\asic4.bit"

setMode -bs
setMode -bs
setMode -ss
setMode -sm
setMode -bsfile
setMode -dtconfig
setMode -cf
setMode -mpm
setMode -pff
setCurrentDeviceChain -index 0
setMode -bs
setMode -pff
setMode -bs
setCable -port auto
Program -p 2 -v 
Verify -p 2 
e -position 1 -attr devicePartName -value "xcf08p"
setAttribute -position 1 -attr configFileName -value "D:\Devel\MEMEC_FX12LC\BitDownloads\memec_prom.mcs"
Program -p 1 -e -v 
