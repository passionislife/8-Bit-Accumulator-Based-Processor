`timescale 1ns/1ps

// It stores data that the processor can read and write.
module ram(
    input wire clk,
    input wire reset,
    input wire ram_write_enable,                                // If enable then write operation performs
    input wire [7:0] ram_write_value,                           // Holds the write value that is going store inside ram
    input wire [3:0] address,                                   // Holds the address for read and write operation in ram
    output wire [7:0] ram_read_value                            // Outputs the value that we wish to read from the memory
);
    reg [7:0] memory [0:15];                                    // Defning a 2-D Array for memory design for ram with 16*8 size
    integer i;

    always @(posedge clk) begin
        if(reset) begin
            for(i = 0; i < 16; i = i + 1) begin                 // If reset then sets every memory location of 2-D Arrray to 0
                memory[i] <= 8'b00000000;
            end
        end
        else if(ram_write_enable) begin
            memory[address] <= ram_write_value;                 // If write permission is enabled then write/stores the value to a particular address
        end
    end

    assign ram_read_value = memory[address];                    // It stores that value which we want to read from the particular address
endmodule