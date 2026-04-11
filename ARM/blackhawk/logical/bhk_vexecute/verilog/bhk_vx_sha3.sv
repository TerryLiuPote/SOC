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


module bhk_vx_sha3
(


  input wire             eor3_v1_i,
  input wire             rax1_v1_i,
  input wire             xar_v1_i,
  input wire             bcax_v1_i,        
  input wire             xar_sve2_v1_i,
  input wire  [127:0]    opa_v1_i,
  input wire  [127:0]    opb_v1_i,
  input wire  [127:0]    opc_v1_i,
  input wire  [5:0]      rot_v1_i,
  input wire  [1:0]      esize_v1_i,
  output wire [127:0]    sha3_v1_o
);







  wire [127:0]                           src0;
  wire [127:0]                           src1;
  wire [127:0]                           src2;
  wire [127:0]                           xar8_l0_v1;
  wire [127:0]                           xar8_l1_v1;
  wire [127:0]                           xar08_v1;
  wire [127:0]                           xar16_l0_v1;
  wire [127:0]                           xar16_l1_v1;
  wire [127:0]                           xar16_l2_v1;
  wire [127:0]                           xar16_v1;
  wire [127:0]                           xar32_l0_v1;
  wire [127:0]                           xar32_l1_v1;
  wire [127:0]                           xar32_l2_v1;
  wire [127:0]                           xar32_l3_v1;
  wire [127:0]                           xar32_v1;
  wire [127:0]                           xar64_l0_v1;
  wire [127:0]                           xar64_l1_v1;
  wire [127:0]                           xar64_l2_v1;
  wire [127:0]                           xar64_l3_v1;
  wire [127:0]                           xar64_l4_v1;
  wire [127:0]                           xar64_v1;
  wire [127:0]                           xor3_v1;
  wire [127:0]                           xor_v1;


assign src0[127:0] = opa_v1_i[127:0];

assign src1[127:0] = {128{eor3_v1_i | xar_v1_i | xar_sve2_v1_i}} & opb_v1_i[127:0];

assign src2[127:0] = ({128{ eor3_v1_i }} &  opc_v1_i[127:0])
                   | ({128{ rax1_v1_i }} & {opb_v1_i[126:64], opb_v1_i[127], opb_v1_i[62:0], opb_v1_i[63]})
                   | ({128{ bcax_v1_i }} & (opb_v1_i[127:0] & ~opc_v1_i[127:0]));

assign  xor_v1[127:0] =   src0[127:0] ^ src1[127:0];
assign xor3_v1[127:0] = xor_v1[127:0] ^ src2[127:0]; 



assign xar64_l0_v1[127:0] = rot_v1_i[0] ? {xor_v1[064:064], xor_v1[127:065], xor_v1[00:00], xor_v1[63:1]}
                                        :  xor_v1[127:0];

assign xar64_l1_v1[127:0] = rot_v1_i[1] ? {xar64_l0_v1[065:064], xar64_l0_v1[127:066], xar64_l0_v1[1:00], xar64_l0_v1[63:2]}
                                        :  xar64_l0_v1[127:0];

assign xar64_l2_v1[127:0] = rot_v1_i[2] ? {xar64_l1_v1[067:064], xar64_l1_v1[127:068], xar64_l1_v1[3:00], xar64_l1_v1[63:4]}
                                        :  xar64_l1_v1[127:0];

assign xar64_l3_v1[127:0] = rot_v1_i[3] ? {xar64_l2_v1[071:064], xar64_l2_v1[127:072], xar64_l2_v1[7:00], xar64_l2_v1[63:8]}
                                        :  xar64_l2_v1[127:0];

assign xar64_l4_v1[127:0] = rot_v1_i[4] ? {xar64_l3_v1[079:064], xar64_l3_v1[127:080], xar64_l3_v1[15:00], xar64_l3_v1[63:16]}
                                        :  xar64_l3_v1[127:0];

assign    xar64_v1[127:0] = rot_v1_i[5] ? {xar64_l4_v1[095:064], xar64_l4_v1[127:096], xar64_l4_v1[31:00], xar64_l4_v1[63:32]}
                                        :  xar64_l4_v1[127:0];

assign xar32_l0_v1[127:0] = rot_v1_i[0] ? {xor_v1[96:96], xor_v1[127:97], xor_v1[64:64], xor_v1[95:65],
                                           xor_v1[32:32], xor_v1[063:33], xor_v1[00:00], xor_v1[31:01]} 
                                        :  xor_v1[127:0];

