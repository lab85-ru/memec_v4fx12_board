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
setCable -port auto
Identify
setMode -pff
setMode -bs
addDevice -position 2 -file "D:\Devel\MEMEC_FX12LC\Simon_TimeOfDay\implementation\download.bit"
deleteDevice -position 3
setMode -pff
setMode -pff
setMode -pff
addConfigDevice -size 1024 -name "xcf08p" -path "d:\devel\memec_fx12lc\simon_timeofday\projnav/"
setSubmode -pffserial
addPromDevice -position 1 -size -1 -name "xcf08p"
setMode -pff
setSubmode -pffserial
setAttribute -configdevice -attr size -value "0"
addCollection -name "Untitled"
setAttribute -collection -attr dir -value "UP"
addDesign -version 0 -name "0000"
addDeviceChain -index 0
addDevice -position 1 -file "D:\Devel\MEMEC_FX12LC\Simon_TimeOfDay\implementation\download.bit"
setCurrentDesign -version 0
setMode -pff
setAttribute -configdevice -attr fillValue -value "FF"
setAttribute -configdevice -attr fileFormat -value "mcs"
setAttribute -collection -attr dir -value "UP"
setAttribute -configdevice -attr path -value "d:\devel\memec_fx12lc\simon_timeofday\projnav/"
setAttribute -collection -attr name -value "Untitled"
generate
setCurrentDesign -version 0
setCurrentDesign -version 0
setCurrentDesign -version 0
setCurrentDesign -version 0
setCurrentDesign -version 0
setMode -bs
setAttribute -position 1 -attr devicePartName -value "xcf08p"
setAttribute -position 1 -attr configFileName -value "D:\Devel\MEMEC_FX12LC\Simon_TimeOfDay\projnav\Untitled.mcs"
Program -p 1 -e -v 
