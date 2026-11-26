module sccb_Registers #
(
	parameter HACT 		= 12'd640 ,
	parameter VACT 		= 12'd480 ,
	parameter HTOL  	= 13'd1632,
	parameter VTOL  	= 13'd1232
)
(
    input 			clk, 
    input 			rst, 
    input 			advance, 
    output [23:0] 	command, 
    output 			finished
);

// Internal signals
reg [23:0] sreg;
reg finished_temp;
reg [9:0] address = 10'd0;

// Assign values to outputs
assign command = sreg; 
assign finished = finished_temp;

// When register and value is FFFF
// a flag is asserted indicating the configuration is finished
always @ (sreg) begin
    if(sreg == 24'hFFFFFF) begin
        finished_temp <= 1'b1;
    end
    else begin
        finished_temp <= 1'b0;
    end
end


// Get value out of the LUT
always @ (posedge clk) begin
    if(rst == 1'b1) begin           // reset the configuration
        address <= 10'd0;
    end
    else if(advance == 1'b1) begin     // Get the next value
        address <= address+1'b1;
    end
    
    case (address) 
		000     : sreg <= 24'h00FF_01; //选择 sensor相关寄存器组
		001     : sreg <= 24'h0012_80;
		002     : sreg <= 24'h00FF_00; //选择 DSP相关寄存器组
		003     : sreg <= 24'h002C_FF; // 0x2c 保留
		004     : sreg <= 24'h002E_DF; // VSYNC脉冲宽MSB 8位 默认每个VSYNC 的脉冲为 4 x T_line ,MSB 每增加 一个计数 VSYNC 活动周期增加 256  x T_line
		005     : sreg <= 24'h00FF_01; //选择 sensor相关寄存器组
		006     : sreg <= 24'h003C_32; // 0x3c 保留
		007     : sreg <= 24'h0011_01;/* Set PCLK divider */
		008     : sreg <= 24'h0009_02;/* Output drive x2 */
		009     : sreg <= 24'h0004_F0;
		010     : sreg <= 24'h0013_E5; // 曝光的相干设置 条状过滤器选择，手动/自动 增益控制 ， 曝光控制
		011     : sreg <= 24'h0014_48; // 设置 AGC 增益上限
		012     : sreg <= 24'h002C_0C;//Invert VSYNC
		013     : sreg <= 24'h0033_78;
		014     : sreg <= 24'h003A_33;
		015     : sreg <= 24'h003B_FB;
		016     : sreg <= 24'h003E_00;
		017     : sreg <= 24'h0043_11;
		018     : sreg <= 24'h0016_10;
		019     : sreg <= 24'h0039_92;
		020     : sreg <= 24'h0035_DA;
		021     : sreg <= 24'h0022_1A;
		022     : sreg <= 24'h0037_C3;
		023     : sreg <= 24'h0023_00;
		024     : sreg <= 24'h0034_C0;
		025     : sreg <= 24'h0036_1A; 
		026     : sreg <= 24'h0006_88;
		027     : sreg <= 24'h0007_C0;
		028     : sreg <= 24'h000D_87;
		029     : sreg <= 24'h000E_41;
		030     : sreg <= 24'h004C_00;
		031     : sreg <= 24'h0048_00;
		032     : sreg <= 24'h005B_00;
		033     : sreg <= 24'h0042_03;
		034     : sreg <= 24'h004A_81; 
		035     : sreg <= 24'h0021_99; 
		036     : sreg <= 24'h0024_40; 
		037     : sreg <= 24'h0025_38;
		038     : sreg <= 24'h0026_82;
		039     : sreg <= 24'h005C_00;
		040     : sreg <= 24'h0063_00;
		041     : sreg <= 24'h0046_00;
		042     : sreg <= 24'h000C_3C;
		043     : sreg <= 24'h0061_70;
		044     : sreg <= 24'h0062_80;
		045     : sreg <= 24'h007C_05;
		046     : sreg <= 24'h0020_80;
		047     : sreg <= 24'h0028_30;
		048     : sreg <= 24'h006C_00;
		049     : sreg <= 24'h006D_80;
		050     : sreg <= 24'h006E_00; // 保留
		051     : sreg <= 24'h0070_02; // 保留
		052     : sreg <= 24'h0071_94; // 保留
		053     : sreg <= 24'h0073_C1; // 保留
		054     : sreg <= 24'h0012_40; // 保留
		055     : sreg <= 24'h0017_11; // 保留
		056     : sreg <= 24'h0018_43; // 保留
		057     : sreg <= 24'h0019_00; // 保留
		058     : sreg <= 24'h001A_4B; // 保留
		059     : sreg <= 24'h0032_09; // 保留
		060     : sreg <= 24'h0037_C0; // 保留
		061     : sreg <= 24'h004F_CA;
		062     : sreg <= 24'h0050_A8;
		063     : sreg <= 24'h005a_23; 
		064     : sreg <= 24'h006D_00;
		065     : sreg <= 24'h003D_38;
		066     : sreg <= 24'h00FF_00; //选择 DSP相关寄存器组
		067     : sreg <= 24'h00E5_7F;
		068     : sreg <= 24'h00F9_C0;
		069     : sreg <= 24'h0041_24;
		070     : sreg <= 24'h00E0_14;
		071     : sreg <= 24'h0076_FF;
		072     : sreg <= 24'h0033_A0;
		073     : sreg <= 24'h0042_20;
		074     : sreg <= 24'h0043_18;
		075     : sreg <= 24'h004C_00;
		076     : sreg <= 24'h0087_D0; //from D5 to D0
		077     : sreg <= 24'h0088_3F;
		078     : sreg <= 24'h00D7_03;
		079     : sreg <= 24'h00D9_10;
		080     : sreg <= 24'h00D3_82;////
		081     : sreg <= 24'h00C8_08;
		082     : sreg <= 24'h00C9_80;
		083     : sreg <= 24'h007C_00;
		084     : sreg <= 24'h007D_00;
		085     : sreg <= 24'h007C_03;
		086     : sreg <= 24'h007D_48;
		087     : sreg <= 24'h007D_48;
		088     : sreg <= 24'h007C_08;
		089     : sreg <= 24'h007D_20;////
		090     : sreg <= 24'h007D_10;
		091     : sreg <= 24'h007D_0E;
		092     : sreg <= 24'h0090_00;
		093     : sreg <= 24'h0091_0E;
		094     : sreg <= 24'h0091_1A;
		095     : sreg <= 24'h0091_31;
		096     : sreg <= 24'h0091_5A;
		097     : sreg <= 24'h0091_69;
		098     : sreg <= 24'h0091_75;
		099     : sreg <= 24'h0091_7E;
		100     : sreg <= 24'h0091_88;
		101     : sreg <= 24'h0091_8F;
		102     : sreg <= 24'h0091_96;
		103     : sreg <= 24'h0091_A3;
		104     : sreg <= 24'h0091_AF;
		105     : sreg <= 24'h0091_C4;
		106     : sreg <= 24'h0091_D7;
		107     : sreg <= 24'h0091_E8;////
		108     : sreg <= 24'h0091_20;
		109     : sreg <= 24'h0092_00;
		110     : sreg <= 24'h0093_06;
		111     : sreg <= 24'h0093_E3;
		112     : sreg <= 24'h0093_05;
		113     : sreg <= 24'h0093_05;
		114     : sreg <= 24'h0093_00;
		115     : sreg <= 24'h0093_04;
		116     : sreg <= 24'h0093_00;
		117     : sreg <= 24'h0093_00;
		118     : sreg <= 24'h0093_00;
		119     : sreg <= 24'h0093_00;
		120     : sreg <= 24'h0093_00;////
		121     : sreg <= 24'h0093_00;
		122     : sreg <= 24'h0093_00;
		123     : sreg <= 24'h0096_00;
		124     : sreg <= 24'h0097_08;
		125     : sreg <= 24'h0097_19;
		126     : sreg <= 24'h0097_02;
		127     : sreg <= 24'h0097_0C;
		128     : sreg <= 24'h0097_24;
		129     : sreg <= 24'h0097_30;
		130     : sreg <= 24'h0097_28;
		131     : sreg <= 24'h0097_26;
		132     : sreg <= 24'h0097_02;
		133     : sreg <= 24'h0097_98;
		134     : sreg <= 24'h0097_80;////
		135     : sreg <= 24'h0097_00;
		136     : sreg <= 24'h0097_00;
		137     : sreg <= 24'h00C3_FD; //from ED to FD
		138     : sreg <= 24'h00A4_00;
		139     : sreg <= 24'h00A8_00;
		140     : sreg <= 24'h00C5_11;////
		141     : sreg <= 24'h00C6_51;
		142     : sreg <= 24'h00BF_80;
		143     : sreg <= 24'h00C7_10;
		144     : sreg <= 24'h00B6_66;
		145     : sreg <= 24'h00B8_A5;
		146     : sreg <= 24'h00B7_64;
		147     : sreg <= 24'h00B9_7C;
		148     : sreg <= 24'h00B3_AF;
		149     : sreg <= 24'h00B4_97;
		150     : sreg <= 24'h00B5_FF;////
		151     : sreg <= 24'h00B0_C5;//@
		152     : sreg <= 24'h00B1_94;
		153     : sreg <= 24'h00B2_0F;
		154     : sreg <= 24'h00C4_5C;
		155     : sreg <= 24'h00C0_64; // 图像 水平 大小 [10:3] HSIZE  //11_0010_0000 = 800
		156     : sreg <= 24'h00C1_4B; // 图像 垂直 大小 [10:3] VSIZE  //10_0101_1000 = 600 
		157     : sreg <= 24'h008C_00; // {HSIZE[11], HSIZE[2:0], VSIZE[2:0]}
		158     : sreg <= 24'h0086_3D; //
		159     : sreg <= 24'h0050_00; //H_DIVIDER/V_DIVIDER
		160     : sreg <= 24'h0051_C8; // HSIZE[7:0] (真实值/4) //200
		161     : sreg <= 24'h0052_96; // VSIZE[7:0] (真实值/4) //150
		162     : sreg <= 24'h0053_00; // OFFSET_X[7:0]
		163     : sreg <= 24'h0054_00; // OFFSET_Y[7:0]
		164     : sreg <= 24'h0055_00; // V_SIZE[8]/OFFSET_Y[10:8]/H_SIZE[8]/OFFSET_X[10:8]
		165     : sreg <= {16'h005A,HACT[9:2]}; //(w>>2)&0xFF	//28:w=160 //A0:w=640 //C8:w=800
		166     : sreg <= {16'h005B,VACT[9:2]}; //(h>>2)&0xFF	//1E:h=120 //78:h=480 //96:h=600
		167     : sreg <= 24'h005C_00; //((h>>8)&0x04)|((w>>10)&0x03)
		168     : sreg <= 24'h00D3_82; //DVP prescalar
		169     : sreg <= 24'h00C3_FD; //from ED to FD
		170     : sreg <= 24'h007F_00;
		171     : sreg <= 24'h00DA_08;//08:RGB565  04:RAW10
		172     : sreg <= 24'h00E5_1F;
		173     : sreg <= 24'h00E1_77; // to 77 from 67
		174     : sreg <= 24'h00E0_00;
		175     : sreg <= 24'h00DD_7F; 
		176     : sreg <= 24'h0005_00;         
		default : sreg <= 24'hFFFF_FF;    // End configuration
    endcase              
end 
  
endmodule               
                        
                        
/*
module sccb_Registers #
(
	parameter HACT 		= 12'd640 ,
	parameter VACT 		= 12'd480 ,
	parameter HTOL  	= 13'd1632,
	parameter VTOL  	= 13'd1232
)
(
    input 			clk, 
    input 			rst, 
    input 			advance, 
    output [23:0] 	command, 
    output 			finished
);

// Internal signals
reg [23:0] sreg;
reg finished_temp;
reg [9:0] address = 10'd0;

// Assign values to outputs
assign command = sreg; 
assign finished = finished_temp;

// When register and value is FFFF
// a flag is asserted indicating the configuration is finished
always @ (sreg) begin
    if(sreg == 24'hFFFFFF) begin
        finished_temp <= 1'b1;
    end
    else begin
        finished_temp <= 1'b0;
    end
end


// Get value out of the LUT
always @ (posedge clk) begin
    if(rst == 1'b1) begin           // reset the configuration
        address <= 10'd0;
    end
    else if(advance == 1'b1) begin     // Get the next value
        address <= address+1'b1;
    end
    
    case (address) 
		000     : sreg <= 24'h00FF_01; //选择 sensor相关寄存器组
		001     : sreg <= 24'h0012_80;
		002     : sreg <= 24'h00FF_00; //选择 DSP相关寄存器组
		003     : sreg <= 24'h002C_FF; // 0x2c 保留
		004     : sreg <= 24'h002E_DF; // VSYNC脉冲宽MSB 8位 默认每个VSYNC 的脉冲为 4 x T_line ,MSB 每增加 一个计数 VSYNC 活动周期增加 256  x T_line
		005     : sreg <= 24'h00FF_01; //选择 sensor相关寄存器组
		006     : sreg <= 24'h003C_32; // 0x3c 保留
		007     : sreg <= 24'h0011_01;// Set PCLK divider 
		008     : sreg <= 24'h0009_02;// Output drive x2 
		009     : sreg <= 24'h0004_20;
		010     : sreg <= 24'h0013_E5; // 曝光的相干设置 条状过滤器选择，手动/自动 增益控制 ， 曝光控制
		011     : sreg <= 24'h0014_48; // 设置 AGC 增益上限
		012     : sreg <= 24'h002C_0C;//Invert VSYNC
		013     : sreg <= 24'h0033_78;
		014     : sreg <= 24'h003A_33;
		015     : sreg <= 24'h003B_FB;
		016     : sreg <= 24'h003E_00;
		017     : sreg <= 24'h0043_11;
		018     : sreg <= 24'h0016_10;
		019     : sreg <= 24'h0039_92;
		020     : sreg <= 24'h0035_DA;
		021     : sreg <= 24'h0022_1A;
		022     : sreg <= 24'h0037_C3;
		023     : sreg <= 24'h0023_00;
		024     : sreg <= 24'h0034_C0;
		025     : sreg <= 24'h0036_1A; 
		026     : sreg <= 24'h0006_88;
		027     : sreg <= 24'h0007_C0;
		028     : sreg <= 24'h000D_87;
		029     : sreg <= 24'h000E_41;
		030     : sreg <= 24'h004C_00;
		031     : sreg <= 24'h0048_00;
		032     : sreg <= 24'h005B_00;
		033     : sreg <= 24'h0042_03;
		034     : sreg <= 24'h004A_81; 
		035     : sreg <= 24'h0021_99; 
		036     : sreg <= 24'h0024_40; 
		037     : sreg <= 24'h0025_38;
		038     : sreg <= 24'h0026_82;
		039     : sreg <= 24'h005C_00;
		040     : sreg <= 24'h0063_00;
		041     : sreg <= 24'h0046_00;
		042     : sreg <= 24'h000C_3C;
		043     : sreg <= 24'h0061_70;
		044     : sreg <= 24'h0062_80;
		045     : sreg <= 24'h007C_05;
		046     : sreg <= 24'h0020_80;
		047     : sreg <= 24'h0028_30;
		048     : sreg <= 24'h006C_00;
		049     : sreg <= 24'h006D_80;
		050     : sreg <= 24'h006E_00; // 保留
		051     : sreg <= 24'h0070_02; // 保留
		052     : sreg <= 24'h0071_94; // 保留
		053     : sreg <= 24'h0073_C1; // 保留
		054     : sreg <= 24'h0012_40; // 保留
		055     : sreg <= 24'h0017_11; // 保留
		056     : sreg <= 24'h0018_43; // 保留
		057     : sreg <= 24'h0019_00; // 保留
		058     : sreg <= 24'h001A_4B; // 保留
		059     : sreg <= 24'h0032_09; // 保留
		060     : sreg <= 24'h0037_C0; // 保留
		061     : sreg <= 24'h004F_CA;
		062     : sreg <= 24'h0050_A8;
		063     : sreg <= 24'h005a_23; 
		064     : sreg <= 24'h006D_00;
		065     : sreg <= 24'h003D_38;
		066     : sreg <= 24'h00FF_00; //选择 DSP相关寄存器组
		067     : sreg <= 24'h00E5_7F;
		068     : sreg <= 24'h00F9_C0;
		069     : sreg <= 24'h0041_24;
		070     : sreg <= 24'h00E0_14;
		071     : sreg <= 24'h0076_FF;
		072     : sreg <= 24'h0033_A0;
		073     : sreg <= 24'h0042_20;
		074     : sreg <= 24'h0043_18;
		075     : sreg <= 24'h004C_00;
		076     : sreg <= 24'h0087_D0; //from D5 to D0
		077     : sreg <= 24'h0088_3F;
		078     : sreg <= 24'h00D7_03;
		079     : sreg <= 24'h00D9_10;
		080     : sreg <= 24'h00D3_82;////
		081     : sreg <= 24'h00C8_08;
		082     : sreg <= 24'h00C9_80;
		083     : sreg <= 24'h007C_00;
		084     : sreg <= 24'h007D_00;
		085     : sreg <= 24'h007C_03;
		086     : sreg <= 24'h007D_48;
		087     : sreg <= 24'h007D_48;
		088     : sreg <= 24'h007C_08;
		089     : sreg <= 24'h007D_20;////
		090     : sreg <= 24'h007D_10;
		091     : sreg <= 24'h007D_0E;
		092     : sreg <= 24'h0090_00;
		093     : sreg <= 24'h0091_0E;
		094     : sreg <= 24'h0091_1A;
		095     : sreg <= 24'h0091_31;
		096     : sreg <= 24'h0091_5A;
		097     : sreg <= 24'h0091_69;
		098     : sreg <= 24'h0091_75;
		099     : sreg <= 24'h0091_7E;
		100     : sreg <= 24'h0091_88;
		101     : sreg <= 24'h0091_8F;
		102     : sreg <= 24'h0091_96;
		103     : sreg <= 24'h0091_A3;
		104     : sreg <= 24'h0091_AF;
		105     : sreg <= 24'h0091_C4;
		106     : sreg <= 24'h0091_D7;
		107     : sreg <= 24'h0091_E8;////
		108     : sreg <= 24'h0091_20;
		109     : sreg <= 24'h0092_00;
		110     : sreg <= 24'h0093_06;
		111     : sreg <= 24'h0093_E3;
		112     : sreg <= 24'h0093_05;
		113     : sreg <= 24'h0093_05;
		114     : sreg <= 24'h0093_00;
		115     : sreg <= 24'h0093_04;
		116     : sreg <= 24'h0093_00;
		117     : sreg <= 24'h0093_00;
		118     : sreg <= 24'h0093_00;
		119     : sreg <= 24'h0093_00;
		120     : sreg <= 24'h0093_00;////
		121     : sreg <= 24'h0093_00;
		122     : sreg <= 24'h0093_00;
		123     : sreg <= 24'h0096_00;
		124     : sreg <= 24'h0097_08;
		125     : sreg <= 24'h0097_19;
		126     : sreg <= 24'h0097_02;
		127     : sreg <= 24'h0097_0C;
		128     : sreg <= 24'h0097_24;
		129     : sreg <= 24'h0097_30;
		130     : sreg <= 24'h0097_28;
		131     : sreg <= 24'h0097_26;
		132     : sreg <= 24'h0097_02;
		133     : sreg <= 24'h0097_98;
		134     : sreg <= 24'h0097_80;////
		135     : sreg <= 24'h0097_00;
		136     : sreg <= 24'h0097_00;
		137     : sreg <= 24'h00C3_FD; //from ED to FD
		138     : sreg <= 24'h00A4_00;
		139     : sreg <= 24'h00A8_00;
		140     : sreg <= 24'h00C5_11;////
		141     : sreg <= 24'h00C6_51;
		142     : sreg <= 24'h00BF_80;
		143     : sreg <= 24'h00C7_10;
		144     : sreg <= 24'h00B6_66;
		145     : sreg <= 24'h00B8_A5;
		146     : sreg <= 24'h00B7_64;
		147     : sreg <= 24'h00B9_7C;
		148     : sreg <= 24'h00B3_AF;
		149     : sreg <= 24'h00B4_97;
		150     : sreg <= 24'h00B5_FF;////
		151     : sreg <= 24'h00B0_C5;//@
		152     : sreg <= 24'h00B1_94;
		153     : sreg <= 24'h00B2_0F;
		154     : sreg <= 24'h00C4_5C;
		155     : sreg <= 24'h00C0_64; // 图像 水平 大小 [10:3] HSIZE  //11_0010_0000 = 800
		156     : sreg <= 24'h00C1_4B; // 图像 垂直 大小 [10:3] VSIZE  //10_0101_1000 = 600 
		157     : sreg <= 24'h008C_00; // {HSIZE[11], HSIZE[2:0], VSIZE[2:0]}
		158     : sreg <= 24'h0086_3D; //
		159     : sreg <= 24'h0050_00; //H_DIVIDER/V_DIVIDER
		160     : sreg <= 24'h0051_C8; // HSIZE[7:0] (真实值/4) //200
		161     : sreg <= 24'h0052_96; // VSIZE[7:0] (真实值/4) //150
		162     : sreg <= 24'h0053_00; // OFFSET_X[7:0]
		163     : sreg <= 24'h0054_00; // OFFSET_Y[7:0]
		164     : sreg <= 24'h0055_00; // V_SIZE[8]/OFFSET_Y[10:8]/H_SIZE[8]/OFFSET_X[10:8]
		165     : sreg <= {16'h005A,HACT[9:2]}; //(w>>2)&0xFF	//28:w=160 //A0:w=640 //C8:w=800
		166     : sreg <= {16'h005B,VACT[9:2]}; //(h>>2)&0xFF	//1E:h=120 //78:h=480 //96:h=600
		167     : sreg <= 24'h005C_00; //((h>>8)&0x04)|((w>>10)&0x03)
		168     : sreg <= 24'h00D3_82; //DVP prescalar
		169     : sreg <= 24'h00C3_FD; //from ED to FD
		170     : sreg <= 24'h007F_00;
		171     : sreg <= 24'h00DA_08;//08:RGB565  04:RAW10
		172     : sreg <= 24'h00E5_1F;
		173     : sreg <= 24'h00E1_77; // to 77 from 67
		174     : sreg <= 24'h00E0_00;
		175     : sreg <= 24'h00DD_7F; 
		176     : sreg <= 24'h0005_00;         
		default : sreg <= 24'hFFFF_FF;    // End configuration
    endcase              
end 
  
endmodule               
                        
        */ 