assign xar32_l1_v1[127:0] = rot_v1_i[1] ? {xar32_l0_v1[97:96], xar32_l0_v1[127:98], xar32_l0_v1[65:64], xar32_l0_v1[95:66],
                                           xar32_l0_v1[33:32], xar32_l0_v1[063:34], xar32_l0_v1[01:00], xar32_l0_v1[31:02]} 
                                        :  xar32_l0_v1[127:0];

assign xar32_l2_v1[127:0] = rot_v1_i[2] ? {xar32_l1_v1[099:096], xar32_l1_v1[127:100], xar32_l1_v1[67:64], xar32_l1_v1[95:68],
                                           xar32_l1_v1[035:032], xar32_l1_v1[063:036], xar32_l1_v1[03:00], xar32_l1_v1[31:04]} 
                                        :  xar32_l1_v1[127:0];

assign xar32_l3_v1[127:0] = rot_v1_i[3] ? {xar32_l2_v1[103:096], xar32_l2_v1[127:104], xar32_l2_v1[71:64], xar32_l2_v1[95:72],
                                           xar32_l2_v1[039:032], xar32_l2_v1[063:040], xar32_l2_v1[07:00], xar32_l2_v1[31:08]}    
                                        :  xar32_l2_v1[127:0];

assign    xar32_v1[127:0] = rot_v1_i[4] ? {xar32_l3_v1[111:096], xar32_l3_v1[127:112], xar32_l3_v1[79:64], xar32_l3_v1[95:80],
                                           xar32_l3_v1[047:032], xar32_l3_v1[063:048], xar32_l3_v1[15:00], xar32_l3_v1[31:16]}
                                        :  xar32_l3_v1[127:0];

assign xar16_l0_v1[127:0] = rot_v1_i[0] ? {xor_v1[112:112],xor_v1[127:113], xor_v1[096:96],xor_v1[111:097],
                                           xor_v1[080:080],xor_v1[095:081], xor_v1[064:64],xor_v1[079:065],
                                           xor_v1[048:048],xor_v1[063:049], xor_v1[032:32],xor_v1[047:033],
                                           xor_v1[016:016],xor_v1[031:017], xor_v1[000:00],xor_v1[015:001]} 
                                        :  xor_v1[127:0];

assign xar16_l1_v1[127:0] = rot_v1_i[1] ? {xar16_l0_v1[113:112],xar16_l0_v1[127:114], xar16_l0_v1[097:96],xar16_l0_v1[111:098],
                                           xar16_l0_v1[081:080],xar16_l0_v1[095:082], xar16_l0_v1[065:64],xar16_l0_v1[079:066],
                                           xar16_l0_v1[049:048],xar16_l0_v1[063:050], xar16_l0_v1[033:32],xar16_l0_v1[047:034],
                                           xar16_l0_v1[017:016],xar16_l0_v1[031:018], xar16_l0_v1[001:00],xar16_l0_v1[015:002]}
                                        :  xar16_l0_v1[127:0];

assign xar16_l2_v1[127:0] = rot_v1_i[2] ? {xar16_l1_v1[115:112],xar16_l1_v1[127:116], xar16_l1_v1[099:96],xar16_l1_v1[111:100],
                                           xar16_l1_v1[083:080],xar16_l1_v1[095:084], xar16_l1_v1[067:64],xar16_l1_v1[079:068],
                                           xar16_l1_v1[051:048],xar16_l1_v1[063:052], xar16_l1_v1[035:32],xar16_l1_v1[047:036],
                                           xar16_l1_v1[019:016],xar16_l1_v1[031:020], xar16_l1_v1[003:00],xar16_l1_v1[015:004]}    
                                        :  xar16_l1_v1[127:0];

assign    xar16_v1[127:0] = rot_v1_i[3] ? {xar16_l2_v1[119:112], xar16_l2_v1[127:120], xar16_l2_v1[103:96], xar16_l2_v1[111:104], 
                                           xar16_l2_v1[087:080], xar16_l2_v1[095:088], xar16_l2_v1[071:64], xar16_l2_v1[079:072],
                                           xar16_l2_v1[055:048], xar16_l2_v1[063:056], xar16_l2_v1[039:32], xar16_l2_v1[047:040],
                                           xar16_l2_v1[023:016], xar16_l2_v1[031:024], xar16_l2_v1[007:00], xar16_l2_v1[015:08]}    
                                        :  xar16_l2_v1[127:0];
  
