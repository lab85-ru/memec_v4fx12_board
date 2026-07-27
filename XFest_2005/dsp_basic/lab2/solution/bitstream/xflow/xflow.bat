@ECHO OFF
@REM ###########################################
@REM # Script file to run the flow 
@REM # 
@REM ###########################################
@REM #
@REM # Command line for ngdbuild
@REM #
ngdbuild -p xc3s400-4pq208 -nt timestamp -intstyle xflow C:\My_Documents\Insight\DSP\XFEST_05\revisions\release_april_7\2005\xfest\dsp_basic\lab2\solution\bitstream\xflow/waveform_generator_w_transposed_w_analog_clk_wrapper.ngc waveform_generator_w_transposed_w_analog_clk_wrapper.ngd 

@REM #
@REM # Command line for map
@REM #
map -o waveform_generator_w_transposed_w_analog_clk_wrapper_map.ncd -intstyle xflow waveform_generator_w_transposed_w_analog_clk_wrapper.ngd waveform_generator_w_transposed_w_analog_clk_wrapper.pcf 

@REM #
@REM # Command line for par
@REM #
par -w -ol std -intstyle xflow waveform_generator_w_transposed_w_analog_clk_wrapper_map.ncd waveform_generator_w_transposed_w_analog_clk_wrapper.ncd waveform_generator_w_transposed_w_analog_clk_wrapper.pcf 

@REM #
@REM # Command line for post_par_trce
@REM #
trce -e 3 -intstyle xflow -xml waveform_generator_w_transposed_w_analog_clk_wrapper.twx waveform_generator_w_transposed_w_analog_clk_wrapper.ncd waveform_generator_w_transposed_w_analog_clk_wrapper.pcf 

@REM #
@REM # Command line for bitgen
@REM #
bitgen -l -w -m -intstyle xflow waveform_generator_w_transposed_w_analog_clk_wrapper.ncd 

