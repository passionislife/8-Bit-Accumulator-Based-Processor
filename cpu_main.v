`timescale 1ns/1ps

// Instantiation of every module also provides interconnection
module cpu_main(
    input wire clk,
    input wire reset,

    // Used to ouput the results
    output wire [7:0] acc_out,
    output wire is_halt,
    output wire [3:0] pc_out,
    output wire [7:0] ir_out
);

    // Defining opcode and operand/address variables
    wire [3:0] opcode;
    wire [3:0] address;

    // Defining Control signals
    wire pc_increment;
    wire pc_load;
    wire ir_enable;
    wire ram_write_enable;
    wire accumulator_enable;

    // Internal connections as wires
    wire [3:0] pc_current_value;
    wire [7:0] instruction;
    wire [7:0] current_instruction;
    wire [7:0] ram_read_value;
    wire [7:0] accumulator_new_value;
    wire [7:0] accumulator_current_value;
    wire [7:0] alu_result;
    wire alu_carry;
    wire alu_zero;

    // Decode opcode and operand/address
    assign opcode = current_instruction[7:4];
    assign address = current_instruction[3:0];

    // Program Counter
    program_counter PC(
        .clk(clk),
        .reset(reset),
        .pc_increment(pc_increment),
        .pc_load(pc_load),
        .pc_load_value(address),
        .pc_current_value(pc_current_value)
    );

    // ROM
    rom_instructions ROM(
        .address(pc_current_value),
        .instruction(instruction)
    );

    // Instruction Register
    instruction_register IR(
        .clk(clk),
        .reset(reset),
        .ir_enable(ir_enable),
        .new_instruction(instruction),
        .current_instruction(current_instruction)
    );

    // RAM
    ram RAM(
        .clk(clk),
        .reset(reset),
        .ram_write_enable(ram_write_enable),
        .ram_write_value(accumulator_current_value),
        .address(address),
        .ram_read_value(ram_read_value)
    );

    // ALU
    alu ALU(
        .a(accumulator_current_value),
        .b(ram_read_value),
        .opcode(opcode),
        .result(alu_result),
        .carry(alu_carry),
        .zero(alu_zero)
    );

    assign accumulator_new_value =                                              // Assigning new accumulator values as per opcodes
        (opcode == 4'h1) ? ram_read_value :
        (opcode == 4'h2) ? alu_result :
        (opcode == 4'h3) ? alu_result :
        (opcode == 4'h8) ? alu_result :
        (opcode == 4'h9) ? alu_result :
        (opcode == 4'hA) ? alu_result :
        (opcode == 4'h5) ? {4'b0000, address} :
        8'b00000000;

    // Accumulator Register
    accumulator_register ACC(
        .clk(clk),
        .reset(reset),
        .accumulator_enable(accumulator_enable),
        .accumulator_new_value(accumulator_new_value),
        .accumulator_current_value(accumulator_current_value)
    );

    // Control Unit
    control_unit CU(
        .clk(clk),
        .reset(reset),
        .opcode(opcode),
        .is_accumulator_zero(accumulator_current_value == 8'b00000000),         // Check for the accumulator current value is equal to 0
        .ir_enable(ir_enable),
        .pc_increment(pc_increment),
        .pc_load(pc_load),
        .accumulator_enable(accumulator_enable),
        .ram_write_enable(ram_write_enable),
        .is_halt(is_halt)
    );

    // Saving values to output the results
    assign acc_out  = accumulator_current_value;
    assign pc_out   = pc_current_value;
    assign ir_out   = current_instruction;
endmodule