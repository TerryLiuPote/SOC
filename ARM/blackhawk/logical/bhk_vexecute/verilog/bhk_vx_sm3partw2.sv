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


module bhk_vx_sm3partw2
(


  
  input wire  [127:0]    Vm,
  input wire  [127:0]    Vn,
  input wire  [127:0]    Vd,

  output wire [127:0]    Vdout

);







  wire [127:0]                           tmp1;
  wire [127:0]                           tmp2;
  wire [31:0]                            tmp3;
  wire [31:0]                            tmp4;
  wire [31:0]                            tmp5;

    assign tmp1[127:0] = Vn[127:0] ^ { {Vm[120:96], Vm[127:121]},    
                                       {Vm[ 88:64], Vm[ 95: 89]},    
                                       {Vm[ 56:32], Vm[ 63: 57]},    
                                       {Vm[ 24: 0], Vm[ 31: 25]} };  

    assign tmp2[127:0] = Vd[127:0] ^ tmp1[127:0];

    assign tmp3[31:0] = {tmp1[16:0], tmp1[31:17]};  

    assign tmp4[31:0] = tmp3[31:0] ^ {tmp3[16:0], tmp3[31:17]}  
                                   ^ {tmp3[ 8:0], tmp3[31: 9]}; 

    assign tmp5[31:0] = tmp2[127:96] ^ tmp4[31:0];

    assign Vdout[127:0] =  {tmp5[31:0], tmp2[95:0]};

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
