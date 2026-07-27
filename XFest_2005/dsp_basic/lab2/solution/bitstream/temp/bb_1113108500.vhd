
-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
package bb_1113108500_conv_pkg is
    constant simulating : boolean := false
      -- synopsys translate_off
        or true
      -- synopsys translate_on
    ;
    constant xlUnsigned : integer := 1;
    constant xlSigned : integer := 2;
    constant xlWrap : integer := 1;
    constant xlSaturate : integer := 2;
    constant xlTruncate : integer := 1;
    constant xlRound : integer := 2;
    constant xlRoundBanker : integer := 3;
    constant xlAddMode : integer := 1;
    constant xlSubMode : integer := 2;
    attribute black_box : boolean;
    attribute syn_black_box : boolean;
    attribute fpga_dont_touch: string;
    attribute box_type :  string;
    attribute keep : string;
    attribute syn_keep : boolean;
    function std_logic_vector_to_unsigned(inp : std_logic_vector) return unsigned;
    function unsigned_to_std_logic_vector(inp : unsigned) return std_logic_vector;
    function std_logic_vector_to_signed(inp : std_logic_vector) return signed;
    function signed_to_std_logic_vector(inp : signed) return std_logic_vector;
    function unsigned_to_signed(inp : unsigned) return signed;
    function signed_to_unsigned(inp : signed) return unsigned;
    function pos(inp : std_logic_vector; arith : INTEGER) return boolean;
    function all_same(inp: std_logic_vector) return boolean;
    function all_zeros(inp: std_logic_vector) return boolean;
    function is_point_five(inp: std_logic_vector) return boolean;
    function all_ones(inp: std_logic_vector) return boolean;
    function convert_type (inp : std_logic_vector; old_width, old_bin_pt,
                           old_arith, new_width, new_bin_pt, new_arith,
                           quantization, overflow : INTEGER)
        return std_logic_vector;
    function cast (inp : std_logic_vector; old_bin_pt,
                   new_width, new_bin_pt, new_arith : INTEGER)
        return std_logic_vector;
    function vec_slice (inp : std_logic_vector; upper, lower : INTEGER)
        return std_logic_vector;
    function s2u_slice (inp : signed; upper, lower : INTEGER)
        return unsigned;
    function u2u_slice (inp : unsigned; upper, lower : INTEGER)
        return unsigned;
    function s2s_cast (inp : signed; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return signed;
    function u2s_cast (inp : unsigned; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return signed;
    function s2u_cast (inp : signed; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return unsigned;
    function u2u_cast (inp : unsigned; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return unsigned;
    function u2v_cast (inp : unsigned; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return std_logic_vector;
    function s2v_cast (inp : signed; old_bin_pt,
                   new_width, new_bin_pt : INTEGER)
        return std_logic_vector;
    function trunc (inp : std_logic_vector; old_width, old_bin_pt, old_arith,
                    new_width, new_bin_pt, new_arith : INTEGER)
        return std_logic_vector;
    function round_towards_inf (inp : std_logic_vector; old_width, old_bin_pt,
                                old_arith, new_width, new_bin_pt,
                                new_arith : INTEGER) return std_logic_vector;
    function round_towards_even (inp : std_logic_vector; old_width, old_bin_pt,
                                old_arith, new_width, new_bin_pt,
                                new_arith : INTEGER) return std_logic_vector;
    function max_signed(width : INTEGER) return std_logic_vector;
    function min_signed(width : INTEGER) return std_logic_vector;
    function saturation_arith(inp:  std_logic_vector;  old_width, old_bin_pt,
                              old_arith, new_width, new_bin_pt, new_arith
                              : INTEGER) return std_logic_vector;
    function wrap_arith(inp:  std_logic_vector;  old_width, old_bin_pt,
                        old_arith, new_width, new_bin_pt, new_arith : INTEGER)
                        return std_logic_vector;
    function fractional_bits(a_bin_pt, b_bin_pt: INTEGER) return INTEGER;
    function integer_bits(a_width, a_bin_pt, b_width, b_bin_pt: INTEGER)
        return INTEGER;
    function sign_ext(inp : std_logic_vector; new_width : INTEGER)
        return std_logic_vector;
    function zero_ext(inp : std_logic_vector; new_width : INTEGER)
        return std_logic_vector;
    function extend_MSB(inp : std_logic_vector; new_width, arith : INTEGER)
        return std_logic_vector;
    function align_input(inp : std_logic_vector; old_width, delta, new_arith,
                          new_width: INTEGER)
        return std_logic_vector;
    function pad_LSB(inp : std_logic_vector; new_width: integer)
        return std_logic_vector;
    function pad_LSB(inp : std_logic_vector; new_width, arith : integer)
        return std_logic_vector;
    function max(L, R: INTEGER) return INTEGER;
    function min(L, R: INTEGER) return INTEGER;
    function "="(left,right: STRING) return boolean;
    function boolean_to_signed (inp : boolean; width: integer)
        return signed;
    function boolean_to_unsigned (inp : boolean; width: integer)
        return unsigned;
    function boolean_to_vector (inp : boolean)
        return std_logic_vector;
    function integer_to_std_logic_vector (inp : integer;  width, arith : integer)
        return std_logic_vector;
    function std_logic_vector_to_integer (inp : std_logic_vector;  arith : integer)
        return integer;
    function std_logic_to_integer(constant inp : std_logic := '0')
        return integer;
    function bin_string_element_to_std_logic_vector (inp : string;  width, index : integer)
        return std_logic_vector;
    function bin_string_to_std_logic_vector (inp : string)
        return std_logic_vector;
    function hex_string_to_std_logic_vector (inp : string; width : integer)
        return std_logic_vector;
    function makeZeroBinStr (width : integer) return STRING;
    function and_reduce(inp: std_logic_vector) return std_logic;
    -- synopsys translate_off
    function is_binary_string_invalid (inp : string)
        return boolean;
    function is_binary_string_undefined (inp : string)
        return boolean;
    function is_XorU(inp : std_logic_vector)
        return boolean;
    function to_real(inp : std_logic_vector; bin_pt : integer; arith : integer)
        return real;
    function std_logic_to_real(inp : std_logic; bin_pt : integer; arith : integer)
        return real;
    function real_to_std_logic_vector (inp : real;  width, bin_pt, arith : integer)
        return std_logic_vector;
    function real_string_to_std_logic_vector (inp : string;  width, bin_pt, arith : integer)
        return std_logic_vector;
    constant display_precision : integer := 20;
    function real_to_string (inp : real) return string;
    function valid_bin_string(inp : string) return boolean;
    function std_logic_vector_to_bin_string(inp : std_logic_vector) return string;
    function std_logic_to_bin_string(inp : std_logic) return string;
    function std_logic_vector_to_bin_string_w_point(inp : std_logic_vector; bin_pt : integer)
        return string;
    function real_to_bin_string(inp : real;  width, bin_pt, arith : integer)
        return string;
    type stdlogic_to_char_t is array(std_logic) of character;
    constant to_char : stdlogic_to_char_t := (
        'U' => 'U',
        'X' => 'X',
        '0' => '0',
        '1' => '1',
        'Z' => 'Z',
        'W' => 'W',
        'L' => 'L',
        'H' => 'H',
        '-' => '-');
    function SIGN (X: real ) return real;
    function CEIL (X : real ) return real;
    function FLOOR (X : real ) return real;
    function ROUND (X : real ) return real;
    function FMAX (X, Y : real ) return real;
    function FMIN (X, Y : real ) return real;
    -- synopsys translate_on
end bb_1113108500_conv_pkg;
package body bb_1113108500_conv_pkg is
    function std_logic_vector_to_unsigned(inp : std_logic_vector)
        return unsigned
    is
        variable vec : std_logic_vector(inp'range);
        variable result : unsigned(inp'range);
    begin
        vec := inp;
        -- synopsys translate_off
        if Is_X(vec) then
            result := (others => 'X');
            return result;
        end if;
        -- synopsys translate_on
        for i in vec'range loop
            if vec(i) = '1' then
                result(i) := '1';
            else
                result(i) := '0';
            end if;
        end loop;
        return result;
    end;
    function unsigned_to_std_logic_vector(inp : unsigned)
        return std_logic_vector
    is
        variable vec : unsigned(inp'range);
        variable result : std_logic_vector(inp'range);
    begin
        vec := inp;
        for i in vec'range loop
            if vec(i) = '1' then
                result(i) := '1';
            else
                result(i) := '0';
            end if;
        end loop;
        return result;
    end;
    function std_logic_vector_to_signed(inp : std_logic_vector)
        return signed
    is
        variable vec : std_logic_vector(inp'range);
        variable result : signed(inp'range);
    begin
        vec := inp;
        -- synopsys translate_off
        if Is_X(vec) then
            result := (others => 'X');
            return result;
        end if;
        -- synopsys translate_on
        for i in vec'range loop
            if vec(i) = '1' then
                result(i) := '1';
            else
                result(i) := '0';
            end if;
        end loop;
        return result;
    end;
    function signed_to_std_logic_vector(inp : signed)
        return std_logic_vector
    is
        variable vec : signed(inp'range);
        variable result : std_logic_vector(inp'range);
    begin
        vec := inp;
        for i in vec'range loop
            if vec(i) = '1' then
                result(i) := '1';
            else
                result(i) := '0';
            end if;
        end loop;
        return result;
    end;
    function unsigned_to_signed (inp : unsigned)
        return signed
    is
    begin
        return signed(std_logic_vector(inp));
    end;
    function signed_to_unsigned (inp : signed)
        return unsigned
    is
    begin
        return unsigned(std_logic_vector(inp));
    end;
    function pos(inp : std_logic_vector; arith : INTEGER)
        return boolean
    is
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
    begin
        vec := inp;
        if arith = xlUnsigned then
            return true;
        else
            if vec(width-1) = '0' then
                return true;
            else
                return false;
            end if;
        end if;
        return true;
    end;
    function max_signed(width : INTEGER)
        return std_logic_vector
    is
        variable ones : std_logic_vector(width-2 downto 0);
        variable result : std_logic_vector(width-1 downto 0);
    begin
        ones := (others => '1');
        result(width-1) := '0';
        result(width-2 downto 0) := ones;
        return result;
    end;
    function min_signed(width : INTEGER)
        return std_logic_vector
    is
        variable zeros : std_logic_vector(width-2 downto 0);
        variable result : std_logic_vector(width-1 downto 0);
    begin
        zeros := (others => '0');
        result(width-1) := '1';
        result(width-2 downto 0) := zeros;
        return result;
    end;
    function and_reduce(inp: std_logic_vector) return std_logic
    is
        variable result: std_logic;
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
    begin
        vec := inp;
        result := vec(0);
        if width > 1 then
            for i in 1 to width-1 loop
                result := result and vec(i);
            end loop;
        end if;
        return result;
    end;
    function all_same(inp: std_logic_vector) return boolean
    is
        variable result: boolean;
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
    begin
        vec := inp;
        result := true;
        if width > 0 then
            for i in 1 to width-1 loop
                if vec(i) /= vec(0) then
                    result := false;
                end if;
            end loop;
        end if;
        return result;
    end;
    function all_zeros(inp: std_logic_vector)
        return boolean
    is
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
        variable zero : std_logic_vector(width-1 downto 0);
        variable result : boolean;
    begin
        zero := (others => '0');
        vec := inp;
        -- synopsys translate_off
        if (is_XorU(vec)) then
            return false;
        end if;
         -- synopsys translate_on
        if (std_logic_vector_to_unsigned(vec) = std_logic_vector_to_unsigned(zero)) then
            result := true;
        else
            result := false;
        end if;
        return result;
    end;
    function is_point_five(inp: std_logic_vector)
        return boolean
    is
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
        variable result : boolean;
    begin
        vec := inp;
        -- synopsys translate_off
        if (is_XorU(vec)) then
            return false;
        end if;
         -- synopsys translate_on
        if (width > 1) then
           if ((vec(width-1) = '1') and (all_zeros(vec(width-2 downto 0)) = true)) then
               result := true;
           else
               result := false;
           end if;
        else
           if (vec(width-1) = '1') then
               result := true;
           else
               result := false;
           end if;
        end if;
        return result;
    end;
    function all_ones(inp: std_logic_vector)
        return boolean
    is
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
        variable one : std_logic_vector(width-1 downto 0);
        variable result : boolean;
    begin
        one := (others => '1');
        vec := inp;
        -- synopsys translate_off
        if (is_XorU(vec)) then
            return false;
        end if;
         -- synopsys translate_on
        if (std_logic_vector_to_unsigned(vec) = std_logic_vector_to_unsigned(one)) then
            result := true;
        else
            result := false;
        end if;
        return result;
    end;
    function full_precision_num_width(quantization, overflow, old_width,
                                      old_bin_pt, old_arith,
                                      new_width, new_bin_pt, new_arith : INTEGER)
        return integer
    is
        variable result : integer;
    begin
        result := old_width + 2;
        return result;
    end;
    function quantized_num_width(quantization, overflow, old_width, old_bin_pt,
                                 old_arith, new_width, new_bin_pt, new_arith
                                 : INTEGER)
        return integer
    is
        variable right_of_dp, left_of_dp, result : integer;
    begin
        right_of_dp := max(new_bin_pt, old_bin_pt);
        left_of_dp := max((new_width - new_bin_pt), (old_width - old_bin_pt));
        result := (old_width + 2) + (new_bin_pt - old_bin_pt);
        return result;
    end;
    function convert_type (inp : std_logic_vector; old_width, old_bin_pt,
                           old_arith, new_width, new_bin_pt, new_arith,
                           quantization, overflow : INTEGER)
        return std_logic_vector
    is
        constant fp_width : integer :=
            full_precision_num_width(quantization, overflow, old_width,
                                     old_bin_pt, old_arith, new_width,
                                     new_bin_pt, new_arith);
        constant fp_bin_pt : integer := old_bin_pt;
        constant fp_arith : integer := old_arith;
        variable full_precision_result : std_logic_vector(fp_width-1 downto 0);
        constant q_width : integer :=
            quantized_num_width(quantization, overflow, old_width, old_bin_pt,
                                old_arith, new_width, new_bin_pt, new_arith);
        constant q_bin_pt : integer := new_bin_pt;
        constant q_arith : integer := old_arith;
        variable quantized_result : std_logic_vector(q_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        result := (others => '0');
        full_precision_result := cast(inp, old_bin_pt, fp_width, fp_bin_pt,
                                      fp_arith);
        if (quantization = xlRound) then
            quantized_result := round_towards_inf(full_precision_result,
                                                  fp_width, fp_bin_pt,
                                                  fp_arith, q_width, q_bin_pt,
                                                  q_arith);
        elsif (quantization = xlRoundBanker) then
            quantized_result := round_towards_even(full_precision_result,
                                                  fp_width, fp_bin_pt,
                                                  fp_arith, q_width, q_bin_pt,
                                                  q_arith);
        else
            quantized_result := trunc(full_precision_result, fp_width, fp_bin_pt,
                                      fp_arith, q_width, q_bin_pt, q_arith);
        end if;
        if (overflow = xlSaturate) then
            result := saturation_arith(quantized_result, q_width, q_bin_pt,
                                       q_arith, new_width, new_bin_pt, new_arith);
        else
             result := wrap_arith(quantized_result, q_width, q_bin_pt, q_arith,
                                  new_width, new_bin_pt, new_arith);
        end if;
        return result;
    end;
    function cast (inp : std_logic_vector; old_bin_pt, new_width,
                   new_bin_pt, new_arith : INTEGER)
        return std_logic_vector
    is
        constant old_width : integer := inp'length;
        constant left_of_dp : integer := (new_width - new_bin_pt)
                                         - (old_width - old_bin_pt);
        constant right_of_dp : integer := (new_bin_pt - old_bin_pt);
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
        variable j   : integer;
    begin
        vec := inp;
        for i in new_width-1 downto 0 loop
            j := i - right_of_dp;
            if ( j > old_width-1) then
                if (new_arith = xlUnsigned) then
                    result(i) := '0';
                else
                    result(i) := vec(old_width-1);
                end if;
            elsif ( j >= 0) then
                result(i) := vec(j);
            else
                result(i) := '0';
            end if;
        end loop;
        return result;
    end;
    function vec_slice (inp : std_logic_vector; upper, lower : INTEGER)
      return std_logic_vector
    is
    begin
        return inp(upper downto lower);
    end;
    function s2u_slice (inp : signed; upper, lower : INTEGER)
      return unsigned
    is
    begin
        return unsigned(vec_slice(std_logic_vector(inp), upper, lower));
    end;
    function u2u_slice (inp : unsigned; upper, lower : INTEGER)
      return unsigned
    is
    begin
        return unsigned(vec_slice(std_logic_vector(inp), upper, lower));
    end;
    function s2s_cast (inp : signed; old_bin_pt, new_width, new_bin_pt : INTEGER)
        return signed
    is
    begin
        return signed(cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlSigned));
    end;
    function s2u_cast (inp : signed; old_bin_pt, new_width,
                   new_bin_pt : INTEGER)
        return unsigned
    is
    begin
        return unsigned(cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlSigned));
    end;
    function u2s_cast (inp : unsigned; old_bin_pt, new_width,
                   new_bin_pt : INTEGER)
        return signed
    is
    begin
        return signed(cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlUnsigned));
    end;
    function u2u_cast (inp : unsigned; old_bin_pt, new_width,
                   new_bin_pt : INTEGER)
        return unsigned
    is
    begin
        return unsigned(cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlUnsigned));
    end;
    function u2v_cast (inp : unsigned; old_bin_pt, new_width,
                   new_bin_pt : INTEGER)
        return std_logic_vector
    is
    begin
        return cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlUnsigned);
    end;
    function s2v_cast (inp : signed; old_bin_pt, new_width,
                   new_bin_pt : INTEGER)
        return std_logic_vector
    is
    begin
        return cast(std_logic_vector(inp), old_bin_pt, new_width, new_bin_pt, xlSigned);
    end;
    function boolean_to_signed (inp : boolean; width : integer)
        return signed
    is
        variable result : signed(width - 1 downto 0);
    begin
        result := (others => '0');
        if inp then
          result(0) := '1';
        else
          result(0) := '0';
        end if;
        return result;
    end;
    function boolean_to_unsigned (inp : boolean; width : integer)
        return unsigned
    is
        variable result : unsigned(width - 1 downto 0);
    begin
        result := (others => '0');
        if inp then
          result(0) := '1';
        else
          result(0) := '0';
        end if;
        return result;
    end;
    function boolean_to_vector (inp : boolean)
        return std_logic_vector
    is
        variable result : std_logic_vector(1 - 1 downto 0);
    begin
        result := (others => '0');
        if inp then
          result(0) := '1';
        else
          result(0) := '0';
        end if;
        return result;
    end;
    function trunc (inp : std_logic_vector; old_width, old_bin_pt, old_arith,
                                new_width, new_bin_pt, new_arith : INTEGER)
        return std_logic_vector
    is
        constant right_of_dp : integer := (old_bin_pt - new_bin_pt);
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if right_of_dp >= 0 then
            if new_arith = xlUnsigned then
                result := zero_ext(vec(old_width-1 downto right_of_dp), new_width);
            else
                result := sign_ext(vec(old_width-1 downto right_of_dp), new_width);
            end if;
        else
            if new_arith = xlUnsigned then
                result := zero_ext(pad_LSB(vec, old_width +
                                           abs(right_of_dp)), new_width);
            else
                result := sign_ext(pad_LSB(vec, old_width +
                                           abs(right_of_dp)), new_width);
            end if;
        end if;
        return result;
    end;
    function round_towards_inf (inp : std_logic_vector; old_width, old_bin_pt,
                                old_arith, new_width, new_bin_pt, new_arith
                                : INTEGER)
        return std_logic_vector
    is
        constant right_of_dp : integer := (old_bin_pt - new_bin_pt);
        constant expected_new_width : integer :=  old_width - right_of_dp  + 1;
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable one_or_zero : std_logic_vector(new_width-1 downto 0);
        variable truncated_val : std_logic_vector(new_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if right_of_dp >= 0 then
            if new_arith = xlUnsigned then
                truncated_val := zero_ext(vec(old_width-1 downto right_of_dp),
                                          new_width);
            else
                truncated_val := sign_ext(vec(old_width-1 downto right_of_dp),
                                          new_width);
            end if;
        else
            if new_arith = xlUnsigned then
                truncated_val := zero_ext(pad_LSB(vec, old_width +
                                                  abs(right_of_dp)), new_width);
            else
                truncated_val := sign_ext(pad_LSB(vec, old_width +
                                                  abs(right_of_dp)), new_width);
            end if;
        end if;
        one_or_zero := (others => '0');
        if (new_arith = xlSigned) then
            if (vec(old_width-1) = '0') then
                one_or_zero(0) := '1';
            end if;
            if (right_of_dp >= 2) and (right_of_dp <= old_width) then
                if (all_zeros(vec(right_of_dp-2 downto 0)) = false) then
                    one_or_zero(0) := '1';
                end if;
            end if;
            if (right_of_dp >= 1) and (right_of_dp <= old_width) then
                if vec(right_of_dp-1) = '0' then
                    one_or_zero(0) := '0';
                end if;
            else
                one_or_zero(0) := '0';
            end if;
        else
            if (right_of_dp >= 1) and (right_of_dp <= old_width) then
                one_or_zero(0) :=  vec(right_of_dp-1);
            end if;
        end if;
        if new_arith = xlSigned then
            result := signed_to_std_logic_vector(std_logic_vector_to_signed(truncated_val) +
                                                 std_logic_vector_to_signed(one_or_zero));
        else
            result := unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(truncated_val) +
                                                  std_logic_vector_to_unsigned(one_or_zero));
        end if;
        return result;
    end;
    function round_towards_even (inp : std_logic_vector; old_width, old_bin_pt,
                                old_arith, new_width, new_bin_pt, new_arith
                                : INTEGER)
        return std_logic_vector
    is
        constant right_of_dp : integer := (old_bin_pt - new_bin_pt);
        constant expected_new_width : integer :=  old_width - right_of_dp  + 1;
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable one_or_zero : std_logic_vector(new_width-1 downto 0);
        variable truncated_val : std_logic_vector(new_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if right_of_dp >= 0 then
            if new_arith = xlUnsigned then
                truncated_val := zero_ext(vec(old_width-1 downto right_of_dp),
                                          new_width);
            else
                truncated_val := sign_ext(vec(old_width-1 downto right_of_dp),
                                          new_width);
            end if;
        else
            if new_arith = xlUnsigned then
                truncated_val := zero_ext(pad_LSB(vec, old_width +
                                                  abs(right_of_dp)), new_width);
            else
                truncated_val := sign_ext(pad_LSB(vec, old_width +
                                                  abs(right_of_dp)), new_width);
            end if;
        end if;
        one_or_zero := (others => '0');
        if (right_of_dp >= 1) and (right_of_dp <= old_width) then
            if (is_point_five(vec(right_of_dp-1 downto 0)) = false) then
                one_or_zero(0) :=  vec(right_of_dp-1);
            else
                one_or_zero(0) :=  vec(right_of_dp);
            end if;
        end if;
        if new_arith = xlSigned then
            result := signed_to_std_logic_vector(std_logic_vector_to_signed(truncated_val) +
                                                 std_logic_vector_to_signed(one_or_zero));
        else
            result := unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(truncated_val) +
                                                  std_logic_vector_to_unsigned(one_or_zero));
        end if;
        return result;
    end;
    function saturation_arith(inp:  std_logic_vector;  old_width, old_bin_pt,
                              old_arith, new_width, new_bin_pt, new_arith
                              : INTEGER)
        return std_logic_vector
    is
        constant left_of_dp : integer := (old_width - old_bin_pt) -
                                         (new_width - new_bin_pt);
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
        variable overflow : boolean;
    begin
        vec := inp;
        overflow := true;
        result := (others => '0');
        if (new_width >= old_width) then
            overflow := false;
        end if;
        if ((old_arith = xlSigned and new_arith = xlSigned) and (old_width > new_width)) then
            if all_same(vec(old_width-1 downto new_width-1)) then
                overflow := false;
            end if;
        end if;
        if (old_arith = xlSigned and new_arith = xlUnsigned) then
            if (old_width > new_width) then
                if all_zeros(vec(old_width-1 downto new_width)) then
                    overflow := false;
                end if;
            else
                if (old_width = new_width) then
                    if (vec(new_width-1) = '0') then
                        overflow := false;
                    end if;
                end if;
            end if;
        end if;
        if (old_arith = xlUnsigned and new_arith = xlUnsigned) then
            if (old_width > new_width) then
                if all_zeros(vec(old_width-1 downto new_width)) then
                    overflow := false;
                end if;
            else
                if (old_width = new_width) then
                    overflow := false;
                end if;
            end if;
        end if;
        if ((old_arith = xlUnsigned and new_arith = xlSigned) and (old_width > new_width)) then
            if all_same(vec(old_width-1 downto new_width-1)) then
                overflow := false;
            end if;
        end if;
        if overflow then
            if new_arith = xlSigned then
                if vec(old_width-1) = '0' then
                    result := max_signed(new_width);
                else
                    result := min_signed(new_width);
                end if;
            else
                if ((old_arith = xlSigned) and vec(old_width-1) = '1') then
                    result := (others => '0');
                else
                    result := (others => '1');
                end if;
            end if;
        else
            if (old_arith = xlSigned) and (new_arith = xlUnsigned) then
                if (vec(old_width-1) = '1') then
                    vec := (others => '0');
                end if;
            end if;
            if new_width <= old_width then
                result := vec(new_width-1 downto 0);
            else
                if new_arith = xlUnsigned then
                    result := zero_ext(vec, new_width);
                else
                    result := sign_ext(vec, new_width);
                end if;
            end if;
        end if;
        return result;
    end;
   function wrap_arith(inp:  std_logic_vector;  old_width, old_bin_pt,
                       old_arith, new_width, new_bin_pt, new_arith : INTEGER)
        return std_logic_vector
    is
        variable result : std_logic_vector(new_width-1 downto 0);
        variable result_arith : integer;
    begin
        if (old_arith = xlSigned) and (new_arith = xlUnsigned) then
            result_arith := xlSigned;
        end if;
        result := cast(inp, old_bin_pt, new_width, new_bin_pt, result_arith);
        return result;
    end;
    function fractional_bits(a_bin_pt, b_bin_pt: INTEGER) return INTEGER is
    begin
        return max(a_bin_pt, b_bin_pt);
    end;
    function integer_bits(a_width, a_bin_pt, b_width, b_bin_pt: INTEGER)
        return INTEGER is
    begin
        return  max(a_width - a_bin_pt, b_width - b_bin_pt);
    end;
    function pad_LSB(inp : std_logic_vector; new_width: integer)
        return STD_LOGIC_VECTOR
    is
        constant orig_width : integer := inp'length;
        variable vec : std_logic_vector(orig_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
        variable pos : integer;
        constant pad_pos : integer := new_width - orig_width - 1;
    begin
        vec := inp;
        pos := new_width-1;
        if (new_width >= orig_width) then
            for i in orig_width-1 downto 0 loop
                result(pos) := vec(i);
                pos := pos - 1;
            end loop;
            if pad_pos >= 0 then
                for i in pad_pos downto 0 loop
                    result(i) := '0';
                end loop;
            end if;
        end if;
        return result;
    end;
    function sign_ext(inp : std_logic_vector; new_width : INTEGER)
        return std_logic_vector
    is
        constant old_width : integer := inp'length;
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if new_width >= old_width then
            result(old_width-1 downto 0) := vec;
            if new_width-1 >= old_width then
                for i in new_width-1 downto old_width loop
                    result(i) := vec(old_width-1);
                end loop;
            end if;
        else
            result(new_width-1 downto 0) := vec(new_width-1 downto 0);
        end if;
        return result;
    end;
    function zero_ext(inp : std_logic_vector; new_width : INTEGER)
        return std_logic_vector
    is
        constant old_width : integer := inp'length;
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if new_width >= old_width then
            result(old_width-1 downto 0) := vec;
            if new_width-1 >= old_width then
                for i in new_width-1 downto old_width loop
                    result(i) := '0';
                end loop;
            end if;
        else
            result(new_width-1 downto 0) := vec(new_width-1 downto 0);
        end if;
        return result;
    end;
    function extend_MSB(inp : std_logic_vector; new_width, arith : INTEGER)
        return std_logic_vector
    is
        constant orig_width : integer := inp'length;
        variable vec : std_logic_vector(orig_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if arith = xlUnsigned then
            result := zero_ext(vec, new_width);
        else
            result := sign_ext(vec, new_width);
        end if;
        return result;
    end;
    function pad_LSB(inp : std_logic_vector; new_width, arith: integer)
        return STD_LOGIC_VECTOR
    is
        constant orig_width : integer := inp'length;
        variable vec : std_logic_vector(orig_width-1 downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
        variable pos : integer;
    begin
        vec := inp;
        pos := new_width-1;
        if (arith = xlUnsigned) then
            result(pos) := '0';
            pos := pos - 1;
        else
            result(pos) := vec(orig_width-1);
            pos := pos - 1;
        end if;
        if (new_width >= orig_width) then
            for i in orig_width-1 downto 0 loop
                result(pos) := vec(i);
                pos := pos - 1;
            end loop;
            if pos >= 0 then
                for i in pos downto 0 loop
                    result(i) := '0';
                end loop;
            end if;
        end if;
        return result;
    end;
    function align_input(inp : std_logic_vector; old_width, delta, new_arith,
                         new_width: INTEGER)
        return std_logic_vector
    is
        variable vec : std_logic_vector(old_width-1 downto 0);
        variable padded_inp : std_logic_vector((old_width + delta)-1  downto 0);
        variable result : std_logic_vector(new_width-1 downto 0);
    begin
        vec := inp;
        if delta > 0 then
            padded_inp := pad_LSB(vec, old_width+delta);
            result := extend_MSB(padded_inp, new_width, new_arith);
        else
            result := extend_MSB(vec, new_width, new_arith);
        end if;
        return result;
    end;
    function max(L, R: INTEGER) return INTEGER is
    begin
        if L > R then
            return L;
        else
            return R;
        end if;
    end;
    function min(L, R: INTEGER) return INTEGER is
    begin
        if L < R then
            return L;
        else
            return R;
        end if;
    end;
    function "="(left,right: STRING) return boolean is
    begin
        if (left'length /= right'length) then
            return false;
        else
            test : for i in 1 to left'length loop
                if left(i) /= right(i) then
                    return false;
                end if;
            end loop test;
            return true;
        end if;
    end;
    -- synopsys translate_off
    function is_binary_string_invalid (inp : string)
        return boolean
    is
        variable vec : string(1 to inp'length);
        variable result : boolean;
    begin
        vec := inp;
        result := false;
        for i in 1 to vec'length loop
            if ( vec(i) = 'X' ) then
                result := true;
            end if;
        end loop;
        return result;
    end;
    function is_binary_string_undefined (inp : string)
        return boolean
    is
        variable vec : string(1 to inp'length);
        variable result : boolean;
    begin
        vec := inp;
        result := false;
        for i in 1 to vec'length loop
            if ( vec(i) = 'U' ) then
                result := true;
            end if;
        end loop;
        return result;
    end;
    function is_XorU(inp : std_logic_vector)
        return boolean
    is
        constant width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
        variable result : boolean;
    begin
        vec := inp;
        result := false;
        for i in 0 to width-1 loop
            if (vec(i) = 'U') or (vec(i) = 'X') then
                result := true;
            end if;
        end loop;
        return result;
    end;
    function to_real(inp : std_logic_vector; bin_pt : integer; arith : integer)
        return real
    is
        variable  vec : std_logic_vector(inp'length-1 downto 0);
        variable result, shift_val, undefined_real : real;
        variable neg_num : boolean;
    begin
        vec := inp;
        result := 0.0;
        neg_num := false;
        if vec(inp'length-1) = '1' then
            neg_num := true;
        end if;
        for i in 0 to inp'length-1 loop
            if  vec(i) = 'U' or vec(i) = 'X' then
                return undefined_real;
            end if;
            if arith = xlSigned then
                if neg_num then
                    if vec(i) = '0' then
                        result := result + 2.0**i;
                    end if;
                else
                    if vec(i) = '1' then
                        result := result + 2.0**i;
                    end if;
                end if;
            else
                if vec(i) = '1' then
                    result := result + 2.0**i;
                end if;
            end if;
        end loop;
        if arith = xlSigned then
            if neg_num then
                result := result + 1.0;
                result := result * (-1.0);
            end if;
        end if;
        shift_val := 2.0**(-1*bin_pt);
        result := result * shift_val;
        return result;
    end;
    function std_logic_to_real(inp : std_logic; bin_pt : integer; arith : integer)
        return real
    is
        variable result : real := 0.0;
    begin
        if inp = '1' then
            result := 1.0;
        end if;
        if arith = xlSigned then
            assert false
                report "It doesn't make sense to convert a 1 bit number to a signed real.";
        end if;
        return result;
    end;
    -- synopsys translate_on
    function integer_to_std_logic_vector (inp : integer;  width, arith : integer)
        return std_logic_vector
    is
        variable result : std_logic_vector(width-1 downto 0);
        variable unsigned_val : unsigned(width-1 downto 0);
        variable signed_val : signed(width-1 downto 0);
    begin
        if (arith = xlSigned) then
            signed_val := to_signed(inp, width);
            result := signed_to_std_logic_vector(signed_val);
        else
            unsigned_val := to_unsigned(inp, width);
            result := unsigned_to_std_logic_vector(unsigned_val);
        end if;
        return result;
    end;
    function std_logic_vector_to_integer (inp : std_logic_vector;  arith : integer)
        return integer
    is
        constant width : integer := inp'length;
        variable unsigned_val : unsigned(width-1 downto 0);
        variable signed_val : signed(width-1 downto 0);
        variable result : integer;
    begin
        if (arith = xlSigned) then
            signed_val := std_logic_vector_to_signed(inp);
            result := to_integer(signed_val);
        else
            unsigned_val := std_logic_vector_to_unsigned(inp);
            result := to_integer(unsigned_val);
        end if;
        return result;
    end;
    function std_logic_to_integer(constant inp : std_logic := '0')
        return integer
    is
    begin
        if inp = '1' then
            return 1;
        else
            return 0;
        end if;
    end;
    function makeZeroBinStr (width : integer) return STRING is
        variable result : string(1 to width+3);
    begin
        result(1) := '0';
        result(2) := 'b';
        for i in 3 to width+2 loop
            result(i) := '0';
        end loop;
        result(width+3) := '.';
        return result;
    end;
    -- synopsys translate_off
    function real_string_to_std_logic_vector (inp : string;  width, bin_pt, arith : integer)
        return std_logic_vector
    is
        variable result : std_logic_vector(width-1 downto 0);
    begin
        result := (others => '0');
        return result;
    end;
    function real_to_std_logic_vector (inp : real;  width, bin_pt, arith : integer)
        return std_logic_vector
    is
        variable real_val : real;
        variable int_val : integer;
        variable result : std_logic_vector(width-1 downto 0) := (others => '0');
        variable unsigned_val : unsigned(width-1 downto 0) := (others => '0');
        variable signed_val : signed(width-1 downto 0) := (others => '0');
    begin
        real_val := inp;
        int_val := integer(real_val * 2.0**(bin_pt));
        if (arith = xlSigned) then
            signed_val := to_signed(int_val, width);
            result := signed_to_std_logic_vector(signed_val);
        else
            unsigned_val := to_unsigned(int_val, width);
            result := unsigned_to_std_logic_vector(unsigned_val);
        end if;
        return result;
    end;
    -- synopsys translate_on
    function valid_bin_string (inp : string)
        return boolean
    is
        variable vec : string(1 to inp'length);
    begin
        vec := inp;
        if (vec(1) = '0' and vec(2) = 'b') then
            return true;
        else
            return false;
        end if;
    end;
    function hex_string_to_std_logic_vector(inp: string; width : integer)
        return std_logic_vector is
        constant strlen       : integer := inp'LENGTH;
        variable result       : std_logic_vector(width-1 downto 0);
        variable bitval       : std_logic_vector((strlen*4)-1 downto 0);
        variable posn         : integer;
        variable ch           : character;
        variable vec          : string(1 to strlen);
    begin
        vec := inp;
        result := (others => '0');
        posn := (strlen*4)-1;
        for i in 1 to strlen loop
            ch := vec(i);
            case ch is
                when '0' => bitval(posn downto posn-3) := "0000";
                when '1' => bitval(posn downto posn-3) := "0001";
                when '2' => bitval(posn downto posn-3) := "0010";
                when '3' => bitval(posn downto posn-3) := "0011";
                when '4' => bitval(posn downto posn-3) := "0100";
                when '5' => bitval(posn downto posn-3) := "0101";
                when '6' => bitval(posn downto posn-3) := "0110";
                when '7' => bitval(posn downto posn-3) := "0111";
                when '8' => bitval(posn downto posn-3) := "1000";
                when '9' => bitval(posn downto posn-3) := "1001";
                when 'A' | 'a' => bitval(posn downto posn-3) := "1010";
                when 'B' | 'b' => bitval(posn downto posn-3) := "1011";
                when 'C' | 'c' => bitval(posn downto posn-3) := "1100";
                when 'D' | 'd' => bitval(posn downto posn-3) := "1101";
                when 'E' | 'e' => bitval(posn downto posn-3) := "1110";
                when 'F' | 'f' => bitval(posn downto posn-3) := "1111";
                when others => bitval(posn downto posn-3) := "XXXX";
                               -- synopsys translate_off
                               ASSERT false
                                   REPORT "Invalid hex value" SEVERITY ERROR;
                               -- synopsys translate_on
            end case;
            posn := posn - 4;
        end loop;
        if (width <= strlen*4) then
            result :=  bitval(width-1 downto 0);
        else
            result((strlen*4)-1 downto 0) := bitval;
        end if;
        return result;
    end;
    function bin_string_to_std_logic_vector (inp : string)
        return std_logic_vector
    is
        variable pos : integer;
        variable vec : string(1 to inp'length);
        variable result : std_logic_vector(inp'length-1 downto 0);
    begin
        vec := inp;
        pos := inp'length-1;
        result := (others => '0');
        for i in 1 to vec'length loop
            -- synopsys translate_off
            if (pos < 0) and (vec(i) = '0' or vec(i) = '1' or vec(i) = 'X' or vec(i) = 'U')  then
                assert false
                    report "Input string is larger than output std_logic_vector. Truncating output.";
                return result;
            end if;
            -- synopsys translate_on
            if vec(i) = '0' then
                result(pos) := '0';
                pos := pos - 1;
            end if;
            if vec(i) = '1' then
                result(pos) := '1';
                pos := pos - 1;
            end if;
            -- synopsys translate_off
            if (vec(i) = 'X' or vec(i) = 'U') then
                result(pos) := 'U';
                pos := pos - 1;
            end if;
            -- synopsys translate_on
        end loop;
        return result;
    end;
    function bin_string_element_to_std_logic_vector (inp : string;  width, index : integer)
        return std_logic_vector
    is
        constant str_width : integer := width + 4;
        constant inp_len : integer := inp'length;
        constant num_elements : integer := (inp_len + 1)/str_width;
        constant reverse_index : integer := (num_elements-1) - index;
        variable left_pos : integer;
        variable right_pos : integer;
        variable vec : string(1 to inp'length);
        variable result : std_logic_vector(width-1 downto 0);
    begin
        vec := inp;
        result := (others => '0');
        if (reverse_index = 0) and (reverse_index < num_elements) and (inp_len-3 >= width) then
            left_pos := 1;
            right_pos := width + 3;
            result := bin_string_to_std_logic_vector(vec(left_pos to right_pos));
        end if;
        if (reverse_index > 0) and (reverse_index < num_elements) and (inp_len-3 >= width) then
            left_pos := (reverse_index * str_width) + 1;
            right_pos := left_pos + width + 2;
            result := bin_string_to_std_logic_vector(vec(left_pos to right_pos));
        end if;
        return result;
    end;
   -- synopsys translate_off
    function std_logic_vector_to_bin_string(inp : std_logic_vector)
        return string
    is
        variable vec : std_logic_vector(1 to inp'length);
        variable result : string(vec'range);
    begin
        vec := inp;
        for i in vec'range loop
            result(i) := to_char(vec(i));
        end loop;
        return result;
    end;
    function std_logic_to_bin_string(inp : std_logic)
        return string
    is
        variable result : string(1 to 3);
    begin
        result(1) := '0';
        result(2) := 'b';
        result(3) := to_char(inp);
        return result;
    end;
    function std_logic_vector_to_bin_string_w_point(inp : std_logic_vector; bin_pt : integer)
        return string
    is
        variable width : integer := inp'length;
        variable vec : std_logic_vector(width-1 downto 0);
        variable str_pos : integer;
        variable result : string(1 to width+3);
    begin
        vec := inp;
        str_pos := 1;
        result(str_pos) := '0';
        str_pos := 2;
        result(str_pos) := 'b';
        str_pos := 3;
        for i in width-1 downto 0  loop
            if (((width+3) - bin_pt) = str_pos) then
                result(str_pos) := '.';
                str_pos := str_pos + 1;
            end if;
            result(str_pos) := to_char(vec(i));
            str_pos := str_pos + 1;
        end loop;
        if (bin_pt = 0) then
            result(str_pos) := '.';
        end if;
        return result;
    end;
    function real_to_bin_string(inp : real;  width, bin_pt, arith : integer)
        return string
    is
        variable result : string(1 to width);
        variable vec : std_logic_vector(width-1 downto 0);
    begin
        vec := real_to_std_logic_vector(inp, width, bin_pt, arith);
        result := std_logic_vector_to_bin_string(vec);
        return result;
    end;
    function real_to_string (inp : real) return string
    is
        variable result : string(1 to display_precision) := (others => ' ');
    begin
        result(real'image(inp)'range) := real'image(inp);
        return result;
    end;
    function SIGN (X: real ) return real is
    begin
           if  ( X > 0.0 )  then
                return 1.0;
           elsif ( X < 0.0 )  then
                return -1.0;
           else
                return 0.0;
           end if;
    end SIGN;
   function CEIL (X : real ) return real is
         variable large: real  := 1073741824.0;
         type long is range -1073741824 to 1073741824;
         variable rd: real;
      begin
         if abs( X) >= large then
            return X;
         else
            rd := real ( long( X));
            if X > 0.0 then
                if rd >= X then
                        return rd;
                else
                        return rd + 1.0;
                end if;
            elsif  X = 0.0  then
                        return 0.0;
            else
                if rd <= X then
                        return rd;
                else
                        return rd - 1.0;
                end if;
            end if;
         end if;
      end CEIL;
    function FLOOR (X : real ) return real is
         variable large: real  := 1073741824.0;
         type long is range -1073741824 to 1073741824;
         variable rd: real;
      begin
         if abs( X ) >= large then
                return X;
         else
                rd := real ( long( X));
                if X > 0.0 then
                        if rd <= X then
                                return rd;
                        else
                                return rd - 1.0;
                        end if;
                elsif  X = 0.0  then
                        return 0.0;
                else
                        if rd >= X then
                                return rd;
                        else
                                return rd + 1.0;
                        end if;
                end if;
         end if;
      end FLOOR;
    function ROUND (X : real ) return real is
    begin
           if  X > 0.0  then
                return FLOOR(X + 0.5);
           elsif  X < 0.0  then
                return CEIL( X - 0.5);
           else
                return 0.0;
           end if;
    end ROUND;
    function FMAX (X, Y : real ) return real is
    begin
        if X > Y then
           return X;
        else
           return Y;
        end if;
    end FMAX;
    function FMIN (X, Y : real ) return real is
    begin
        if X < Y then
           return X;
        else
           return Y;
        end if;
    end FMIN;
    -- synopsys translate_on
end bb_1113108500_conv_pkg;
library IEEE;
use IEEE.std_logic_1164.all;
package bb_1113108500_clock_pkg is
-- synopsys translate_off
   signal int_clk : std_logic;
-- synopsys translate_on
end bb_1113108500_clock_pkg;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on
entity bb_1113108500_srl17e is
    generic (width : integer:=16;
             latency : integer :=8);
    port (clk   : in std_logic;
          ce    : in std_logic;
          d     : in std_logic_vector(width-1 downto 0);
          q     : out std_logic_vector(width-1 downto 0));
end bb_1113108500_srl17e;
architecture structural of bb_1113108500_srl17e is
    component SRL16E
        port (D   : in STD_ULOGIC;
              CE  : in STD_ULOGIC;
              CLK : in STD_ULOGIC;
              A0  : in STD_ULOGIC;
              A1  : in STD_ULOGIC;
              A2  : in STD_ULOGIC;
              A3  : in STD_ULOGIC;
              Q   : out STD_ULOGIC);
    end component;
    attribute syn_black_box of SRL16E : component is true;
    attribute fpga_dont_touch of SRL16E : component is "true";
    component FDE
        port(
            Q  :        out   STD_ULOGIC;
            D  :        in    STD_ULOGIC;
            C  :        in    STD_ULOGIC;
            CE :        in    STD_ULOGIC);
    end component;
    attribute syn_black_box of FDE : component is true;
    attribute fpga_dont_touch of FDE : component is "true";
    constant a : std_logic_vector(4 downto 0) :=
        integer_to_std_logic_vector(latency-2,5,xlSigned);
    signal d_delayed : std_logic_vector(width-1 downto 0);
    signal srl16_out : std_logic_vector(width-1 downto 0);
begin
    d_delayed <= d after 200 ps;
    reg_array : for i in 0 to width-1 generate
        srl16_used: if latency > 1 generate
            u1 : srl16e port map(clk => clk,
                                 d => d_delayed(i),
                                 q => srl16_out(i),
                                 ce => ce,
                                 a0 => a(0),
                                 a1 => a(1),
                                 a2 => a(2),
                                 a3 => a(3));
        end generate;
        srl16_not_used: if latency <= 1 generate
            srl16_out(i) <= d_delayed(i);
        end generate;
        fde_used: if latency /= 0  generate
            u2 : fde port map(c => clk,
                              d => srl16_out(i),
                              q => q(i),
                              ce => ce);
        end generate;
        fde_not_used: if latency = 0  generate
            q(i) <= srl16_out(i);
        end generate;
    end generate;
 end structural;
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_reg is
    generic (width           : integer := 8;
             latency         : integer := 1);
    port (i       : in std_logic_vector(width-1 downto 0);
          ce      : in std_logic;
          clr     : in std_logic;
          clk     : in std_logic;
          o       : out std_logic_vector(width-1 downto 0));
end bb_1113108500_synth_reg;
architecture structural of bb_1113108500_synth_reg is
    component bb_1113108500_srl17e
        generic (width : integer:=16;
                 latency : integer :=8);
        port (clk : in std_logic;
              ce  : in std_logic;
              d   : in std_logic_vector(width-1 downto 0);
              q   : out std_logic_vector(width-1 downto 0));
    end component;
    function calc_num_srl17es (latency : integer)
        return integer
    is
        variable remaining_latency : integer;
        variable result : integer;
    begin
        result := latency / 17;
        remaining_latency := latency - (result * 17);
        if (remaining_latency /= 0) then
            result := result + 1;
        end if;
        return result;
    end;
    constant complete_num_srl17es : integer := latency / 17;
    constant num_srl17es : integer := calc_num_srl17es(latency);
    constant remaining_latency : integer := latency - (complete_num_srl17es * 17);
    type register_array is array (num_srl17es downto 0) of
        std_logic_vector(width-1 downto 0);
    signal z : register_array;
begin
    z(0) <= i;
    complete_ones : if complete_num_srl17es > 0 generate
        srl17e_array: for i in 0 to complete_num_srl17es-1 generate
            delay_comp: bb_1113108500_srl17e
                generic map (width => width,
                             latency => 17)
                port map (clk => clk,
                          ce  => ce,
                          d       => z(i),
                          q       => z(i+1));
        end generate;
    end generate;
    partial_one : if remaining_latency > 0 generate
        last_srl17e: bb_1113108500_srl17e
            generic map (width => width,
                         latency => remaining_latency)
            port map (clk => clk,
                      ce  => ce,
                      d   => z(num_srl17es-1),
                      q   => z(num_srl17es));
    end generate;
    o <= z(num_srl17es);
end structural;
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_reg_reg is
    generic (width           : integer := 8;
             latency         : integer := 1);
    port (i       : in std_logic_vector(width-1 downto 0);
          ce      : in std_logic;
          clr     : in std_logic;
          clk     : in std_logic;
          o       : out std_logic_vector(width-1 downto 0));
end bb_1113108500_synth_reg_reg;
architecture behav of bb_1113108500_synth_reg_reg is
  type reg_array_type is array (latency-1 downto 0) of std_logic_vector(width -1 downto 0);
  signal reg_bank : reg_array_type := (others => (others => '0'));
  signal reg_bank_in : reg_array_type := (others => (others => '0'));
  attribute syn_allow_retiming : boolean;
  attribute syn_srlstyle : string;
  attribute syn_allow_retiming of reg_bank : signal is true;
  attribute syn_allow_retiming of reg_bank_in : signal is true;
  attribute syn_srlstyle of reg_bank : signal is "registers";
  attribute syn_srlstyle of reg_bank_in : signal is "registers";
begin
  latency_eq_0: if latency = 0 generate
    o <= i;
  end generate latency_eq_0;
  latency_gt_0: if latency >= 1 generate
    o <= reg_bank(latency-1);
    reg_bank_in(0) <= i;
    loop_gen: for idx in latency-2 downto 0 generate
      reg_bank_in(idx+1) <= reg_bank(idx);
    end generate loop_gen;
    sync_loop: for sync_idx in latency-1 downto 0 generate
      sync_proc: process (clk)
      begin
        if clk'event and clk = '1' then
          if ce = '1'  then
            reg_bank(sync_idx) <= reg_bank_in(sync_idx);
          end if;
        end if;
      end process sync_proc;
    end generate sync_loop;
  end generate latency_gt_0;
end behav;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on
entity bb_1113108500_single_reg_w_init is
  generic (
    width: integer := 8;
    init_index: integer := 0;
    init_value: bit_vector := b"0000"
  );
  port (
    i: in std_logic_vector(width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    o: out std_logic_vector(width - 1 downto 0)
  );
end bb_1113108500_single_reg_w_init;
architecture structural of bb_1113108500_single_reg_w_init is
  function build_init_const(width: integer;
                            init_index: integer;
                            init_value: bit_vector)
    return std_logic_vector
  is
    variable result: std_logic_vector(width - 1 downto 0);
  begin
    if init_index = 0 then
      result := (others => '0');
    elsif init_index = 1 then
      result := (others => '0');
      result(0) := '1';
    else
      result := to_stdlogicvector(init_value);
    end if;
    return result;
  end;
  component fdre
    port (
      q: out std_ulogic;
      d: in  std_ulogic;
      c: in  std_ulogic;
      ce: in  std_ulogic;
      r: in  std_ulogic
    );
  end component;
  attribute syn_black_box of fdre: component is true;
  attribute fpga_dont_touch of fdre: component is "true";
  component fdse
    port (
      q: out std_ulogic;
      d: in  std_ulogic;
      c: in  std_ulogic;
      ce: in  std_ulogic;
      s: in  std_ulogic
    );
  end component;
  attribute syn_black_box of fdse: component is true;
  attribute fpga_dont_touch of fdse: component is "true";
  constant init_const: std_logic_vector(width - 1 downto 0)
    := build_init_const(width, init_index, init_value);
begin
  fd_prim_array: for index in 0 to width - 1 generate
    bit_is_0: if (init_const(index) = '0') generate
      fdre_comp: fdre
        port map (
          c => clk,
          d => i(index),
          q => o(index),
          ce => ce,
          r => clr
        );
    end generate;
    bit_is_1: if (init_const(index) = '1') generate
      fdse_comp: fdse
        port map (
          c => clk,
          d => i(index),
          q => o(index),
          ce => ce,
          s => clr
        );
    end generate;
  end generate;
end architecture structural;
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on
entity bb_1113108500_synth_reg_w_init is
  generic (
    width: integer := 8;
    init_index: integer := 0;
    init_value: bit_vector := b"0000";
    latency: integer := 1
  );
  port (
    i: in std_logic_vector(width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    o: out std_logic_vector(width - 1 downto 0)
  );
end bb_1113108500_synth_reg_w_init;
architecture structural of bb_1113108500_synth_reg_w_init is
  component bb_1113108500_single_reg_w_init
    generic (
      width: integer := 8;
      init_index: integer := 0;
      init_value: bit_vector := b"0000"
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  signal dly_i: std_logic_vector((latency + 1) * width - 1 downto 0);
  signal dly_clr: std_logic;
begin
  latency_eq_0: if (latency = 0) generate
    o <= i;
  end generate;
  latency_gt_0: if (latency >= 1) generate
    dly_i((latency + 1) * width - 1 downto latency * width) <= i
      after 200 ps;
    dly_clr <= clr after 200 ps;
    fd_array: for index in latency downto 1 generate
       reg_comp: bb_1113108500_single_reg_w_init
          generic map (
            width => width,
            init_index => init_index,
            init_value => init_value
          )
          port map (
            clk => clk,
            i => dly_i((index + 1) * width - 1 downto index * width),
            o => dly_i(index * width - 1 downto (index - 1) * width),
            ce => ce,
            clr => dly_clr
          );
    end generate;
    o <= dly_i(width - 1 downto 0);
  end generate;
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;
entity bb_1113108500_xlclkprobe is
  port (clk             : in std_logic;
        clr             : in std_logic;
        ce              : in std_logic;
        fakeOutForXst   : out std_logic);
end bb_1113108500_xlclkprobe;
architecture behavior of bb_1113108500_xlclkprobe is
begin
   fakeOutForXst <= '0';
-- synopsys translate_off
   work.bb_1113108500_clock_pkg.int_clk <= clk;
-- synopsys translate_on
end behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------

---------------------------------------------------------------------
--
--  Filename      : xlclockdriver.vhd
--
--  Date          : 10/1/99
--
--  Description   : VHDL description of a clock enable generator block.
--                  This code is synthesizable.
--
--  Assumptions   : period >= 1
--
--  Mod. History  : Removed one shot & OR gate
--                  If period is power of 2 a 1-bit smaller counter
--                  is used and no sync clear
--                : Logic needed for use_bufg generic added
--                : Initial ce output is now 0 instead of 1
--                  Enable pulse now occurs at the end of the sample
--                  period, instead of at the start
--                : Added pipeline registers
--
--  Mod. Dates    : 7/26/2001
--                : 8/05/2001
--                : 1/02/2002
--                : 11/30/2004
--
---------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on

entity bb_1113108500_xlclockdriver is
  generic (
    period: integer := 2;
    log_2_period: integer := 0;
    pipeline_regs: integer := 5;
    use_bufg: integer := 0
  );
  port (
    sysclk: in std_logic;
    sysclr: in std_logic;
    sysce: in std_logic;
    clk: out std_logic;
    clr: out std_logic;
    ce: out std_logic
  );
end bb_1113108500_xlclockdriver;

architecture behavior of bb_1113108500_xlclockdriver is
  component bufg
    port (
      i: in std_logic;
      o: out std_logic
    );
  end component;

  component bb_1113108500_synth_reg_w_init
    generic (
      width: integer;
      init_index: integer;
      init_value: bit_vector;
      latency: integer
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;

  -- Returns the size of an unsigned integer
  -- if power_of_2 is true return value is one less
  function size_of_uint(inp: integer; power_of_2: boolean)
    return integer
  is
    constant inp_vec: std_logic_vector(31 downto 0) :=
      integer_to_std_logic_vector(inp,32, xlUnsigned);
    variable result: integer;
  begin
    result := 32;
    for i in 0 to 31 loop
      if inp_vec(i) = '1' then
        result := i;
      end if;
    end loop;
    if power_of_2 then
      return result;
    else
      return result+1;
    end if;
  end;

  -- Returns boolean which says if 'inp' is a power of two
  function is_power_of_2(inp: std_logic_vector)
    return boolean
  is
    constant width: integer := inp'length;
    variable vec: std_logic_vector(width - 1 downto 0);
    variable single_bit_set: boolean;
    variable more_than_one_bit_set: boolean;
    variable result: boolean;
  begin
    vec := inp;
    single_bit_set := false;
    more_than_one_bit_set := false;

    -- synopsys translate_off
    if (is_XorU(vec)) then
      return false;
    end if;
     -- synopsys translate_on
    if width > 0 then
      for i in 0 to width - 1 loop
        if vec(i) = '1' then
          if single_bit_set then
            more_than_one_bit_set := true;
          end if;
          single_bit_set := true;
        end if;
      end loop;
    end if;
    if (single_bit_set and not(more_than_one_bit_set)) then
      result := true;
    else
      result := false;
    end if;
    return result;
  end;

  -- Returns initial value for pipeline registers
  function ce_reg_init_val(index, period : integer)
    return integer
  is
     variable result: integer;
   begin
      result := 0;
      if ((index mod period) = 0) then
	  result := 1;
      end if;
      return result;
  end;    

  -- Returns the remainder(num_pipeline_regs/period) + 1
  function remaining_pipe_regs(num_pipeline_regs, period : integer)
    return integer
  is
     variable factor, result: integer;
  begin
      factor := (num_pipeline_regs / period);
      result := num_pipeline_regs - (period * factor) + 1;
      return result;
  end;    
  
  -- Calculate the min
  function min(L, R: INTEGER) return INTEGER is
  begin
      if L < R then
            return L;
      else
            return R;
      end if;
  end;

  constant max_pipeline_regs : integer := 8;
  constant pipe_regs : integer := 5;

  -- Check if requested pipeline regs are greater than the max amount
  constant num_pipeline_regs : integer := min(pipeline_regs, max_pipeline_regs);
  constant rem_pipeline_regs : integer := remaining_pipe_regs(num_pipeline_regs,period);

  constant period_floor: integer := max(2, period);
  constant power_of_2_counter: boolean :=
    is_power_of_2(integer_to_std_logic_vector(period_floor,32, xlUnsigned));
  constant cnt_width: integer :=
    size_of_uint(period_floor, power_of_2_counter);
  constant clk_for_ce_pulse_minus1: std_logic_vector(cnt_width - 1 downto 0) :=
    integer_to_std_logic_vector((period_floor - 2),cnt_width, xlUnsigned);
  constant clk_for_ce_pulse_minus2: std_logic_vector(cnt_width - 1 downto 0) :=
    integer_to_std_logic_vector(max(0,period - 3),cnt_width, xlUnsigned);
  constant clk_for_ce_pulse_minus_regs: std_logic_vector(cnt_width - 1 downto 0) :=
    integer_to_std_logic_vector(max(0,period - rem_pipeline_regs),cnt_width, xlUnsigned);

  signal clk_num: unsigned(cnt_width - 1 downto 0) := (others => '0');
  signal ce_vec : std_logic_vector(num_pipeline_regs downto 0);
  signal internal_ce: std_logic_vector(0 downto 0);
  signal cnt_clr, cnt_clr_dly: std_logic_vector (0 downto 0);
begin
  -- Pass through the system clock and clear
  clk <= sysclk;
  clr <= sysclr;

  -- Clock Number Counter
  cntr_gen: process(sysclk)
  begin
    if sysclk'event and sysclk = '1'  then
      if (sysce = '1') then
        if (cnt_clr_dly(0) = '1') then
          clk_num <= (others => '0');
        else
          clk_num <= clk_num + 1;
        end if;
    end if;
    end if;
  end process;

  -- Clear logic for counter
  clr_gen: process(clk_num, sysclr)
  begin
    if power_of_2_counter then
      cnt_clr(0) <= sysclr;
    else
      -- Counter does not reset when clk_num = a power of 2
      if (unsigned_to_std_logic_vector(clk_num) = clk_for_ce_pulse_minus1
          or sysclr = '1') then
        cnt_clr(0) <= '1';
      else
        cnt_clr(0) <= '0';
      end if;
    end if;
  end process;

  clr_reg: bb_1113108500_synth_reg_w_init
    generic map (
      width => 1,
      init_index => 0,
      init_value => b"0000",
      latency => 1
    )
    port map (
      i => cnt_clr,
      ce => sysce,
      clr => sysclr,
      clk => sysclk,
      o => cnt_clr_dly
    );

  -- Clock enable generation
  pipelined_ce : if period > 1 generate
      ce_gen: process(clk_num)
      begin
	  if unsigned_to_std_logic_vector(clk_num) = clk_for_ce_pulse_minus_regs then
              ce_vec(num_pipeline_regs) <= '1';
          else
              ce_vec(num_pipeline_regs) <= '0';
	  end if;
      end process;
      ce_pipeline: for index in num_pipeline_regs downto 1 generate
	  ce_reg: bb_1113108500_synth_reg_w_init
	      generic map (
		  width => 1,
		  init_index => ce_reg_init_val(index, period),
		  init_value => b"0000",  -- not used
		  latency => 1
		  )
	      port map (
		  i => ce_vec(index downto index),
		  ce => sysce,
		  clr => sysclr,
		  clk => sysclk,
		  o => ce_vec(index-1 downto index-1)
		  );
      end generate;  -- i
      internal_ce <= ce_vec(0 downto 0);
  end generate;


  use_bufg_true: if period > 1 and use_bufg = 1 generate
      -- Clock enable with bufg
    ce_bufg_inst: bufg
      port map (
        i => internal_ce(0),
        o => ce
      );
  end generate;

  use_bufg_false: if period > 1 and (use_bufg = 0) generate
    -- Clock enable without bufg
    ce <= internal_ce(0);
  end generate;

  generate_system_clk: if period = 1 generate
    ce <= sysce;
  end generate;
end architecture behavior;



-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on
entity bb_1113108500_xlclockgenerator is
    generic (ensure_clks_stable       : boolean := false;
             lcm_select               : integer := 0;
             frequency_mode           : string  := "low";
             clkdv_divide_generic     : real    := 2.0;
             clkdv_divide_attribute   : string  := "2.0";
             clkfx_multiply_generic   : integer := 4;
             clkfx_multiply_attribute : string  := "4";
             clkfx_divide_generic     : integer := 1;
             clkfx_divide_attribute   : string  := "1");
    port (clk   : in std_logic;
          rst   : in std_logic;
          clk0  : out std_logic;
          clk2x : out std_logic;
          clkfx : out std_logic;
          clkdv : out std_logic;
          lock  : out std_logic);
end bb_1113108500_xlclockgenerator;
architecture structural of bb_1113108500_xlclockgenerator is
   component bufg
      port(i: in std_logic;
           o: out std_logic);
   end component;
   component bufgmux
      port(i0 : in std_logic;
           i1 : in std_logic;
           s  : in std_logic;
           o  : out std_logic);
   end component;
   component dcm
      -- synopsys translate_off
      generic (clkout_phase_shift    : string := "fixed";
               dll_frequency_mode    : string := "low";
               duty_cycle_correction : boolean := true;
               clkdv_divide          : real := 2.0;
               clkfx_multiply        : integer := 4;
               clkfx_divide          : integer := 1);
      -- synopsys translate_on
      port (clkin    : in  std_logic;
            clkfb    : in  std_logic;
            dssen    : in  std_logic;
            psincdec : in  std_logic;
            psen     : in  std_logic;
            psclk    : in  std_logic;
            rst      : in  std_logic;
            clk0     : out std_logic;
            clk90    : out std_logic;
            clk180   : out std_logic;
            clk270   : out std_logic;
            clk2x    : out std_logic;
            clk2x180 : out std_logic;
            clkdv    : out std_logic;
            clkfx    : out std_logic;
            clkfx180 : out std_logic;
            locked   : out std_logic;
            psdone   : out std_logic;
            status   : out std_logic_vector(7 downto 0));
   end component;
   attribute dll_frequency_mode    : string;
   attribute duty_cycle_correction : string;
   attribute startup_wait          : string;
   attribute clkdv_divide          : string;
   attribute clkfx_multiply        : string;
   attribute clkfx_divide          : string;
   attribute duty_cycle_correction of dcm_comp1 : label is "true";
   attribute startup_wait of dcm_comp1          : label is "false";
   attribute dll_frequency_mode of dcm_comp1    : label is frequency_mode;
   attribute clkdv_divide of dcm_comp1   : label is clkdv_divide_attribute;
   attribute clkfx_multiply of dcm_comp1 : label is clkfx_multiply_attribute;
   attribute clkfx_divide of dcm_comp1   : label is clkfx_divide_attribute;
   component fdre
      port(q  : out   std_ulogic;
           d  : in    std_ulogic;
           c  : in    std_ulogic;
           r  : in    std_ulogic;
           ce : in    std_ulogic);
   end component;
   signal feedback    : std_logic;
   signal clklcm      : std_logic;
   signal clk0unbuf   : std_logic;
   signal clk0buf     : std_logic;
   signal clk2xunbuf  : std_logic;
   signal clkfxunbuf  : std_logic;
   signal clkdvunbuf  : std_logic;
   signal clkswitch   : std_logic;
   signal intlock     : std_logic;
begin
   dcm_comp1: dcm
      -- synopsys translate_off
      generic map (dll_frequency_mode => frequency_mode,
                   clkdv_divide       => clkdv_divide_generic,
                   clkfx_multiply     => clkfx_multiply_generic,
                   clkfx_divide       => clkfx_divide_generic)
      -- synopsys translate_on
      port map (clkin    => clk,
                clkfb    => feedback,
                dssen    => '0',
                psincdec => '0',
                psen     => '0',
                psclk    => '0',
                rst      => rst,
                clk0     => clk0unbuf,
                clk2x    => clk2xunbuf,
                clkfx    => clkfxunbuf,
                clkdv    => clkdvunbuf,
                locked   => intlock);
   bufgmux_clk0: bufgmux
      port map (i0 => '0',
                i1 => clk0unbuf,
                o  => clk0buf,
                s  => clkswitch);
   bufgmux_clk2x: bufgmux
      port map (i0 => '0',
                i1 => clk2xunbuf,
                o  => clk2x,
                s  => clkswitch);
   bufgmux_clkfx: bufgmux
      port map (i0 => '0',
                i1 => clkfxunbuf,
                o  => clkfx,
                s  => clkswitch);
   bufgmux_clkdv: bufgmux
      port map (i0 => '0',
                i1 => clkdvunbuf,
                o  => clkdv,
                s  => clkswitch);
   stability_req: if (ensure_clks_stable = true) generate
      mux_ctrl_reg: fdre
         port map (d  => intlock,
                   q  => clkswitch,
                   ce => '1',
                   c  => clklcm,
                   r  => rst);
      bufg_feedback: bufg
         port map(i => clk0unbuf,
                  o => feedback);
      lcm_is_clk0: if (lcm_select = 0) generate
         clklcm <= feedback;
      end generate;
      lcm_is_clkdv: if (lcm_select = 1) generate
         bufg_lcmclk: bufg
            port map(i => clkdvunbuf,
                     o => feedback);
      end generate;
   end generate;
   stability_not_req: if (ensure_clks_stable = false) generate
      feedback  <= clk0buf;
      clkswitch <= '1';
   end generate;
   lock <= intlock;
   clk0 <= clk0buf;
end architecture structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlsl2slv is
  generic (
    dout_width: integer := 1;
    dout_bin_pt: integer := 0;
    dout_arith: integer := xlUnsigned
  );
  port (
    din: in std_logic;
    dout: out std_logic_vector(dout_width - 1 downto 0)
  );
end bb_1113108500_xlsl2slv;
architecture behavior of bb_1113108500_xlsl2slv is
begin
    dout(0) <= din;
end behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlslv2sl is
  generic (
    din_width: integer := 1;
    din_bin_pt: integer := 0;
    din_arith: integer := xlUnsigned
  );
  port (
    din: in std_logic_vector(din_width - 1 downto 0);
    dout: out std_logic
  );
end bb_1113108500_xlslv2sl;
architecture behavior of bb_1113108500_xlslv2sl is
begin
    dout <= din(0);
end behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;
entity bb_1113108500_xlslicer is
  generic (
    din_width: integer := 1;
    slice_top: integer := 1;
    slice_bottom: integer := 1
  );
  port (
    din: in std_logic_vector(din_width - 1 downto 0);
    dout: out std_logic_vector(slice_top - slice_bottom downto 0)
  );
end bb_1113108500_xlslicer;
architecture behavior of bb_1113108500_xlslicer is
begin
  dout <= din(slice_top downto slice_bottom);
end behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlcast is
    generic (
        din_width    : integer := 16;
        din_bin_pt   : integer := 4;
        din_arith    : integer := xlUnsigned;
        dout_width   : integer := 16;
        dout_bin_pt  : integer := 2;
        dout_arith   : integer := xlUnsigned);
    port (
        din : in std_logic_vector (din_width-1 downto 0);
        dout : out std_logic_vector (dout_width-1 downto 0));
end bb_1113108500_xlcast;
architecture behavior of bb_1113108500_xlcast is
    -- synopsys translate_off
    signal real_din, real_dout : real;
    -- synopsys translate_on
begin
    dout <= din;
    -- synopsys translate_off
    -- synopsys translate_on
end  behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_waveform_generator_w_transposed_w_analog_concat is
   generic (
      din0_width   : integer := 3;
      din0_bin_pt  : integer := 1;
      din0_arith   : integer := xlUnsigned;
      din1_width   : integer := 3;
      din1_bin_pt  : integer := 1;
      din1_arith   : integer := xlUnsigned;
      dout_width   : integer := 7;
      dout_bin_pt  : integer := 0;
      dout_arith   : integer := xlUnsigned);
   port (
      din0       : in std_logic_vector(din0_width-1 downto 0);
      din1       : in std_logic_vector(din1_width-1 downto 0);
      dout       : out std_logic_vector(dout_width-1 downto 0);
      ce         : in std_logic;
      clr        : in std_logic;
      clk        : in std_logic);
end bb_1113108500_waveform_generator_w_transposed_w_analog_concat;
architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_concat is
begin
  dout <= din0 & din1;
end architecture structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlconstant is
   generic (const_val   : bit_vector := b"0000";
            dout_width  : integer    := 5;
            dout_bin_pt : integer    := 2;
            dout_arith  : integer    := xlUnsigned);
   port (dout : out std_logic_vector (dout_width-1 downto 0));
end bb_1113108500_xlconstant;
architecture behavior of bb_1113108500_xlconstant is
   -- synopsys translate_off
   signal real_dout : real;
   -- synopsys translate_on
begin
   -- synopsys translate_off
   -- synopsys translate_on

   dout <= to_stdlogicvector(const_val);
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_convert_func_call is
    generic (
        din_width    : integer := 16;
        din_bin_pt   : integer := 4;
        din_arith    : integer := xlUnsigned;
        dout_width   : integer := 8;
        dout_bin_pt  : integer := 2;
        dout_arith   : integer := xlUnsigned;
        quantization : integer := xlTruncate;
        overflow     : integer := xlWrap);
    port (
        din : in std_logic_vector (din_width-1 downto 0);
        result : out std_logic_vector (dout_width-1 downto 0));
end bb_1113108500_convert_func_call;
architecture behavior of bb_1113108500_convert_func_call is
begin
    result <= convert_type(din, din_width, din_bin_pt, din_arith,
                           dout_width, dout_bin_pt, dout_arith,
                           quantization, overflow);
end behavior;
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlconvert is
    generic (
        din_width    : integer := 16;
        din_bin_pt   : integer := 4;
        din_arith    : integer := xlUnsigned;
        dout_width   : integer := 8;
        dout_bin_pt  : integer := 2;
        dout_arith   : integer := xlUnsigned;
        bool_conversion : integer :=0;
        latency      : integer := 0;
        quantization : integer := xlTruncate;
        overflow     : integer := xlWrap);
    port (
        din : in std_logic_vector (din_width-1 downto 0);
        ce  : in std_logic;
        clr : in std_logic;
        clk : in std_logic;
        dout : out std_logic_vector (dout_width-1 downto 0));
end bb_1113108500_xlconvert;
architecture behavior of bb_1113108500_xlconvert is
    component bb_1113108500_synth_reg
        generic (width       : integer;
                 latency     : integer);
        port (i           : in std_logic_vector(width-1 downto 0);
              ce      : in std_logic;
              clr     : in std_logic;
              clk     : in std_logic;
              o       : out std_logic_vector(width-1 downto 0));
    end component;
    component bb_1113108500_convert_func_call
        generic (
            din_width    : integer := 16;
            din_bin_pt   : integer := 4;
            din_arith    : integer := xlUnsigned;
            dout_width   : integer := 8;
            dout_bin_pt  : integer := 2;
            dout_arith   : integer := xlUnsigned;
            quantization : integer := xlTruncate;
            overflow     : integer := xlWrap);
        port (
            din : in std_logic_vector (din_width-1 downto 0);
            result : out std_logic_vector (dout_width-1 downto 0));
    end component;
    -- synopsys translate_off
    signal real_din, real_dout : real;
    -- synopsys translate_on
    signal result : std_logic_vector(dout_width-1 downto 0);
begin
    -- synopsys translate_off
    -- synopsys translate_on
    bool_conversion_generate : if (bool_conversion = 1)
    generate
      result <= din;
    end generate;
    std_conversion_generate : if (bool_conversion = 0)
    generate
      convert: bb_1113108500_convert_func_call
        generic map (
          din_width   => din_width,
          din_bin_pt  => din_bin_pt,
          din_arith   => din_arith,
          dout_width  => dout_width,
          dout_bin_pt => dout_bin_pt,
          dout_arith  => dout_arith,
          quantization => quantization,
          overflow     => overflow)
        port map (
          din => din,
          result => result);
    end generate;
    latency_test : if (latency > 0)
    generate
        reg: bb_1113108500_synth_reg
            generic map ( width => dout_width,
                          latency => latency)
            port map (i => result,
                      ce => ce,
                      clr => clr,
                      clk => clk,
                      o => dout);
    end generate;
    latency0 : if (latency = 0)
    generate
        dout <= result;
    end generate latency0;
end  behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlinv is
   generic (din_width   : integer := 12;
            din_bin_pt  : integer := 7;
            din_arith   : integer := xlSigned;
            dout_width  : integer := 12;
            dout_bin_pt : integer := 7;
            dout_arith  : integer := xlSigned;
            en_width    : integer := 5;
            en_bin_pt   : integer := 2;
            en_arith    : integer := xlUnsigned;
            latency     : integer := 1);
   port (din  : in std_logic_vector (din_width-1 downto 0);
         dout : out std_logic_vector (dout_width-1 downto 0);
         ce   : in std_logic;
         clr  : in std_logic;
         clk  : in std_logic;
         en   : in std_logic_vector (en_width-1 downto 0));
end bb_1113108500_xlinv;
architecture dataflow of bb_1113108500_xlinv is
   component bb_1113108500_synth_reg
      generic (width   : integer;
               latency : integer);
      port (i   : in std_logic_vector(width-1 downto 0);
            ce  : in std_logic;
            clr : in std_logic;
            clk : in std_logic;
            o   : out std_logic_vector(width-1 downto 0));
   end component;
   signal dout_unreg : std_logic_vector (dout_width-1 downto 0);
   signal dout_reg   : std_logic_vector (dout_width-1 downto 0);
   signal block_ce   : std_logic;
begin
   block_ce <= ce and en(0);
   dout_unreg <= not(din);
   latency_gt_0 : if (latency > 0) generate
      reg_inst: bb_1113108500_synth_reg
         generic map (width   => dout_width,
                      latency => 1)
         port map (i   => dout_unreg,
                   ce  => block_ce,
                   clr => clr,
                   clk => clk,
                   o   => dout_reg);
   end generate;
   latency_eq_0 : if (latency = 0) generate
      dout_reg <= dout_unreg;
   end generate;
   extra_latency : if (latency > 1) generate
      latency_pipe: bb_1113108500_synth_reg
         generic map (width   => dout_width,
                      latency => latency-1)
         port map (i   => dout_reg,
                   ce  => block_ce,
                   clr => clr,
                   clk => clk,
                   o   => dout);
   end generate;
   no_extra_latency : if (latency = 0 or latency = 1) generate
      dout <= dout_reg;
   end generate;
end architecture dataflow;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlregister is
   generic (d_width          : integer := 5;
            d_bin_pt         : integer := 2;
            d_arith          : integer := xlUnsigned;
            rst_width        : integer := 1;
            rst_bin_pt       : integer := 0;
            en_width         : integer := 5;
            en_bin_pt        : integer := 2;
            en_arith         : integer := xlUnsigned;
            rst_arith        : integer := xlUnsigned;
            q_width          : integer := 5;
            q_bin_pt         : integer := 2;
            q_arith          : integer := xlUnsigned;
            init_value       : bit_vector := b"00");
   port (d   : in std_logic_vector (d_width-1 downto 0);
         rst : in std_logic_vector (rst_width-1 downto 0);
         en  : in std_logic_vector (en_width-1 downto 0);
         clr : in std_logic;
         ce  : in std_logic;
         clk : in std_logic;
         q   : out std_logic_vector (q_width-1 downto 0));
end bb_1113108500_xlregister;
architecture behavior of bb_1113108500_xlregister is
   component bb_1113108500_synth_reg_w_init
      generic (width      : integer;
               init_index : integer;
               init_value : bit_vector;
               latency    : integer);
      port (i   : in std_logic_vector(width-1 downto 0);
            ce  : in std_logic;
            clr : in std_logic;
            clk : in std_logic;
            o   : out std_logic_vector(width-1 downto 0));
   end component;
   -- synopsys translate_off
   signal real_d, real_q           : real;
   -- synopsys translate_on
   signal internal_clr             : std_logic;
   signal internal_ce              : std_logic;
begin
   internal_clr <= (clr or (rst(0))) and ce;
   internal_ce  <= ce and en(0);
   -- synopsys translate_off
   -- synopsys translate_on
   synth_reg_inst: bb_1113108500_synth_reg_w_init
      generic map (width      => d_width,
                   init_index => 2,
                   init_value => init_value,
                   latency    => 1)
      port map (i   => d,
                ce  => internal_ce,
                clr => internal_clr,
                clk => clk,
                o   => q);
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlslice is
    generic (
        new_msb      : integer := 9;
        new_lsb      : integer := 1;
        din_width    : integer := 16;
        din_bin_pt   : integer := 4;
        din_arith    : integer := xlSigned;
        dout_width   : integer := 8;
        dout_bin_pt  : integer := 0;
        dout_arith   : integer := xlUnsigned);
    port (
        din : in std_logic_vector (din_width-1 downto 0);
        dout : out std_logic_vector (dout_width-1 downto 0));
end bb_1113108500_xlslice;
architecture behavior of bb_1113108500_xlslice is
    -- synopsys translate_off
    signal real_din, real_dout : real;
    -- synopsys translate_on
begin
    dout <= din(new_msb downto new_lsb);
    -- synopsys translate_off
    -- synopsys translate_on
end  behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/ADC1 P160 Analog1"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_adc1_p160_analog1 is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    p160_adc1_data: in std_logic_vector(11 downto 0);
    digital: out std_logic_vector(11 downto 0);
    p160_adc1_clk: out std_logic;
    p160_adc1_fssel: out std_logic;
    p160_adc1_oen: out std_logic;
    p160_adc1_refsel: out std_logic
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_adc1_p160_analog1;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_adc1_p160_analog1 is
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.p160_adc1_data\: std_logic_vector(11 downto 0);
  signal \concat.dout\: std_logic_vector(11 downto 0);
  signal \constant1.dout\: std_logic_vector(0 downto 0);
  signal \constant2.dout\: std_logic_vector(0 downto 0);
  signal \constant4.dout\: std_logic_vector(0 downto 0);
  signal \convert.dout\: std_logic_vector(0 downto 0);
  signal \inverter.dout\: std_logic_vector(0 downto 0);
  signal \inverter1.dout\: std_logic_vector(0 downto 0);
  signal \lsbits.dout\: std_logic_vector(10 downto 0);
  signal \msbit.dout\: std_logic_vector(0 downto 0);
  signal \register.q\: std_logic_vector(11 downto 0);
  signal \register1.q\: std_logic_vector(0 downto 0);
  signal \reinterpret.dout\: std_logic_vector(11 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_5.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_6.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_7.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_8.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_9.dout\: std_logic_vector(0 downto 0);
  signal \v2sl.dout\: std_logic;
  signal \v2sl_0.dout\: std_logic;
  signal \v2sl_1.dout\: std_logic;
  signal \v2sl_2.dout\: std_logic;
  signal \v2sl_3.dout\: std_logic;
  signal \v2sl_4.dout\: std_logic;
  signal \v2sl_5.dout\: std_logic;
  signal \v2sl_6.dout\: std_logic;

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.p160_adc1_data\ <= p160_adc1_data;
  digital <= \reinterpret.dout\;
  p160_adc1_clk <= \v2sl_2.dout\;
  p160_adc1_fssel <= \v2sl_1.dout\;
  p160_adc1_oen <= \v2sl_0.dout\;
  p160_adc1_refsel <= \v2sl.dout\;

  concat: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_concat
    generic map (
      din0_width => 1,
      din0_arith => xlUnsigned,
      din0_bin_pt => 0,
      din1_width => 11,
      din1_arith => xlUnsigned,
      din1_bin_pt => 0,
      dout_width => 12,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din0 => \sl2v.dout\,
      din1 => \lsbits.dout\,
      dout => \concat.dout\
    );
  constant1: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant1.dout\
    );
  constant2: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant2.dout\
    );
  constant4: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"0"
    )
    port map (
      dout => \constant4.dout\
    );
  convert: entity work.bb_1113108500_xlconvert
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      bool_conversion => 0,
      latency => 0,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_0.dout\,
      dout => \convert.dout\
    );
  inverter: entity work.bb_1113108500_xlinv
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      latency => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_1.dout\,
      en => \sl2v_2.dout\,
      dout => \inverter.dout\
    );
  inverter1: entity work.bb_1113108500_xlinv
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      latency => 0
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \sl2v_3.dout\,
      en => \sl2v_4.dout\,
      dout => \inverter1.dout\
    );
  lsbits: entity work.bb_1113108500_xlslice
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 11,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      new_lsb => 0,
      new_msb => 10
    )
    port map (
      din => \register.q\,
      dout => \lsbits.dout\
    );
  msbit: entity work.bb_1113108500_xlslice
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      new_lsb => 11,
      new_msb => 11
    )
    port map (
      din => \register.q\,
      dout => \msbit.dout\
    );
  register1: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 1,
      d_arith => xlUnsigned,
      d_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 1,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0"
    )
    port map (
      ce => \.ce_sg\,
      clk => \.clk_sg\,
      clr => '0',
      d => \sl2v_7.dout\,
      en => \sl2v_8.dout\,
      rst => \sl2v_9.dout\,
      q => \register1.q\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 12,
      d_arith => xlUnsigned,
      d_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 12,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \.p160_adc1_data\,
      en => \sl2v_5.dout\,
      rst => \sl2v_6.dout\,
      q => \register.q\
    );
  reinterpret: entity work.bb_1113108500_xlcast
    generic map (
      din_width => 12,
      din_arith => xlUnsigned,
      din_bin_pt => 0,
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 12
    )
    port map (
      din => \concat.dout\,
      dout => \reinterpret.dout\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_3.dout\,
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_4.dout\,
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_6.dout\,
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_5.dout\,
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_4.dout\
    );
  sl2v_5: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_5.dout\
    );
  sl2v_6: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_6.dout\
    );
  sl2v_7: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl_2.dout\,
      dout => \sl2v_7.dout\
    );
  sl2v_8: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_8.dout\
    );
  sl2v_9: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_9.dout\
    );
  v2sl: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant1.dout\,
      dout => \v2sl.dout\
    );
  v2sl_0: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant2.dout\,
      dout => \v2sl_0.dout\
    );
  v2sl_1: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \constant4.dout\,
      dout => \v2sl_1.dout\
    );
  v2sl_2: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \convert.dout\,
      dout => \v2sl_2.dout\
    );
  v2sl_3: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \inverter.dout\,
      dout => \v2sl_3.dout\
    );
  v2sl_4: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \inverter1.dout\,
      dout => \v2sl_4.dout\
    );
  v2sl_5: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \register1.q\,
      dout => \v2sl_5.dout\
    );
  v2sl_6: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \msbit.dout\,
      dout => \v2sl_6.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
-- synopsys translate_off
library XilinxCoreLib;
-- synopsys translate_on
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator is
  generic (
    core_name0: string := "";
    b_width: integer := 8;
    b_bin_pt: integer := 2;
    b_arith: integer := xlUnsigned;
    q_width: integer := 18;
    q_bin_pt: integer := 4;
    q_arith: integer := xlSigned;
    en_arith: integer := xlUnsigned;
    en_bin_pt: integer := 0;
    en_width: integer := 1;
    rst_arith: integer := xlUnsigned;
    rst_bin_pt: integer := 0;
    rst_width: integer := 1;
    c_b_width: integer := 8;
    c_b_type: integer := 1;
    c_out_width: integer := 16;
    c_add_mode: integer := 0;
    c_scale: integer := 0;
    c_high_bit: integer := 15;
    c_saturate: integer := 1;
    c_has_sclr: integer := 1;
    c_has_bypass: integer := 0;
    c_enable_rlocs: integer := 1;
    latency: integer := 1
  );
  port (
    b: in std_logic_vector(b_width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    en: in std_logic_vector(en_width - 1 downto 0);
    rst: in std_logic_vector(rst_width - 1 downto 0);
    q: out std_logic_vector(q_width - 1 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator;
architecture behavior of bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator is
  -- synopsys translate_off
  signal real_b, real_q : real;
   -- synopsys translate_on
  signal internal_ce : std_logic;
  signal sclr : std_logic;
  component accumulator_spartan3_7_0_2c941b68774eb9ea
    port (
      b: in std_logic_vector(b_width - 1 downto 0);
      q: out std_logic_vector(c_out_width - 1 downto 0);
      clk: in std_logic;
      ce: in std_logic;
      sclr: in std_logic
    );
  end component;
  attribute syn_black_box of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component is true;
  attribute fpga_dont_touch of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component is "true";
  attribute box_type of accumulator_spartan3_7_0_2c941b68774eb9ea:
    component  is "black_box";
-- synopsys translate_off
  constant zeroVec: std_logic_vector(c_out_width - 1 downto 0) :=
    (others => '0');
  constant zeroStr : string(1 to c_out_width) :=
    std_logic_vector_to_bin_string(zeroVec);
-- synopsys translate_on
begin
  internal_ce <= ce and en(0);
  sclr <= (clr or rst(0)) and ce;
  comp0: if (not simulating and
             (core_name0 = "accumulator_spartan3_7_0_2c941b68774eb9ea")) generate
    core_instance0: accumulator_spartan3_7_0_2c941b68774eb9ea
      port map (
        b => b,
        clk => clk,
        ce => internal_ce,
        sclr => sclr,
        q => q
      );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "accumulator_spartan3_7_0_2c941b68774eb9ea")) generate
    core_instance1: entity XilinxCoreLib.c_accum_v7_0(behavioral)
      generic map (
        c_sinit_val => zeroStr,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => 0,
        c_scale => c_scale,
        c_has_sinit => 0,
        c_has_c_in => 0,
        c_has_b_out => 0,
        c_ainit_val => zeroStr,
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => 0,
        c_bypass_enable => 0,
        c_has_ovfl => 0,
        c_has_s => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_has_q_c_out => 0,
        c_pipe_stages => 0,
        c_b_value => "0000",
        c_out_width => c_out_width,
        c_has_q_b_out => 0,
        c_has_b_in => 0,
        c_b_constant => 0,
        c_has_ce => 1,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_saturate => c_saturate,
        c_has_bypass => c_has_bypass,
        c_has_aclr => 0,
        c_high_bit => c_high_bit,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        b => b,
        clk => clk,
        ce => internal_ce,
        sclr => sclr,
        q => q
      );
  end generate;
-- synopsys translate_on
end  behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_xlrelational is
   generic (a_width        : integer := 25;
            a_bin_pt       : integer := 19;
            a_arith        : integer := xlSigned;
            b_width        : integer := 2;
            b_bin_pt       : integer := 0;
            b_arith        : integer := xlSigned;
            dout_width     : integer := 1;
            dout_bin_pt    : integer := 0;
            dout_arith     : integer := xlUnsigned;
            en_width       : integer := 5;
            en_bin_pt      : integer := 2;
            en_arith       : integer := xlUnsigned;
            full_width     : integer := 12;
            full_arith     : integer := xlUnsigned;
            full_bin_pt    : integer := 0;
            latency        : integer := 1;
            operator_type  : integer := 1);
   port (a       : in std_logic_vector (a_width-1 downto 0);
         b       : in std_logic_vector (b_width-1 downto 0);
         dout    : out std_logic_vector (dout_width-1 downto 0);
         ce      : in std_logic;
         clr     : in std_logic;
         clk     : in std_logic;
         en      : in std_logic_vector (en_width-1 downto 0));
end bb_1113108500_xlrelational;
architecture behavior of bb_1113108500_xlrelational is
   component bb_1113108500_synth_reg
      generic (width   : integer;
               latency : integer);
      port (i   : in std_logic_vector(width-1 downto 0);
            ce  : in std_logic;
            clr : in std_logic;
            clk : in std_logic;
            o   : out std_logic_vector(width-1 downto 0));
   end component;
   signal full_a     : std_logic_vector (full_width-1 downto 0);
   signal full_b     : std_logic_vector (full_width-1 downto 0);
   signal dout_unreg : std_logic_vector (dout_width-1 downto 0);
   signal dout_reg   : std_logic_vector (dout_width-1 downto 0);
   signal block_ce   : std_logic;
   function compute_relation (
      a : std_logic_vector;
      b : std_logic_vector;
      full_arith, dout_width : integer)
      return std_logic_vector
   is
      variable result     : boolean;
      variable signed_a   : signed (a'range);
      variable signed_b   : signed (b'range);
      variable unsigned_a : unsigned (a'range);
      variable unsigned_b : unsigned (b'range);
      variable synth_dout : std_logic_vector(dout_width-1 downto 0);
   begin
      -- synopsys translate_off
      if ((is_XorU(a)) or (is_XorU(b)) ) then
         synth_dout(0) := '0';
         return synth_dout;
      end if;
      -- synopsys translate_on
      if (full_arith = xlSigned) then
         signed_a := std_logic_vector_to_signed(a);
         signed_b := std_logic_vector_to_signed(b);
         if (operator_type = 0) then
            result := signed_a = signed_b;
         elsif (operator_type = 1) then
            result := signed_a /= signed_b;
         elsif (operator_type = 2) then
            result := signed_a < signed_b;
         elsif (operator_type = 3) then
            result := signed_a > signed_b;
         elsif (operator_type = 4) then
            result := signed_a <= signed_b;
         elsif (operator_type = 5) then
            result := signed_a >= signed_b;
         end if;
      else
         unsigned_a := std_logic_vector_to_unsigned(a);
         unsigned_b := std_logic_vector_to_unsigned(b);
         if (operator_type = 0) then
            result := unsigned_a = unsigned_b;
         elsif (operator_type = 1) then
            result := unsigned_a /= unsigned_b;
         elsif (operator_type = 2) then
            result := unsigned_a < unsigned_b;
         elsif (operator_type = 3) then
            result := unsigned_a > unsigned_b;
         elsif (operator_type = 4) then
            result := unsigned_a <= unsigned_b;
         elsif (operator_type = 5) then
            result := unsigned_a >= unsigned_b;
         end if;
      end if;
      if (result) then
         synth_dout(0) := '1';
      else
         synth_dout(0) := '0';
      end if;
      return synth_dout;
   end;
begin
   block_ce  <= ce and en(0);
   full_a <= align_input(a, a_width, full_bin_pt - a_bin_pt, a_arith, full_width);
   full_b <= align_input(b, b_width, full_bin_pt - b_bin_pt, b_arith, full_width);
   dout_unreg <= compute_relation(full_a, full_b, full_arith, dout_width);
   latency_gt_0 : if (latency > 0) generate
      reg_inst: bb_1113108500_synth_reg
         generic map (width   => dout_width,
                      latency => 1)
         port map (i   => dout_unreg,
                   ce  => block_ce,
                   clr => clr,
                   clk => clk,
                   o   => dout_reg);
   end generate;
   latency_eq_0 : if (latency = 0) generate
      dout_reg <= dout_unreg;
   end generate;
   extra_latency : if (latency > 1) generate
      latency_pipe: bb_1113108500_synth_reg
         generic map (width   => dout_width,
                      latency => latency-1)
         port map (i   => dout_reg,
                   ce  => block_ce,
                   clr => clr,
                   clk => clk,
                   o   => dout);
   end generate;
   no_extra_latency : if (latency = 0 or latency = 1) generate
      dout <= dout_reg;
   end generate;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Arbitrary_Waveform_Gen/Phase Accumulator"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator_x_0 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(5 downto 0);
    out1: out std_logic_vector(7 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator_x_0;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator_x_0 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(5 downto 0);
  signal \constant.dout\: std_logic_vector(7 downto 0);
  signal \phase_accumulator.q\: std_logic_vector(7 downto 0);
  signal \relational.dout\: std_logic_vector(0 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \v2sl.dout\: std_logic;

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  out1 <= \phase_accumulator.q\;

  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 8,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"11000110"
    )
    port map (
      dout => \constant.dout\
    );
  phase_accumulator: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator
    generic map (
      b_width => 6,
      b_arith => xlUnsigned,
      b_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 8,
      q_arith => xlUnsigned,
      q_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "accumulator_spartan3_7_0_2c941b68774eb9ea",
      c_add_mode => 0,
      c_b_type => 1,
      c_b_width => 6,
      c_enable_rlocs => 0,
      c_has_bypass => 0,
      c_has_sclr => 1,
      c_high_bit => 7,
      c_out_width => 8,
      c_saturate => 0,
      c_scale => 0,
      latency => 1
    )
    port map (
      b => \.in1\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      q => \phase_accumulator.q\
    );
  relational: entity work.bb_1113108500_xlrelational
    generic map (
      a_width => 8,
      a_arith => xlUnsigned,
      a_bin_pt => 0,
      b_width => 8,
      b_arith => xlUnsigned,
      b_bin_pt => 0,
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      full_arith => xlUnsigned,
      full_bin_pt => 0,
      full_width => 9,
      latency => 1,
      operator_type => 0
    )
    port map (
      a => \constant.dout\,
      b => \phase_accumulator.q\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v_1.dout\,
      dout => \relational.dout\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => \v2sl.dout\,
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  v2sl: entity work.bb_1113108500_xlslv2sl
    generic map (
      din_width => 1,
      din_arith => xlUnsigned,
      din_bin_pt => 0
    )
    port map (
      din => \relational.dout\,
      dout => \v2sl.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
-- synopsys translate_off
library XilinxCoreLib;
-- synopsys translate_on
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_waveform_generator_w_transposed_w_analog_waveform_storage_rom is
  generic (
    core_name0: string := "";
    latency: integer := 1;
    c_sinit_value: string := "0000";
                -- synopsys translate_off
    c_mem_init_file: string := "null.mif";
                -- synopsys translate_on
                c_has_sinit: integer := 0;
    uid: integer := 0;
    c_width: integer := 12;
    c_address_width: integer := 4;
    c_depth: integer := 4;
    c_pipe_stages: integer := 0
  );
  port (
    addr: in std_logic_vector(c_address_width - 1 downto 0);
    en: in std_logic_vector(0 downto 0);
    rst: in std_logic_vector(0 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    data: out std_logic_vector(c_width - 1 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_waveform_storage_rom;
architecture behavior of bb_1113108500_waveform_generator_w_transposed_w_analog_waveform_storage_rom is
  component bb_1113108500_synth_reg
    generic (
      width: integer;
      latency: integer
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  signal core_addr: std_logic_vector(c_address_width - 1 downto 0);
  signal core_data_out: std_logic_vector(c_width - 1 downto 0);
  signal core_ce, sinit: std_logic;
  component single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95
    port (
                              addr: in std_logic_vector(c_address_width - 1 downto 0);
      clk: in std_logic;
      en: in std_logic;
      dout: out std_logic_vector(c_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component is true;
  attribute fpga_dont_touch of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component is "true";
  attribute box_type of single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95:
    component  is "black_box";
begin
  core_addr <= addr;
  core_ce <= ce and en(0);
        assign_sinit: if (c_has_sinit = 1) generate
        begin
                sinit <= (rst(0) or clr) and core_ce;
        end generate;
  comp0: if (not simulating and
             (core_name0 = "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95")) generate
    core_instance0: single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95
      port map (
        addr => core_addr,
        clk => clk,
        en => core_ce,
        dout => core_data_out
                        );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95")) generate
    core_instance1: entity XilinxCoreLib.blkmemsp_v6_1(behavioral)
      generic map (
        c_has_en => 1,
        c_has_din => 0,
        c_has_limit_data_pitch => 0,
        c_has_sinit => c_has_sinit,
        c_limit_data_pitch => 8,
        c_width => c_width,
        c_sinit_value => c_sinit_value,
        c_addr_width => c_address_width,
        c_has_rfd => 0,
        c_has_we => 0,
        c_depth => c_depth,
        c_write_mode => 0,
        c_pipe_stages => c_pipe_stages,
        c_has_nd => 0,
        c_default_data => "0000",
        c_has_default_data => 0,
        c_mem_init_file => c_mem_init_file,
        c_reg_inputs => 0,
        c_enable_rlocs => 0,
        c_has_rdy => 0
      )
      port map (
        addr => core_addr,
        clk => clk,
        en => core_ce,
        dout => core_data_out
      );
  end generate;
-- synopsys translate_on
  latency_test: if (latency > 1) generate
    reg: bb_1113108500_synth_reg
      generic map (
        width => c_width,
        latency => latency - 1
      )
      port map (
        i => core_data_out,
        ce => core_ce,
        clr => clr,
        clk => clk,
        o => data
      );
  end generate;
  latency_1: if (latency <= 1) generate
    data <= core_data_out;
  end generate;
end  behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Arbitrary_Waveform_Gen"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    out1: out std_logic_vector(11 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \phase_accumulator.out1\: std_logic_vector(7 downto 0);
  signal \phase_increment.dout\: std_logic_vector(5 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \waveform_storage_rom.data\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  out1 <= \waveform_storage_rom.data\;

  phase_accumulator: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_phase_accumulator_x_0
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \phase_increment.dout\,
      out1 => \phase_accumulator.out1\
    );
  phase_increment: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 6,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0,
      const_val => b"000001"
    )
    port map (
      dout => \phase_increment.dout\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  waveform_storage_rom: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_waveform_storage_rom
    generic map (
-- synopsys translate_off
      c_mem_init_file => "waveform_generator_w_transposed_w_analog_Arbitrary_Waveform_Gen_Waveform_storage_ROM.mif",
-- synopsys translate_on
      core_name0 => "single_port_block_memory_spartan3_6_1_fb2a50423c3e3c95",
      c_address_width => 8,
      c_depth => 200,
      c_has_sinit => 0,
      c_pipe_stages => 0,
      c_sinit_value => "0",
      c_width => 12,
      latency => 1
    )
    port map (
      addr => \phase_accumulator.out1\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      data => \waveform_storage_rom.data\
    );
end structural;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- synthesis_translate_off

--library UNISIM;
--use UNISIM.all;

-- synthesis_translate_on

--
-- 	Author : Luc Langlois
--	Xilinx dedicated FAE
--	InSight Components Canada
--	version 1.0 / June 2004

	
entity bb_1113108500_DAC902_P160 is
    Port (
	  clk_in			: in  std_logic;
	  ce_in				: in  std_logic;
	  DATA_IN_2s_complement		: in  std_logic_vector(11 downto 0);
	  
	  clk_in_2x                 	: in  std_logic;
	  ce_in_2x				    : in  std_logic;
	  DATA_IN_2s_complement_2x	: in  std_logic_vector(11 downto 0);

	  PD				: out std_logic;
	  REFSELECT			: out std_logic;
	  DB			 	: out std_logic_vector(11 downto 0);

	  DAC_CLK			: out std_logic;
	  DAC_CLK2			: out std_logic);

end bb_1113108500_DAC902_P160;

architecture Behavioral of bb_1113108500_DAC902_P160 is
begin 
	PD <= '0';
	REFSELECT <= '0';
	CLOCK_OUT_DATA_TO_P160 : process (clk_in)
	begin
		if rising_edge(clk_in) then
			if ce_in_2x = '1' then
	    			if ce_in = '1' then
	        			DB(10 downto 0) <= DATA_IN_2s_complement(10 downto 0);
	        			DB(11) <= NOT(DATA_IN_2s_complement(11));
	        			DAC_CLK <= '1';
	        			DAC_CLK2 <= '0';
	    			else
	        			DAC_CLK <= '0';
	        			DAC_CLK2 <= '1';
        			end if;
       			end if;
		end if;

	end process;

end Behavioral;

-------------------------------------------------------------------
-- System Generator VHDL source file.
-- Copyright (c) 2003 Xilinx, Inc.  All rights reserved.
-- Reproduction or reuse, in any form, without the explicit written
-- consent of Xilinx, Inc., is strictly prohibited.
-------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper is
  port (
    DATA_IN_2s_complement: in std_logic_vector(11 downto 0);
    DATA_IN_2s_complement_2x: in std_logic_vector(11 downto 0);
    clk_in: in std_logic;
    ce_in: in std_logic;
    clk_in_2x: in std_logic;
    ce_in_2x: in std_logic;
    PD: out std_logic;
    REFSELECT: out std_logic;
    DB: out std_logic_vector(11 downto 0);
    DAC_CLK: out std_logic;
    DAC_CLK2: out std_logic
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper is
  component bb_1113108500_DAC902_P160
    port (
      DATA_IN_2s_complement: in std_logic_vector(11 downto 0);
      DATA_IN_2s_complement_2x: in std_logic_vector(11 downto 0);
      clk_in: in std_logic;
      ce_in: in std_logic;
      clk_in_2x: in std_logic;
      ce_in_2x: in std_logic;
      PD: out std_logic;
      REFSELECT: out std_logic;
      DB: out std_logic_vector(11 downto 0);
      DAC_CLK: out std_logic;
      DAC_CLK2: out std_logic
    );
  end component;

  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of bb_1113108500_DAC902_P160: component is true;
  attribute dont_touch of bb_1113108500_DAC902_P160: component is true;

  signal DATA_IN_2s_complement_net: std_logic_vector(11 downto 0);
  signal DATA_IN_2s_complement_2x_net: std_logic_vector(11 downto 0);
  signal clk_in_net: std_logic;
  signal ce_in_net: std_logic;
  signal clk_in_2x_net: std_logic;
  signal ce_in_2x_net: std_logic;
  signal PD_net: std_logic;
  signal REFSELECT_net: std_logic;
  signal DB_net: std_logic_vector(11 downto 0);
  signal DAC_CLK_net: std_logic;
  signal DAC_CLK2_net: std_logic;

begin
  DATA_IN_2s_complement_net <= DATA_IN_2s_complement;
  DATA_IN_2s_complement_2x_net <= DATA_IN_2s_complement_2x;
  clk_in_net <= clk_in;
  ce_in_net <= ce_in;
  clk_in_2x_net <= clk_in_2x;
  ce_in_2x_net <= ce_in_2x;
  PD <= PD_net;
  REFSELECT <= REFSELECT_net;
  DB <= DB_net;
  DAC_CLK <= DAC_CLK_net;
  DAC_CLK2 <= DAC_CLK2_net;
  DAC902_P160_0: bb_1113108500_DAC902_P160
    port map (
      DATA_IN_2s_complement => DATA_IN_2s_complement_net,
      DATA_IN_2s_complement_2x => DATA_IN_2s_complement_2x_net,
      clk_in => clk_in_net,
      ce_in => ce_in_net,
      clk_in_2x => clk_in_2x_net,
      ce_in_2x => ce_in_2x_net,
      PD => PD_net,
      REFSELECT => REFSELECT_net,
      DB => DB_net,
      DAC_CLK => DAC_CLK_net,
      DAC_CLK2 => DAC_CLK2_net
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
-- synopsys translate_off
library unisim;
use unisim.vcomponents.all;
-- synopsys translate_on
entity bb_1113108500_xlusamp is
    generic (d_width      : integer := 5;
             d_bin_pt     : integer := 2;
             d_arith      : integer := xlUnsigned;
             q_width      : integer := 5;
             q_bin_pt     : integer := 2;
             q_arith      : integer := xlUnsigned;
             copy_samples : integer := 0);
    port (d        : in std_logic_vector (d_width-1 downto 0);
          src_clk  : in std_logic;
          src_ce   : in std_logic;
          src_clr  : in std_logic;
          dest_clk : in std_logic;
          dest_ce  : in std_logic;
          dest_clr : in std_logic;
          q        : out std_logic_vector (q_width-1 downto 0));
end bb_1113108500_xlusamp;
architecture struct of bb_1113108500_xlusamp is
    component FDSE
        port (q  : out   std_ulogic;
              d  : in    std_ulogic;
              c  : in    std_ulogic;
              s  : in    std_ulogic;
              ce : in    std_ulogic);
    end component;
    attribute syn_black_box of FDSE : component is true;
    attribute fpga_dont_touch of FDSE : component is "true";
    signal zero    : std_logic_vector (q_width-1 downto 0);
    signal mux_sel : std_logic;
begin
   copy_samples_false : if (copy_samples = 0) generate
      zero <= (others => '0');
      sel_gen : FDSE
         port map (q  => mux_sel,
                   d  => src_ce,
                   c  => src_clk,
                   s  => src_clr,
                   ce => dest_ce);
      q_gen : process (mux_sel, d, zero)
      begin
         if (mux_sel = '1') then
            q <= d;
         else
            q <= zero;
         end if;
      end process;
   end generate;
   copy_samples_true : if (copy_samples = 1) generate
      q <= d;
   end generate;
end architecture struct;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/DAC1 P160 Analog"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    p160_dac1_clk: out std_logic;
    p160_dac1_clk_180: out std_logic;
    p160_dac1_data: out std_logic_vector(11 downto 0);
    p160_dac1_pd: out std_logic;
    p160_dac1_refselect: out std_logic
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog is
  component bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper
    port (
      ce_in: in std_logic;
      ce_in_2x: in std_logic;
      clk_in: in std_logic;
      clk_in_2x: in std_logic;
      data_in_2s_complement: in std_logic_vector(11 downto 0);
      data_in_2s_complement_2x: in std_logic_vector(11 downto 0);
      dac_clk: out std_logic;
      dac_clk2: out std_logic;
      db: out std_logic_vector(11 downto 0);
      pd: out std_logic;
      refselect: out std_logic
    );
  end component;
  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper: component is true;
  attribute dont_touch of bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper: component is true;
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \black_box.dac_clk\: std_logic;
  signal \black_box.dac_clk2\: std_logic;
  signal \black_box.db\: std_logic_vector(11 downto 0);
  signal \black_box.pd\: std_logic;
  signal \black_box.refselect\: std_logic;
  signal \up_sample.q\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.in1\ <= in1;
  p160_dac1_clk <= \black_box.dac_clk\;
  p160_dac1_clk_180 <= \black_box.dac_clk2\;
  p160_dac1_data <= \black_box.db\;
  p160_dac1_pd <= \black_box.pd\;
  p160_dac1_refselect <= \black_box.refselect\;

  black_box: bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog_black_box_wrapper
    port map (
      ce_in => \.ce_2_sg\,
      ce_in_2x => \.ce_sg\,
      clk_in => \.clk_2_sg\,
      clk_in_2x => \.clk_sg\,
      data_in_2s_complement => \.in1\,
      data_in_2s_complement_2x => \up_sample.q\,
      dac_clk => \black_box.dac_clk\,
      dac_clk2 => \black_box.dac_clk2\,
      db => \black_box.db\,
      pd => \black_box.pd\,
      refselect => \black_box.refselect\
    );
  up_sample: entity work.bb_1113108500_xlusamp
    generic map (
      d_width => 12,
      d_arith => xlSigned,
      d_bin_pt => 11,
      q_width => 12,
      q_arith => xlSigned,
      q_bin_pt => 11,
      copy_samples => 1
    )
    port map (
      d => \.in1\,
      dest_ce => '0',
      dest_clk => '0',
      dest_clr => '0',
      src_ce => '0',
      src_clk => '0',
      src_clr => '0',
      q => \up_sample.q\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
-- synopsys translate_off
library XilinxCoreLib;
-- synopsys translate_on
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_waveform_generator_w_transposed_w_analog_addsub is
  generic (
    core_name0: string := "";
    a_width: integer := 16;
    a_bin_pt: integer := 4;
    a_arith: integer := xlUnsigned;
    c_in_width: integer := 16;
    c_in_bin_pt: integer := 4;
    c_in_arith: integer := xlUnsigned;
    c_out_width: integer := 16;
    c_out_bin_pt: integer := 4;
    c_out_arith: integer := xlUnsigned;
    b_width: integer := 8;
    b_bin_pt: integer := 2;
    b_arith: integer := xlUnsigned;
    s_width: integer := 17;
    s_bin_pt: integer := 4;
    s_arith: integer := xlUnsigned;
    rst_width: integer := 1;
    rst_bin_pt: integer := 0;
    rst_arith: integer := xlUnsigned;
    en_width: integer := 1;
    en_bin_pt: integer := 0;
    en_arith: integer := xlUnsigned;
    full_s_width: integer := 17;
    full_s_arith: integer := xlUnsigned;
    mode: integer := xlAddMode;
    extra_registers: integer := 0;
    latency: integer := 0;
    quantization: integer := xlTruncate;
    overflow: integer := xlWrap;
    c_a_width: integer := 16;
    c_b_width: integer := 8;
    c_a_type: integer := 1;
    c_b_type: integer := 1;
    c_add_mode: integer := 0;
    c_has_s: integer := 1;
    c_has_q: integer := 0;
    c_has_sclr: integer := 0;
    c_has_ce: integer := 0;
    c_latency: integer := 0;
    c_output_width: integer := 17;
    c_enable_rlocs: integer := 1;
    c_has_c_in  : integer := 0;
    c_has_b_in  : integer := 0;
    c_has_c_out : integer := 0;
    c_has_q_c_out : integer := 0;
    c_has_b_out : integer := 0;
    c_has_q_b_out : integer := 0;
    c_has_q_ovfl : integer := 0;
    c_has_ovfl : integer := 0;
    core: boolean := false
  );
  port (
    a: in std_logic_vector(a_width - 1 downto 0);
    b: in std_logic_vector(b_width - 1 downto 0);
    c_in : in std_logic_vector (0 downto 0) := "0";
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    rst: in std_logic_vector(rst_width - 1 downto 0);
    en: in std_logic_vector(en_width - 1 downto 0);
    c_out : out std_logic_vector (0 downto 0);
    s: out std_logic_vector(s_width - 1 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_addsub;
architecture behavior of bb_1113108500_waveform_generator_w_transposed_w_analog_addsub is
  component bb_1113108500_synth_addsub
    generic (
      arith_type: integer;
      a_width: integer;
      b_width: integer;
      s_width: integer;
      mode: integer;
      use_cin : integer;
      use_bin : integer;
      latency: integer
    );
    port (
      a: in std_logic_vector(a_width - 1 downto 0);
      b: in std_logic_vector(b_width - 1 downto 0);
      cin : in std_logic_vector(0 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      cout : out std_logic_vector(0 downto 0);
      s: out std_logic_vector(s_width - 1 downto 0)
    );
  end component;
  component bb_1113108500_synth_reg
    generic (
      width: integer := 16;
      latency: integer := 5
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  function format_input(inp: std_logic_vector; old_width, delta, new_arith,
                        new_width: integer)
    return std_logic_vector
  is
    variable vec: std_logic_vector(old_width-1 downto 0);
    variable padded_inp: std_logic_vector((old_width + delta)-1  downto 0);
    variable result: std_logic_vector(new_width-1 downto 0);
  begin
    vec := inp;
    if delta > 0 then
      padded_inp := pad_LSB(vec, old_width+delta);
      result := extend_MSB(padded_inp, new_width, new_arith);
    else
      result := extend_MSB(vec, new_width, new_arith);
    end if;
    return result;
  end;
  constant full_s_bin_pt: integer := fractional_bits(a_bin_pt, b_bin_pt);
  constant full_a_width: integer := full_s_width;
  constant full_b_width: integer := full_s_width;
  signal full_a: std_logic_vector(full_a_width - 1 downto 0);
  signal full_b: std_logic_vector(full_b_width - 1 downto 0);
  signal full_s: std_logic_vector(full_s_width - 1 downto 0);
  signal core_s: std_logic_vector(full_s_width - 1 downto 0);
  signal conv_s: std_logic_vector(s_width - 1 downto 0);
  signal temp_cout : std_logic;
  -- synopsys translate_off
  signal real_a, real_b, real_s: real;
  -- synopsys translate_on
  signal internal_clr: std_logic;
  signal internal_ce: std_logic;
  signal extra_reg_ce: std_logic;
  signal override: std_logic;
  signal logic1: std_logic_vector(0 downto 0);
  component adder_subtracter_spartan3_7_0_dd300a6a577a9d28
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_dd300a6a577a9d28:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_dd300a6a577a9d28:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_dd300a6a577a9d28:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_b0393b040a7a2239
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_b0393b040a7a2239:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_b0393b040a7a2239:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_b0393b040a7a2239:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_6aefb676aff84104
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_6aefb676aff84104:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_6aefb676aff84104:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_6aefb676aff84104:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_286987786e60d22f
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_286987786e60d22f:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_286987786e60d22f:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_286987786e60d22f:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_a797869ef7c4506c
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_a797869ef7c4506c:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_a797869ef7c4506c:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_a797869ef7c4506c:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_03a79fb3fdd760f2
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_03a79fb3fdd760f2:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_03a79fb3fdd760f2:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_03a79fb3fdd760f2:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_1f0a10888efc3008
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_1f0a10888efc3008:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_1f0a10888efc3008:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_1f0a10888efc3008:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_b9ea848f7e94e655
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_b9ea848f7e94e655:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_b9ea848f7e94e655:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_b9ea848f7e94e655:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_dc9bb285e32450cf
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_dc9bb285e32450cf:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_dc9bb285e32450cf:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_dc9bb285e32450cf:
    component  is "black_box";
  component adder_subtracter_spartan3_7_0_df333c257a586c56
    port (
      a: in std_logic_vector(c_a_width - 1 downto 0);
      s: out std_logic_vector(c_output_width - 1 downto 0);
      b: in std_logic_vector(c_b_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of adder_subtracter_spartan3_7_0_df333c257a586c56:
    component is true;
  attribute fpga_dont_touch of adder_subtracter_spartan3_7_0_df333c257a586c56:
    component is "true";
  attribute box_type of adder_subtracter_spartan3_7_0_df333c257a586c56:
    component  is "black_box";
begin
  internal_clr <= (clr or (rst(0))) and ce;
  internal_ce <= ce and en(0);
  logic1(0) <= '1';
  addsub_process: process(a, b, core_s)
  begin
    full_a <= format_input(a, a_width, b_bin_pt - a_bin_pt, a_arith,
                           full_a_width);
    full_b <= format_input(b, b_width, a_bin_pt - b_bin_pt, b_arith,
                           full_b_width);
    conv_s <= convert_type(core_s, full_s_width, full_s_bin_pt, full_s_arith,
                           s_width, s_bin_pt, s_arith, quantization, overflow);
    -- synopsys translate_off
    -- synopsys translate_on
  end process addsub_process;
  synth_behavioral_inst: if not(core) generate
    synth_addsub_inst: bb_1113108500_synth_addsub
      generic map (
        arith_type => full_s_arith,
        a_width => full_a_width,
        b_width => full_b_width,
        s_width => full_s_width,
        mode => mode,
        use_cin => c_has_c_in,
        use_bin => c_has_b_in,
        latency => latency
      )
      port map (
        a => full_a,
        b => full_b,
        cin => c_in,
        ce => internal_ce,
        clr => internal_clr,
        clk => clk,
        cout(0) => temp_cout,
        s => core_s
      );
  end generate;
  comp0: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_dd300a6a577a9d28")) generate
    core_instance0: adder_subtracter_spartan3_7_0_dd300a6a577a9d28
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_dd300a6a577a9d28")) generate
    core_instance1: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp2: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_b0393b040a7a2239")) generate
    core_instance2: adder_subtracter_spartan3_7_0_b0393b040a7a2239
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp3: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_b0393b040a7a2239")) generate
    core_instance3: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp4: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_6aefb676aff84104")) generate
    core_instance4: adder_subtracter_spartan3_7_0_6aefb676aff84104
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp5: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_6aefb676aff84104")) generate
    core_instance5: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp6: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_286987786e60d22f")) generate
    core_instance6: adder_subtracter_spartan3_7_0_286987786e60d22f
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp7: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_286987786e60d22f")) generate
    core_instance7: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp8: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_a797869ef7c4506c")) generate
    core_instance8: adder_subtracter_spartan3_7_0_a797869ef7c4506c
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp9: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_a797869ef7c4506c")) generate
    core_instance9: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp10: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20")) generate
    core_instance10: adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp11: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20")) generate
    core_instance11: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp12: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_03a79fb3fdd760f2")) generate
    core_instance12: adder_subtracter_spartan3_7_0_03a79fb3fdd760f2
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp13: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_03a79fb3fdd760f2")) generate
    core_instance13: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp14: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_1f0a10888efc3008")) generate
    core_instance14: adder_subtracter_spartan3_7_0_1f0a10888efc3008
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp15: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_1f0a10888efc3008")) generate
    core_instance15: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp16: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_b9ea848f7e94e655")) generate
    core_instance16: adder_subtracter_spartan3_7_0_b9ea848f7e94e655
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp17: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_b9ea848f7e94e655")) generate
    core_instance17: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp18: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_dc9bb285e32450cf")) generate
    core_instance18: adder_subtracter_spartan3_7_0_dc9bb285e32450cf
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp19: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_dc9bb285e32450cf")) generate
    core_instance19: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  comp20: if (not simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_df333c257a586c56")) generate
    core_instance20: adder_subtracter_spartan3_7_0_df333c257a586c56
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_off
  comp21: if (simulating and
             (core_name0 = "adder_subtracter_spartan3_7_0_df333c257a586c56")) generate
    core_instance21: entity XilinxCoreLib.c_addsub_v7_0(behavioral)
      generic map (
        c_sinit_val => "0",
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_has_ainit => 0,
        c_sync_priority => 1,
        c_b_type => c_b_type,
        c_has_c_out => c_has_c_out,
        c_has_sinit => 0,
        c_has_c_in => c_has_c_in,
        c_has_b_out => c_has_b_out,
        c_ainit_val => "0",
        c_b_width => c_b_width,
        c_add_mode => c_add_mode,
        c_has_sset => 0,
        c_bypass_low => 0,
        c_has_q_ovfl => c_has_q_ovfl,
        c_bypass_enable => 0,
        c_has_ovfl => c_has_ovfl,
        c_has_s => c_has_s,
        c_has_q => c_has_q,
        c_has_a_signed => 0,
        c_has_aset => 0,
        c_has_add => 0,
        c_has_sclr => c_has_sclr,
        c_latency => c_latency,
        c_has_q_c_out => c_has_q_c_out,
        c_pipe_stages => 1,
        c_b_value => "0",
        c_out_width => c_output_width,
        c_a_width => c_a_width,
        c_has_q_b_out => c_has_q_b_out,
        c_has_b_in => c_has_b_in,
        c_b_constant => 0,
        c_has_ce => c_has_ce,
        c_low_bit => 0,
        c_has_b_signed => 0,
        c_has_bypass => 0,
        c_has_bypass_with_cin => 0,
        c_has_aclr => 0,
        c_high_bit => c_output_width - 1,
        c_enable_rlocs => c_enable_rlocs
      )
      port map (
        a => full_a,
        s => core_s,
        b => full_b
      );
  end generate;
-- synopsys translate_on
  latency_test: if (core) and (extra_registers > 0) generate
      override_test: if (c_latency > 1) generate
       override_pipe: bb_1113108500_synth_reg
          generic map (
            width => 1,
            latency => c_latency)
          port map (
            i => logic1,
            ce => internal_ce,
            clr => internal_clr,
            clk => clk,
            o(0) => override);
       extra_reg_ce <= ce and en(0) and override;
      end generate override_test;
      no_override: if (c_latency = 0) or (c_latency = 1) generate
       extra_reg_ce <= ce and en(0);
      end generate no_override;
      extra_reg: bb_1113108500_synth_reg
        generic map (
          width => s_width,
          latency => extra_registers
        )
        port map (
          i => conv_s,
          ce => extra_reg_ce,
          clr => internal_clr,
          clk => clk,
          o => s
        );
      cout_test : if((c_has_c_out = 1) or
                (c_has_b_out = 1) or
                (c_has_q_c_out = 1) or
                (c_has_q_b_out = 1)) generate
      c_out_extra_reg: bb_1113108500_synth_reg
        generic map (
          width => 1,
          latency => extra_registers
        )
        port map (
          i(0) => temp_cout,
          ce => extra_reg_ce,
          clr => internal_clr,
          clk => clk,
          o => c_out
        );
      end generate cout_test;
  end generate;

  latency_s: if  (not(core) or (latency = 0) or (extra_registers = 0))  generate
    s <= conv_s;
  end generate latency_s;
  latency0: if ( (not(core) or (latency = 0) or (extra_registers = 0)) and
                ((c_has_b_out = 1) or
                (c_has_q_c_out = 1) or
                (c_has_c_out = 1) or
                (c_has_q_b_out = 1)))  generate
    c_out(0) <= temp_cout;
  end generate latency0;
  tie_dangling_cout: if ((c_has_c_out = 0) and
                        (c_has_b_out = 0) and
                        (c_has_q_c_out = 0) and
                        (c_has_q_b_out = 0)) generate
    c_out <= "0";
  end generate tie_dangling_cout;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
-- synopsys translate_off
library XilinxCoreLib;
-- synopsys translate_on
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_waveform_generator_w_transposed_w_analog_mult is
  generic (
    core_name0: string := "";
    a_width: integer := 4;
    a_bin_pt: integer := 2;
    a_arith: integer := xlSigned;
    b_width: integer := 4;
    b_bin_pt: integer := 1;
    b_arith: integer := xlSigned;
    p_width: integer := 8;
    p_bin_pt: integer := 2;
    p_arith: integer := xlSigned;
    rst_width: integer := 1;
    rst_bin_pt: integer := 0;
    rst_arith: integer := xlUnsigned;
    en_width: integer := 1;
    en_bin_pt: integer := 0;
    en_arith: integer := xlUnsigned;
    latency: integer := 1;
    quantization: integer := xlTruncate;
    overflow: integer := xlWrap;
    extra_registers: integer := 0;
    c_a_width: integer := 7;
    c_b_width: integer := 7;
    c_type: integer := 0;
    c_a_type: integer := 0;
    c_b_type: integer := 0;
    c_pipelined: integer := 1;
    bram_addr_width: integer := 8;
    c_baat: integer := 4;
    c_mult_type: integer := 0;
    c_use_luts: integer := 1;
    c_has_q: integer := 1;
    c_has_nd: integer := 0;
    c_has_o: integer := 0;
    c_has_ce: integer := 1;
    oversample: integer := 1;
    multsign: integer := xlSigned;
    c_enable_rlocs: integer := 1;
    c_reg_inputs: integer := 0;
    c_output_hold: integer := 0;
    c_output_width: integer := 16
  );
  port (
    a: in std_logic_vector(a_width - 1 downto 0);
    b: in std_logic_vector(b_width - 1 downto 0);
    ce: in std_logic;
    clr: in std_logic;
    clk: in std_logic;
    core_ce: in std_logic := '0';
    core_clr: in std_logic := '0';
    core_clk: in std_logic := '0';
    rst: in std_logic_vector(rst_width - 1 downto 0);
    en: in std_logic_vector(en_width - 1 downto 0);
    p: out std_logic_vector(p_width - 1 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_mult;
architecture behavior of bb_1113108500_waveform_generator_w_transposed_w_analog_mult is
  component bb_1113108500_synth_reg
    generic (
      width: integer := 16;
      latency: integer := 5
    );
    port (
      i: in std_logic_vector(width - 1 downto 0);
      ce: in std_logic;
      clr: in std_logic;
      clk: in std_logic;
      o: out std_logic_vector(width - 1 downto 0)
    );
  end component;
  component multiplier_spartan3_7_0_5939b28e5fa10f32
    port (
      b: in std_logic_vector(c_b_width - 1 downto 0);
      o: out std_logic_vector(c_output_width - 1 downto 0);
      clk: in std_logic;
      ce: in std_logic;
      sclr: in std_logic;
      a: in std_logic_vector(c_a_width - 1 downto 0)
    );
  end component;
  attribute syn_black_box of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component is true;
  attribute fpga_dont_touch of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component is "true";
  attribute box_type of multiplier_spartan3_7_0_5939b28e5fa10f32:
    component  is "black_box";
  signal tmp_a: std_logic_vector(c_a_width - 1 downto 0);
  signal conv_a: std_logic_vector(c_a_width - 1 downto 0);
  signal tmp_b: std_logic_vector(c_b_width - 1 downto 0);
  signal conv_b: std_logic_vector(c_b_width - 1 downto 0);
  signal tmp_p: std_logic_vector(c_output_width - 1 downto 0);
  signal conv_p: std_logic_vector(p_width - 1 downto 0);
  -- synopsys translate_off
  signal real_a, real_b, real_p: real;
  -- synopsys translate_on
  signal rfd: std_logic;
  signal rdy: std_logic;
  signal nd: std_logic;
  signal internal_ce: std_logic;
  signal internal_clr: std_logic;
  signal internal_core_ce: std_logic;
begin
-- synopsys translate_off
-- synopsys translate_on
  internal_ce <= ce and en(0);
  internal_core_ce <= core_ce and en(0);
  internal_clr <= (clr or rst(0)) and ce;
  nd <= internal_ce;
  input_process:  process (a,b)
  begin
    tmp_a <= zero_ext(a, c_a_width);
    tmp_b <= zero_ext(b, c_b_width);
  end process;
  output_process: process (tmp_p)
  begin
    conv_p <= convert_type(tmp_p, c_output_width, a_bin_pt+b_bin_pt, multsign,
                           p_width, p_bin_pt, p_arith, quantization, overflow);
  end process;
  comp0: if (not simulating and
             (core_name0 = "multiplier_spartan3_7_0_5939b28e5fa10f32")) generate
    core_instance0: multiplier_spartan3_7_0_5939b28e5fa10f32
      port map (
        a => tmp_a,
        clk => clk,
        ce => internal_ce,
        sclr => internal_clr,
        o => tmp_p,
        b => tmp_b
      );
  end generate;
-- synopsys translate_off
  comp1: if (simulating and
             (core_name0 = "multiplier_spartan3_7_0_5939b28e5fa10f32")) generate
    core_instance1: entity XilinxCoreLib.mult_gen_v7_0(behavioral)
      generic map (
        c_v2_speed => 1,
        c_baat => c_baat,
        c_a_type => c_a_type,
        c_sync_enable => 0,
        c_mult_type => c_mult_type,
        c_b_type => c_b_type,
        c_use_luts => c_use_luts,
        c_b_width => c_b_width,
        c_stack_adders => 1,
        c_has_rfd => c_has_nd,
        c_has_q => c_has_q,
        c_has_load_done => 0,
        c_has_o => c_has_o,
        c_has_a_signed => 0,
        c_has_b => 1,
        c_has_sclr => c_has_q,
        c_mem_init_prefix => "mem",
        c_b_value => "1",
        c_has_loadb => 0,
        c_mem_type => 0,
        c_out_width => c_output_width,
        c_a_width =>c_a_width,
        c_b_constant => 0,
        c_reg_a_b_inputs => c_reg_inputs,
        c_has_nd => c_has_nd,
        c_output_hold => c_output_hold,
        c_has_ce => c_has_ce,
        c_has_swapb => 0,
        c_has_aclr => 0,
        c_sqm_type => 0,
        c_pipeline => c_pipelined,
        bram_addr_width => bram_addr_width,
        c_enable_rlocs => c_enable_rlocs,
        c_has_rdy => c_has_nd
      )
      port map (
        a => tmp_a,
        clk => clk,
        ce => internal_ce,
        sclr => internal_clr,
        o => tmp_p,
        b => tmp_b
      );
  end generate;
-- synopsys translate_on
  latency_gt_0: if (extra_registers > 0) generate
    reg: bb_1113108500_synth_reg
      generic map (
        width => p_width,
        latency => extra_registers
      )
      port map (
        i => conv_p,
        ce => internal_ce,
        clr => internal_clr,
        clk => clk,
        o => p
      );
  end generate;
  latency_eq_0: if (latency = 0) or (extra_registers = 0) generate
    p <= conv_p;
  end generate;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(1 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(24 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(1 downto 0);
  signal \addsub.s\: std_logic_vector(24 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(24 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 2,
      b_arith => xlSigned,
      b_bin_pt => 1,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 25,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_dd300a6a577a9d28",
      c_a_type => 0,
      c_a_width => 25,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 25,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 25,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 25,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000001010001"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 25,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 25,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem1"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem1 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(24 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(25 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem1;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem1 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(24 downto 0);
  signal \addsub.s\: std_logic_vector(25 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(25 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 25,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 26,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_b0393b040a7a2239",
      c_a_type => 0,
      c_a_width => 26,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 26,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 26,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 26,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000100011000"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 26,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 26,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"00000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem10"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem10 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(32 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(33 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem10;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem10 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(32 downto 0);
  signal \addsub.s\: std_logic_vector(33 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(33 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 33,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 34,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_6aefb676aff84104",
      c_a_type => 0,
      c_a_width => 34,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 34,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 34,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 34,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000100011000"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 34,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 34,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0000000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem2"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem2 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(25 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(26 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem2;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem2 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(25 downto 0);
  signal \addsub.s\: std_logic_vector(26 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(26 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 26,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 27,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_286987786e60d22f",
      c_a_type => 0,
      c_a_width => 27,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 27,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 27,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 27,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000100111101"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 27,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 27,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem3"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem3 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(26 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(27 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem3;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem3 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(26 downto 0);
  signal \addsub.s\: std_logic_vector(27 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(27 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 27,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 28,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_a797869ef7c4506c",
      c_a_type => 0,
      c_a_width => 28,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 28,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 28,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 28,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000000010100"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 28,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 28,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem4"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem4 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(27 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(28 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem4;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem4 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(27 downto 0);
  signal \addsub.s\: std_logic_vector(28 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(28 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 28,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 29,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_bb1e2a0d283bbb20",
      c_a_type => 0,
      c_a_width => 29,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 29,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 29,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 29,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"111001101111"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 29,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 29,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"00000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem5"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem5 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(28 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(29 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem5;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem5 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(28 downto 0);
  signal \addsub.s\: std_logic_vector(29 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(29 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 29,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 30,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_03a79fb3fdd760f2",
      c_a_type => 0,
      c_a_width => 30,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 30,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 30,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 30,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"010110101111"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 30,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 30,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem6"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem6 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(29 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(30 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem6;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem6 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(29 downto 0);
  signal \addsub.s\: std_logic_vector(30 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(30 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 30,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 31,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_1f0a10888efc3008",
      c_a_type => 0,
      c_a_width => 31,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 31,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 31,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 31,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"111001101111"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 31,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 31,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"0000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem7"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem7 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(30 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(31 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem7;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem7 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(30 downto 0);
  signal \addsub.s\: std_logic_vector(31 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(31 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 31,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 32,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_b9ea848f7e94e655",
      c_a_type => 0,
      c_a_width => 32,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 32,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 32,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 32,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000000010100"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 32,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 32,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"00000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem8"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem8 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(31 downto 0);
    out1: out std_logic_vector(11 downto 0);
    out2: out std_logic_vector(32 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem8;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem8 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(31 downto 0);
  signal \addsub.s\: std_logic_vector(32 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(32 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out1 <= \.in1\;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 32,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 33,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_dc9bb285e32450cf",
      c_a_type => 0,
      c_a_width => 33,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 33,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 33,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 33,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000100111101"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 33,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 33,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"000000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3 VHDL source file.
--
-- Copyright(C) 2004 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user's
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2004 Xilinx, Inc.  All rights
-- reserved.
-------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.bb_1113108500_conv_pkg.all;
entity bb_1113108500_synth_addsub is
  generic (
    arith_type : integer;
    a_width    : integer;
    b_width    : integer;
    s_width    : integer;
    mode       : integer;
    use_cin    : integer;
    use_bin    : integer;
    latency    : integer);
  port (
    a   : in std_logic_vector(a_width-1 downto 0);
    b   : in std_logic_vector(b_width-1 downto 0);
    cin  : in std_logic_vector(0 downto 0) := "0";
    ce  : in std_logic;
    clr : in std_logic;
    clk : in std_logic;
    cout : out std_logic_vector(0 downto 0) := (others => '0');
    s   : out std_logic_vector(s_width-1 downto 0));
end bb_1113108500_synth_addsub;
architecture behavior of bb_1113108500_synth_addsub is
  component bb_1113108500_synth_reg
    generic (
      width   : integer := 16;
      latency : integer := 5);
    port (
      i    : in std_logic_vector(width-1 downto 0);
      ce   : in std_logic;
      clr  : in std_logic;
      clk  : in std_logic;
      o    : out std_logic_vector(width-1 downto 0));
  end component;
  signal result : std_logic_vector(s_width-1 downto 0);
  signal cout_temp : std_logic_vector(0 downto 0) := "0";
  signal internal_cin : std_logic_vector(0 downto 0);
  signal cin_sub : std_logic_vector(0 downto 0);
begin

 cin_test: if  (use_cin = 1 or use_bin = 1)  generate
    internal_cin <= cin;
    cin_sub <= not(cin);
  end generate cin_test;

 cin_test2: if  (use_cin = 0 and use_bin = 0)  generate
    internal_cin(0) <= '0';
    cin_sub(0) <= '0';
  end generate cin_test2;
  addsub_process :  process (a, b, internal_cin, cin_sub)
  begin
    if (mode = xlAddMode) then
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) +
                                std_logic_vector_to_unsigned(b) +
                                std_logic_vector_to_unsigned(internal_cin));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) +
                                std_logic_vector_to_signed(b) +
                                std_logic_vector_to_signed(internal_cin));
      end if;
    else
      if (arith_type = xlUnsigned) then
        result <= unsigned_to_std_logic_vector( std_logic_vector_to_unsigned(a) -
                                std_logic_vector_to_unsigned(b) -
                                std_logic_vector_to_unsigned(cin_sub));
      else
        result <= signed_to_std_logic_vector( std_logic_vector_to_signed(a) -
                               std_logic_vector_to_signed(b) -
                               std_logic_vector_to_signed(cin_sub));
      end if;
    end if;
  end process addsub_process;
  cout_process :  process (result, internal_cin,a,b, cin_sub)
  begin

    if(mode = xlAddMode) then
      cout_temp(0) <= result(s_width - 1);
    else
      if (arith_type = xlUnsigned) then
        if (std_logic_vector_to_signed(b) <= std_logic_vector_to_signed(unsigned_to_std_logic_vector(std_logic_vector_to_unsigned(a) - std_logic_vector_to_unsigned(cin_sub)))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      else
        if (std_logic_vector_to_signed(b) <= (std_logic_vector_to_signed(a) -
                        std_logic_vector_to_signed(cin_sub))) then
                cout_temp(0) <= '1';
        else
                cout_temp(0) <= '0';
        end if;
      end if;
    end if;
  end process cout_process;
  latency_test : if (latency > 0) generate
    reg: bb_1113108500_synth_reg
       generic map (
         width   => s_width,
         latency => latency)
       port map (
         i   => result,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => s);
  end generate;
  cout_test : if (latency > 0) generate
    cout_reg: bb_1113108500_synth_reg
       generic map (
         width   => 1,
         latency => latency)
       port map (
         i   => cout_temp,
         ce  => ce,
         clr => clr,
         clk => clk,
         o   => cout);
  end generate;
  latency0 : if (latency = 0) generate
    s <= result;
    cout <= cout_temp;
  end generate latency0;
end architecture behavior;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11/Subsystem9"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem9 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    in2: in std_logic_vector(33 downto 0);
    out2: out std_logic_vector(34 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem9;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem9 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \.in2\: std_logic_vector(33 downto 0);
  signal \addsub.s\: std_logic_vector(34 downto 0);
  signal \constant.dout\: std_logic_vector(11 downto 0);
  signal \mult.p\: std_logic_vector(23 downto 0);
  signal \register.q\: std_logic_vector(34 downto 0);
  signal \sl2v.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_0.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_1.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_2.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_3.dout\: std_logic_vector(0 downto 0);
  signal \sl2v_4.dout\: std_logic_vector(0 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  \.in2\ <= in2;
  out2 <= \register.q\;

  addsub: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_addsub
    generic map (
      a_width => 24,
      a_arith => xlSigned,
      a_bin_pt => 22,
      b_width => 34,
      b_arith => xlSigned,
      b_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      s_width => 35,
      s_arith => xlSigned,
      s_bin_pt => 22,
      core_name0 => "adder_subtracter_spartan3_7_0_df333c257a586c56",
      c_a_type => 0,
      c_a_width => 35,
      c_add_mode => 0,
      c_b_type => 0,
      c_b_width => 35,
      c_enable_rlocs => 1,
      c_has_b_in => 0,
      c_has_b_out => 0,
      c_has_c_in => 0,
      c_has_c_out => 0,
      c_has_ce => 0,
      c_has_q => 0,
      c_has_q_b_out => 0,
      c_has_q_c_out => 0,
      c_has_s => 1,
      c_has_sclr => 0,
      c_latency => 0,
      c_output_width => 35,
      core => true,
      extra_registers => 0,
      full_s_arith => xlSigned,
      full_s_width => 35,
      latency => 0,
      mode => 1,
      overflow => xlWrap,
      quantization => xlTruncate
    )
    port map (
      a => \mult.p\,
      b => \.in2\,
      ce => '0',
      clk => '0',
      clr => '0',
      en => \sl2v.dout\,
      rst => \sl2v_0.dout\,
      s => \addsub.s\
    );
  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      const_val => b"000001010001"
    )
    port map (
      dout => \constant.dout\
    );
  mult: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_mult
    generic map (
      a_width => 12,
      a_arith => xlSigned,
      a_bin_pt => 11,
      b_width => 12,
      b_arith => xlSigned,
      b_bin_pt => 11,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      p_width => 24,
      p_arith => xlSigned,
      p_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      core_name0 => "multiplier_spartan3_7_0_5939b28e5fa10f32",
      bram_addr_width => 4,
      c_a_type => 0,
      c_a_width => 12,
      c_b_type => 0,
      c_b_width => 12,
      c_baat => 12,
      c_enable_rlocs => 1,
      c_has_ce => 1,
      c_has_nd => 0,
      c_has_o => 1,
      c_has_q => 0,
      c_mult_type => 0,
      c_output_hold => 0,
      c_output_width => 24,
      c_pipelined => 1,
      c_reg_inputs => 0,
      c_type => 0,
      c_use_luts => 1,
      extra_registers => 0,
      latency => 3,
      multsign => xlSigned,
      overflow => xlWrap,
      oversample => 1,
      quantization => xlTruncate
    )
    port map (
      a => \.in1\,
      b => \constant.dout\,
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      core_ce => '0',
      core_clk => '0',
      core_clr => '0',
      en => \sl2v_1.dout\,
      rst => \sl2v_2.dout\,
      p => \mult.p\
    );
  register_x_0: entity work.bb_1113108500_xlregister
    generic map (
      d_width => 35,
      d_arith => xlSigned,
      d_bin_pt => 22,
      en_width => 1,
      en_arith => xlUnsigned,
      en_bin_pt => 0,
      q_width => 35,
      q_arith => xlSigned,
      q_bin_pt => 22,
      rst_width => 1,
      rst_arith => xlUnsigned,
      rst_bin_pt => 0,
      init_value => b"00000000000000000000000000000000000"
    )
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      d => \addsub.s\,
      en => \sl2v_3.dout\,
      rst => \sl2v_4.dout\,
      q => \register.q\
    );
  sl2v: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v.dout\
    );
  sl2v_0: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_0.dout\
    );
  sl2v_1: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_1.dout\
    );
  sl2v_2: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_2.dout\
    );
  sl2v_3: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '1',
      dout => \sl2v_3.dout\
    );
  sl2v_4: entity work.bb_1113108500_xlsl2slv
    generic map (
      dout_width => 1,
      dout_arith => xlUnsigned,
      dout_bin_pt => 0
    )
    port map (
      din => '0',
      dout => \sl2v_4.dout\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog/Transposed_fir_11"

entity bb_1113108500_waveform_generator_w_transposed_w_analog_transposed_fir_11 is
  port (
    ce_2_sg: in std_logic;
    clk_2_sg: in std_logic;
    in1: in std_logic_vector(11 downto 0);
    out2: out std_logic_vector(11 downto 0)
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog_transposed_fir_11;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog_transposed_fir_11 is
  signal \.ce_2_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.in1\: std_logic_vector(11 downto 0);
  signal \constant.dout\: std_logic_vector(1 downto 0);
  signal \convert.dout\: std_logic_vector(11 downto 0);
  signal \subsystem.out1\: std_logic_vector(11 downto 0);
  signal \subsystem.out2\: std_logic_vector(24 downto 0);
  signal \subsystem1.out1\: std_logic_vector(11 downto 0);
  signal \subsystem1.out2\: std_logic_vector(25 downto 0);
  signal \subsystem10.out1\: std_logic_vector(11 downto 0);
  signal \subsystem10.out2\: std_logic_vector(33 downto 0);
  signal \subsystem2.out1\: std_logic_vector(11 downto 0);
  signal \subsystem2.out2\: std_logic_vector(26 downto 0);
  signal \subsystem3.out1\: std_logic_vector(11 downto 0);
  signal \subsystem3.out2\: std_logic_vector(27 downto 0);
  signal \subsystem4.out1\: std_logic_vector(11 downto 0);
  signal \subsystem4.out2\: std_logic_vector(28 downto 0);
  signal \subsystem5.out1\: std_logic_vector(11 downto 0);
  signal \subsystem5.out2\: std_logic_vector(29 downto 0);
  signal \subsystem6.out1\: std_logic_vector(11 downto 0);
  signal \subsystem6.out2\: std_logic_vector(30 downto 0);
  signal \subsystem7.out1\: std_logic_vector(11 downto 0);
  signal \subsystem7.out2\: std_logic_vector(31 downto 0);
  signal \subsystem8.out1\: std_logic_vector(11 downto 0);
  signal \subsystem8.out2\: std_logic_vector(32 downto 0);
  signal \subsystem9.out2\: std_logic_vector(34 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.in1\ <= in1;
  out2 <= \convert.dout\;

  constant_x_0: entity work.bb_1113108500_xlconstant
    generic map (
      dout_width => 2,
      dout_arith => xlSigned,
      dout_bin_pt => 1,
      const_val => b"00"
    )
    port map (
      dout => \constant.dout\
    );
  convert: entity work.bb_1113108500_xlconvert
    generic map (
      din_width => 35,
      din_arith => xlSigned,
      din_bin_pt => 22,
      dout_width => 12,
      dout_arith => xlSigned,
      dout_bin_pt => 11,
      bool_conversion => 0,
      latency => 0,
      overflow => xlSaturate,
      quantization => xlTruncate
    )
    port map (
      ce => '0',
      clk => '0',
      clr => '0',
      din => \subsystem9.out2\,
      dout => \convert.dout\
    );
  subsystem: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \.in1\,
      in2 => \constant.dout\,
      out1 => \subsystem.out1\,
      out2 => \subsystem.out2\
    );
  subsystem1: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem1
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem.out1\,
      in2 => \subsystem.out2\,
      out1 => \subsystem1.out1\,
      out2 => \subsystem1.out2\
    );
  subsystem10: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem10
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem8.out1\,
      in2 => \subsystem8.out2\,
      out1 => \subsystem10.out1\,
      out2 => \subsystem10.out2\
    );
  subsystem2: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem2
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem1.out1\,
      in2 => \subsystem1.out2\,
      out1 => \subsystem2.out1\,
      out2 => \subsystem2.out2\
    );
  subsystem3: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem3
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem2.out1\,
      in2 => \subsystem2.out2\,
      out1 => \subsystem3.out1\,
      out2 => \subsystem3.out2\
    );
  subsystem4: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem4
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem3.out1\,
      in2 => \subsystem3.out2\,
      out1 => \subsystem4.out1\,
      out2 => \subsystem4.out2\
    );
  subsystem5: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem5
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem4.out1\,
      in2 => \subsystem4.out2\,
      out1 => \subsystem5.out1\,
      out2 => \subsystem5.out2\
    );
  subsystem6: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem6
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem5.out1\,
      in2 => \subsystem5.out2\,
      out1 => \subsystem6.out1\,
      out2 => \subsystem6.out2\
    );
  subsystem7: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem7
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem6.out1\,
      in2 => \subsystem6.out2\,
      out1 => \subsystem7.out1\,
      out2 => \subsystem7.out2\
    );
  subsystem8: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem8
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem7.out1\,
      in2 => \subsystem7.out2\,
      out1 => \subsystem8.out1\,
      out2 => \subsystem8.out2\
    );
  subsystem9: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_subsystem9
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \subsystem10.out1\,
      in2 => \subsystem10.out2\,
      out2 => \subsystem9.out2\
    );
end structural;

-------------------------------------------------------------------
-- System Generator version 6.3.p04 VHDL source file.
--
-- Copyright(C) 2005 by Xilinx, Inc.  All rights reserved.  This
-- text/file contains proprietary, confidential information of Xilinx,
-- Inc., is distributed under license from Xilinx, Inc., and may be used,
-- copied and/or disclosed only pursuant to the terms of a valid license
-- agreement with Xilinx, Inc.  Xilinx hereby grants you a license to use
-- this text/file solely for design, simulation, implementation and
-- creation of design files limited to Xilinx devices or technologies.
-- Use with non-Xilinx devices or technologies is expressly prohibited
-- and immediately terminates your license unless covered by a separate
-- agreement.
--
-- Xilinx is providing this design, code, or information "as is" solely
-- for use in developing programs and solutions for Xilinx devices.  By
-- providing this design, code, or information as one possible
-- implementation of this feature, application or standard, Xilinx is
-- making no representation that this implementation is free from any
-- claims of infringement.  You are responsible for obtaining any rights
-- you may require for your implementation.  Xilinx expressly disclaims
-- any warranty whatsoever with respect to the adequacy of the
-- implementation, including but not limited to warranties of
-- merchantability or fitness for a particular purpose.
--
-- Xilinx products are not intended for use in life support appliances,
-- devices, or systems.  Use in such applications is expressly prohibited.
--
-- Any modifications that are made to the source code are done at the user’s
-- sole risk and will be unsupported.
--
-- This copyright and support notice must be retained as part of this
-- text at all times.  (c) Copyright 1995-2005 Xilinx, Inc. 
-- All rights reserved.
--------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.bb_1113108500_conv_pkg.all;
use work.bb_1113108500_clock_pkg.all;

-- Generated from Simulink block "waveform_generator_w_transposed_w_analog"

entity bb_1113108500_waveform_generator_w_transposed_w_analog is
  port (
    ce_2_sg: in std_logic;
    ce_sg: in std_logic;
    clk_2_sg: in std_logic;
    clk_sg: in std_logic;
    p160_adc1_data: in std_logic_vector(11 downto 0);
    p160_adc1_clk: out std_logic;
    p160_adc1_fssel: out std_logic;
    p160_adc1_oen: out std_logic;
    p160_adc1_refsel: out std_logic;
    p160_dac1_clk: out std_logic;
    p160_dac1_clk_180: out std_logic;
    p160_dac1_data: out std_logic_vector(11 downto 0);
    p160_dac1_pd: out std_logic;
    p160_dac1_refselect: out std_logic
  );
end bb_1113108500_waveform_generator_w_transposed_w_analog;

architecture structural of bb_1113108500_waveform_generator_w_transposed_w_analog is
  component waveform_generator_w_transposed_w_analog_chipscope
    port (
      ce: in std_logic;
      clk: in std_logic;
      clr: in std_logic;
      data0: in std_logic_vector(11 downto 0);
      data1: in std_logic_vector(11 downto 0);
      trig0: in std_logic_vector(11 downto 0)
    );
  end component;
  attribute syn_noprune: boolean;
  attribute dont_touch: boolean;
  attribute syn_noprune of waveform_generator_w_transposed_w_analog_chipscope: component is true;
  attribute dont_touch of waveform_generator_w_transposed_w_analog_chipscope: component is true;
  signal \.ce_2_sg\: std_logic;
  signal \.ce_sg\: std_logic;
  signal \.clk_2_sg\: std_logic;
  signal \.clk_sg\: std_logic;
  signal \.p160_adc1_data\: std_logic_vector(11 downto 0);
  signal \adc1_p160_analog1.digital\: std_logic_vector(11 downto 0);
  signal \adc1_p160_analog1.p160_adc1_clk\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_fssel\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_oen\: std_logic;
  signal \adc1_p160_analog1.p160_adc1_refsel\: std_logic;
  signal \arbitrary_waveform_gen.out1\: std_logic_vector(11 downto 0);
  signal \dac1_p160_analog.p160_dac1_clk\: std_logic;
  signal \dac1_p160_analog.p160_dac1_clk_180\: std_logic;
  signal \dac1_p160_analog.p160_dac1_data\: std_logic_vector(11 downto 0);
  signal \dac1_p160_analog.p160_dac1_pd\: std_logic;
  signal \dac1_p160_analog.p160_dac1_refselect\: std_logic;
  signal \transposed_fir_11.out2\: std_logic_vector(11 downto 0);

begin
  \.ce_2_sg\ <= ce_2_sg;
  \.ce_sg\ <= ce_sg;
  \.clk_2_sg\ <= clk_2_sg;
  \.clk_sg\ <= clk_sg;
  \.p160_adc1_data\ <= p160_adc1_data;
  p160_adc1_clk <= \adc1_p160_analog1.p160_adc1_clk\;
  p160_adc1_fssel <= \adc1_p160_analog1.p160_adc1_fssel\;
  p160_adc1_oen <= \adc1_p160_analog1.p160_adc1_oen\;
  p160_adc1_refsel <= \adc1_p160_analog1.p160_adc1_refsel\;
  p160_dac1_clk <= \dac1_p160_analog.p160_dac1_clk\;
  p160_dac1_clk_180 <= \dac1_p160_analog.p160_dac1_clk_180\;
  p160_dac1_data <= \dac1_p160_analog.p160_dac1_data\;
  p160_dac1_pd <= \dac1_p160_analog.p160_dac1_pd\;
  p160_dac1_refselect <= \dac1_p160_analog.p160_dac1_refselect\;

  adc1_p160_analog1: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_adc1_p160_analog1
    port map (
      ce_2_sg => \.ce_2_sg\,
      ce_sg => \.ce_sg\,
      clk_2_sg => \.clk_2_sg\,
      clk_sg => \.clk_sg\,
      p160_adc1_data => \.p160_adc1_data\,
      digital => \adc1_p160_analog1.digital\,
      p160_adc1_clk => \adc1_p160_analog1.p160_adc1_clk\,
      p160_adc1_fssel => \adc1_p160_analog1.p160_adc1_fssel\,
      p160_adc1_oen => \adc1_p160_analog1.p160_adc1_oen\,
      p160_adc1_refsel => \adc1_p160_analog1.p160_adc1_refsel\
    );
  arbitrary_waveform_gen: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_arbitrary_waveform_gen
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      out1 => \arbitrary_waveform_gen.out1\
    );
  chipscope: waveform_generator_w_transposed_w_analog_chipscope
    port map (
      ce => \.ce_2_sg\,
      clk => \.clk_2_sg\,
      clr => '0',
      data0 => \arbitrary_waveform_gen.out1\,
      data1 => \adc1_p160_analog1.digital\,
      trig0 => \transposed_fir_11.out2\
    );
  dac1_p160_analog: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_dac1_p160_analog
    port map (
      ce_2_sg => \.ce_2_sg\,
      ce_sg => \.ce_sg\,
      clk_2_sg => \.clk_2_sg\,
      clk_sg => \.clk_sg\,
      in1 => \transposed_fir_11.out2\,
      p160_dac1_clk => \dac1_p160_analog.p160_dac1_clk\,
      p160_dac1_clk_180 => \dac1_p160_analog.p160_dac1_clk_180\,
      p160_dac1_data => \dac1_p160_analog.p160_dac1_data\,
      p160_dac1_pd => \dac1_p160_analog.p160_dac1_pd\,
      p160_dac1_refselect => \dac1_p160_analog.p160_dac1_refselect\
    );
  transposed_fir_11: entity work.bb_1113108500_waveform_generator_w_transposed_w_analog_transposed_fir_11
    port map (
      ce_2_sg => \.ce_2_sg\,
      clk_2_sg => \.clk_2_sg\,
      in1 => \arbitrary_waveform_gen.out1\,
      out2 => \transposed_fir_11.out2\
    );
end structural;
