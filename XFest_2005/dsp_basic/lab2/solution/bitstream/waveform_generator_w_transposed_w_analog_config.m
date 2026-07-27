
function waveform_generator_w_transposed_w_analog_config(this_block)
  this_block.setTopLevelLanguage('VHDL');

  this_block.setEntityName('bb_1113108500_waveform_generator_w_transposed_w_analog');
  this_block.addSimulinkInport('p160_adc1_data');
  this_block.port('p160_adc1_data').useHDLVector(true);

  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');
  this_block.addSimulinkOutport('p160_dac1_refselect');
  this_block.port('p160_dac1_refselect').useHDLVector(false);
  this_block.port('p160_dac1_refselect').setType('UFix_1_0');

  this_block.tagAsCombinational;

% -----------------------------
  % Do input type checking, and dynamic output type and 
  % generic setup here.
  if (this_block.inputTypesKnown)
    if (~ strcmp('UFix_12_0', this_block.port('p160_adc1_data').type))
      this_block.setError('Input data type for port "p160_adc1_data" must be "UFix_12_0".');
    end
  end

% -----------------------------

% -----------------------------
% Do input rate checking here.
  if (this_block.inputRatesKnown)
    if (this_block.port('p160_adc1_data').rate ~= 2)
      this_block.setError('Rate for port "p160_adc1_data" must be 2.');
    end
  end

% -----------------------------

% -----------------------------
% Set output rates here.
  this_block.port('p160_adc1_clk').setRate(1);
  this_block.port('p160_adc1_fssel').setRate(2);
  this_block.port('p160_adc1_oen').setRate(2);
  this_block.port('p160_adc1_refsel').setRate(2);
  this_block.port('p160_dac1_clk').setRate(2);
  this_block.port('p160_dac1_clk_180').setRate(2);
  this_block.port('p160_dac1_data').setRate(2);
  this_block.port('p160_dac1_pd').setRate(2);
  this_block.port('p160_dac1_refselect').setRate(2);


% -----------------------------
% Set up clocks and clock enables here.
  this_block.addClkCEPair('clk_2_sg', 'ce_2_sg', 2);
  this_block.addClkCEPair('clk_sg', 'ce_sg', 1);


% -----------------------------
% Set up vhdl/verilog files here.
  this_block.addFile('bitstream/temp/bb_1113108500.vhd');


% -----------------------------
% Set up .edn, .mif, .coe, ... files here.
  this_block.addFile('bitstream/temp/accumulator_spartan3_7_0_2c941b68774eb9ea.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_03a79fb3fdd760f2.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_1f0a10888efc3008.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_286987786e60d22f.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_6aefb676aff84104.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_a797869ef7c4506c.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_b0393b040a7a2239.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_b9ea848f7e94e655.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_dc9bb285e32450cf.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_dd300a6a577a9d28.edn');
  this_block.addFile('bitstream/temp/adder_subtracter_spartan3_7_0_df333c257a586c56.edn');
  this_block.addFile('bitstream/temp/multiplier_spartan3_7_0_5939b28e5fa10f32.edn');
  this_block.addFile('bitstream/temp/single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95.edn');
  this_block.addFile('bitstream/temp/waveform_generator_w_transposed_w_analog_Arbitrary_Waveform_Gen_Waveform_storage_ROM.coe');
  this_block.addFile('bitstream/temp/waveform_generator_w_transposed_w_analog_Arbitrary_Waveform_Gen_Waveform_storage_ROM.mif');

