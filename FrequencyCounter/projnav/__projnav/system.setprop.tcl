cd ..
load xmp system.xmp
set xpsArch [xget arch]
if { $xpsArch != "virtex4" } {
   puts "WARNING: Archtitecture information stored in XPS source does not match with current Device Family in ISE. "
   xset arch virtex4
}
set xpsDev [xget dev]
if { $xpsDev != "xc4vfx12" } {
   puts "WARNING: Device information stored in XPS source does not match with current Device in ISE"
xset dev xc4vfx12
}
set xpsPkg [xget package]
if { $xpsPkg != "ff668" } {
   puts "WARNING: Package information stored in XPS source does not match with current Device Package in ISE"
xset package ff668
}
set xpsSpd [xget speedgrade]
if { $xpsSpd != "-10" } {
   puts "WARNING: SpeedGrade information stored in XPS source does not match with current Device SpeedGrade in ISE"
xset speedgrade -10
}
xset hier sub
xset topinst system_i
#default language
xset pnproj nplfile
xset synproj xst
xset intstyle ise
save proj
exit
