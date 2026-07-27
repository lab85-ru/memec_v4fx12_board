-- If you see error messages concerning missing libraries for 
-- XilinxCoreLib, unisims, or simprims, you may not have set 
-- up your ModelSim environment correctly.  See the Xilinx 
-- Support Website for instructions telling how to compile 
-- these libraries.

vlib work
vcom -93 -nowarn 1 conv_pkg.vhd
vcom -93 -nowarn 1 synth_reg.vhd
vcom -93 -nowarn 1 synth_reg_w_init.vhd
vcom -93 -nowarn 1 xlclkprobe.vhd
vcom -93 -nowarn 1 xlclockdriver.vhd
vcom -93 -nowarn 1 xlclockgenerator.vhd
vcom -93 -nowarn 1 xlsl2slv.vhd
vcom -93 -nowarn 1 xlslv2sl.vhd
vcom -93 -nowarn 1 xlslicer.vhd
vcom -93 -nowarn 1 xlcast.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_concat.vhd
vcom -93 -nowarn 1 xlconstant.vhd
vcom -93 -nowarn 1 xlconvert.vhd
vcom -93 -nowarn 1 xlinv.vhd
vcom -93 -nowarn 1 xlregister.vhd
vcom -93 -nowarn 1 xlslice.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_adc1_p160_analog1.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_phase_accumulator.vhd
vcom -93 -nowarn 1 xlrelational.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_phase_accumulator_x_0.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_waveform_storage_rom.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen.vhd
vcom -93 -nowarn 1 DAC902.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper.vhd
vcom -93 -nowarn 1 xlusamp.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_dac1_p160_analog.vhd
vcom -93 -nowarn 1 synth_addsub.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_addsub.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_mult.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem1.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem10.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem2.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem3.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem4.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem5.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem6.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem7.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem8.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_subsystem9.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_transposed_fir_11.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_clock_driver.vhd
vcom -93 -nowarn 1 waveform_generator_w_transposed_w_analog_clk_wrapper.vhd
