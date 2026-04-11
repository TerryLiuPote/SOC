//-----------------------------------------------------------------------------
// The confidential and proprietary information contained in this file may
// only be used by a person authorised under and to the extent permitted
// by a subsisting licensing agreement from Arm Limited or its affiliates.
//
//            (C) COPYRIGHT 2015-2023 Arm Limited or its affiliates.
//                ALL RIGHTS RESERVED
//
// This entire notice must be reproduced on all copies of this file
// and copies of this file may only be made by a person if such person is
// permitted to do so under the terms of a subsisting license agreement
// from Arm Limited or its affiliates.
//
//            Release Information : BLACKHAWK-MP211-r0p1-00eac0
//
//-----------------------------------------------------------------------------
// SystemVerilog-2017 (IEEE Std 1800-2017)
//-----------------------------------------------------------------------------



`include "bhk_header.sv"


module bhk_vx_sm4_sbox
(


  input wire  [7:0] sboxin,
  output wire [7:0] sboxout
);









  assign sboxout[7] = (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[1]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[7]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[2]&!sboxin[1]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[3]&sboxin[2]&!sboxin[0]) | (sboxin[6]&!sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&!sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[3]&sboxin[2]&!sboxin[0]) | (!sboxin[7]&sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[0]) | (!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[5]&!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[2]);

  assign sboxout[6] = (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]&!sboxin[0]) | (!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (
    sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[1]) | (!sboxin[7]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]&sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[3]&!sboxin[1]&!sboxin[0]) | (sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (
    !sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[0]) | (
    !sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[0]) | (sboxin[7]&sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]&sboxin[2]
    &!sboxin[1]) | (!sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[6]&!sboxin[4]&sboxin[2]
    &!sboxin[1]&sboxin[0]) | (sboxin[6]&sboxin[4]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]);

  assign sboxout[5] = (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[5]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]&sboxin[0]) | (
    sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[3]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[1]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]
    &!sboxin[0]) | (sboxin[7]&!sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[3]
    &!sboxin[2]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[1]) | (!sboxin[6]&sboxin[5]&!sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[2]&!sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&sboxin[0]);

  assign sboxout[4] = (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[5]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]
    &!sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &!sboxin[5]&!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[5]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]
    &sboxin[3]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]) | (sboxin[7]
    &!sboxin[5]&!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]) | (sboxin[7]&sboxin[6]
    &!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]);

  assign sboxout[3] = (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[3]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[5]&!sboxin[4]
    &!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[0]) | (sboxin[6]
    &!sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[1]) | (sboxin[7]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[5]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (
    sboxin[7]&!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]) | (!sboxin[6]&sboxin[5]&sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]);

  assign sboxout[2] = (!sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]
    &sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[6]
    &sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[2]
    &!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[0]) | (!sboxin[7]&!sboxin[5]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]) | (!sboxin[7]&!sboxin[6]&!sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]
    &sboxin[3]&sboxin[2]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[1]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]) | (sboxin[7]&sboxin[6]&sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[0]) | (!sboxin[7]&sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[2]
    &!sboxin[1]&sboxin[0]) | (sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[0]) | (!sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]
    &sboxin[2]) | (sboxin[7]&!sboxin[5]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]&sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[5]&sboxin[4]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]) | (sboxin[7]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]);

  assign sboxout[1] = (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]) | (!sboxin[7]&!sboxin[6]&sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]
    &!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &!sboxin[5]&sboxin[4]&sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[1]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &!sboxin[3]&!sboxin[2]&sboxin[1]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]
    &!sboxin[3]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[3]&!sboxin[2]&sboxin[0]) | (!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]) | (!sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]
    &sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]) | (
    sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[3]&sboxin[2]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[5]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[3]
    &sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[3]&sboxin[2]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]) | (!sboxin[6]&!sboxin[5]
    &!sboxin[4]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[2]);

  assign sboxout[0] = (!sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]
    &sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]&sboxin[0]) | (
    sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (
    sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]
    &!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&sboxin[5]
    &sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]
    &sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&!sboxin[1]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[6]&sboxin[5]
    &!sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[0]) | (
    !sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]&sboxin[1]
    &!sboxin[0]) | (!sboxin[7]&!sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[2]
    &sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]
    &!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    sboxin[7]&sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[1]&!sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &!sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&sboxin[1]
    &sboxin[0]) | (sboxin[6]&!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[2]
    &sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &!sboxin[2]&sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[3]
    &!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]
    &sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[2]&sboxin[1]
    &!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[5]&!sboxin[4]&!sboxin[2]
    &sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]&sboxin[4]&!sboxin[3]
    &!sboxin[2]&sboxin[1]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[5]
    &sboxin[4]&sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&sboxin[4]&!sboxin[3]&!sboxin[1]&sboxin[0]) | (sboxin[7]
    &!sboxin[6]&sboxin[5]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    sboxin[7]&!sboxin[6]&sboxin[4]&sboxin[3]&!sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[3]
    &sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]
    &sboxin[3]&!sboxin[2]&sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[5]
    &!sboxin[4]&sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&!sboxin[5]
    &sboxin[4]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[6]
    &sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]) | (sboxin[7]
    &sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]&sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&!sboxin[4]&sboxin[2]&!sboxin[1]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&!sboxin[5]&sboxin[4]
    &sboxin[3]&!sboxin[2]&!sboxin[1]&!sboxin[0]) | (sboxin[7]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[0]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[3]&!sboxin[1]&!sboxin[0]) | (!sboxin[6]&sboxin[5]
    &!sboxin[4]&sboxin[3]&!sboxin[2]&sboxin[1]) | (sboxin[7]&sboxin[6]
    &!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[0]) | (sboxin[7]&!sboxin[6]
    &!sboxin[5]&!sboxin[4]&sboxin[3]&!sboxin[1]) | (sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[1]&!sboxin[0]) | (sboxin[7]
    &!sboxin[5]&!sboxin[4]&!sboxin[3]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (
    !sboxin[6]&sboxin[4]&sboxin[3]&sboxin[2]&!sboxin[1]&!sboxin[0]) | (
    !sboxin[7]&!sboxin[6]&sboxin[5]&sboxin[4]&sboxin[3]&sboxin[2]
    &!sboxin[0]) | (!sboxin[6]&!sboxin[5]&!sboxin[4]&!sboxin[3]&sboxin[2]
    &sboxin[0]) | (sboxin[7]&!sboxin[6]&!sboxin[5]&sboxin[4]&sboxin[3]
    &sboxin[2]&!sboxin[0]) | (!sboxin[7]&sboxin[6]&!sboxin[4]&!sboxin[3]
    &sboxin[2]&!sboxin[1]&!sboxin[0]) | (!sboxin[7]&!sboxin[6]&sboxin[5]
    &sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]) | (!sboxin[7]&sboxin[6]
    &sboxin[5]&sboxin[4]&!sboxin[3]&sboxin[2]&!sboxin[1]) | (sboxin[6]
    &!sboxin[5]&!sboxin[4]&!sboxin[2]&!sboxin[1]) | (!sboxin[6]&sboxin[5]
    &sboxin[4]&!sboxin[2]&!sboxin[1]&sboxin[0]) | (sboxin[7]&!sboxin[5]
    &!sboxin[3]&sboxin[2]&sboxin[1]&sboxin[0]) | (sboxin[7]&sboxin[6]
    &!sboxin[5]&!sboxin[3]&sboxin[2]&!sboxin[1]&sboxin[0]);





endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
