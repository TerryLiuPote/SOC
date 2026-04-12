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


module bhk_vx_sm3partw1
(



  
  input wire  [127:32]   Vm,
  input wire  [127:0]    Vn,
  input wire  [127:0]    Vd,

  output wire [127:0]    Vdout

);







  wire [95:0]                            tmp1;
  wire [31:0]                            tmp2;
  wire [127:96]                          tmp3;

   assign tmp1[95:0] = Vd[95:0] ^ Vn[95:0] ^ { {Vm[112:96], Vm[127:113]},    
                                               {Vm[ 80:64], Vm[ 95: 81]},    
                                               {Vm[ 48:32], Vm[ 63: 49]} };  

   assign tmp2[31: 0]  = tmp1[31: 0] ^ {tmp1[16: 0], tmp1[31:17]}  
                                     ^ {tmp1[ 8: 0], tmp1[31: 9]}; 

   assign Vdout[31: 0] = tmp2[31: 0];

   assign Vdout[63:32] = tmp1[63:32] ^ {tmp1[48:32], tmp1[63:49]}  
                                     ^ {tmp1[40:32], tmp1[63:41]}; 

   assign Vdout[95:64] = tmp1[95:64] ^ {tmp1[80:64], tmp1[95:81]}  
                                     ^ {tmp1[72:64], tmp1[95:73]}; 

   assign tmp3[127:96] =  Vd[127:96] ^ Vn[127:96] ^ {tmp2[16:0], tmp2[31:17]};  

   assign Vdout[127:96] = tmp3[127:96] ^ {tmp3[112:96], tmp3[127:113]}  
                                       ^ {tmp3[104:96], tmp3[127:105]}; 


endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