assign  xar8_l0_v1[127:0] = rot_v1_i[0] ?  {xor_v1[120:120],xor_v1[127:121], xor_v1[112:112],xor_v1[119:113],
                                            xor_v1[104:104],xor_v1[111:105], xor_v1[096:096],xor_v1[103:097],
                                            xor_v1[088:088],xor_v1[095:089], xor_v1[080:080],xor_v1[087:081],
                                            xor_v1[072:072],xor_v1[079:073], xor_v1[064:064],xor_v1[071:065],
                                            xor_v1[056:056],xor_v1[063:057], xor_v1[048:048],xor_v1[055:049],
                                            xor_v1[040:040],xor_v1[047:041], xor_v1[032:032],xor_v1[039:033],
                                            xor_v1[024:024],xor_v1[031:025], xor_v1[016:016],xor_v1[023:017],
                                            xor_v1[008:008],xor_v1[015:009], xor_v1[000:000],xor_v1[007:001]} 
                                        :   xor_v1[127:0];

assign xar8_l1_v1[127:0] = rot_v1_i[1]  ?  {xar8_l0_v1[121:120],xar8_l0_v1[127:122], xar8_l0_v1[113:112],xar8_l0_v1[119:114],
                                            xar8_l0_v1[105:104],xar8_l0_v1[111:106], xar8_l0_v1[097:096],xar8_l0_v1[103:098],
                                            xar8_l0_v1[089:088],xar8_l0_v1[095:090], xar8_l0_v1[081:080],xar8_l0_v1[087:082],
                                            xar8_l0_v1[073:072],xar8_l0_v1[079:074], xar8_l0_v1[065:064],xar8_l0_v1[071:066],
                                            xar8_l0_v1[057:056],xar8_l0_v1[063:058], xar8_l0_v1[049:048],xar8_l0_v1[055:050],
                                            xar8_l0_v1[041:040],xar8_l0_v1[047:042], xar8_l0_v1[033:032],xar8_l0_v1[039:034],
                                            xar8_l0_v1[025:024],xar8_l0_v1[031:026], xar8_l0_v1[017:016],xar8_l0_v1[023:018],
                                            xar8_l0_v1[009:008],xar8_l0_v1[015:010], xar8_l0_v1[001:000],xar8_l0_v1[007:002]}   
                                        :   xar8_l0_v1[127:0];

assign   xar08_v1[127:0] = rot_v1_i[2]  ?  {xar8_l1_v1[123:120],xar8_l1_v1[127:124], xar8_l1_v1[115:112],xar8_l1_v1[119:116],
                                            xar8_l1_v1[107:104],xar8_l1_v1[111:108], xar8_l1_v1[099:096],xar8_l1_v1[103:100],
                                            xar8_l1_v1[091:088],xar8_l1_v1[095:092], xar8_l1_v1[083:080],xar8_l1_v1[087:084],
                                            xar8_l1_v1[075:072],xar8_l1_v1[079:076], xar8_l1_v1[067:064],xar8_l1_v1[071:068],
                                            xar8_l1_v1[059:056],xar8_l1_v1[063:060], xar8_l1_v1[051:048],xar8_l1_v1[055:052],
                                            xar8_l1_v1[043:040],xar8_l1_v1[047:044], xar8_l1_v1[035:032],xar8_l1_v1[039:036],
                                            xar8_l1_v1[027:024],xar8_l1_v1[031:028], xar8_l1_v1[019:016],xar8_l1_v1[023:020],
                                            xar8_l1_v1[011:008],xar8_l1_v1[015:012], xar8_l1_v1[003:000],xar8_l1_v1[007:004]}   
                                        :   xar8_l1_v1[127:0];


assign sha3_v1_o[127:0] = {128{ rax1_v1_i | bcax_v1_i | eor3_v1_i                         }} &  xor3_v1[127:0] |
                          {128{~esize_v1_i[1] & ~esize_v1_i[0] & xar_sve2_v1_i            }} & xar08_v1[127:0] |
                          {128{~esize_v1_i[1] &  esize_v1_i[0] & xar_sve2_v1_i            }} & xar16_v1[127:0] |
                          {128{ esize_v1_i[1] & ~esize_v1_i[0] & xar_sve2_v1_i            }} & xar32_v1[127:0] |
                          {128{ esize_v1_i[1] &  esize_v1_i[0] & xar_sve2_v1_i | xar_v1_i }} & xar64_v1[127:0] ;

endmodule


`define BHK_UNDEFINE
`include "bhk_header.sv"
`undef BHK_UNDEFINE
