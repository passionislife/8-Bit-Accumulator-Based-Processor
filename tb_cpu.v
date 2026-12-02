`timescale 1ns/1ps

module tb_cpu;
    reg clk;
    reg reset;
    wire [7:0] acc_out;
    wire is_halt;
    wire [3:0] pc_out;
    wire [7:0] ir_out;

    // Instantiate CPU
    cpu_main DUT (
        .clk(clk),
        .reset(reset),
        .acc_out(acc_out),
        .is_halt(is_halt),
        .pc_out(pc_out),
        .ir_out(ir_out)
    );

    // Generate 10 ns clock
    always #5 clk = ~clk;

    initial begin

        // Initialize
        clk = 0;
        reset = 1;

        // Generate waveform
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_cpu);

        $display("CPU simulation started");

        // Keep reset active for two clock edges
        repeat(1) @(posedge clk);                                       // Just to make sure the processor start from a known state
        #1 reset = 0;                                                   // Now make reset equal to 0 to start the operations also the testbench and processor may both execute at the same simulation time so we give 1ns delay

        // Wait until processor halts
        wait (is_halt == 1'b1);                                         // To tell the testbench to wait unitil the halt value equals to 1

        #1;

        // Display final results
        $display("--------------------------------");
        $display("CPU EXECUTION COMPLETED");
        $display("--------------------------------");

        $display("ACC = %0d", acc_out);
        $display("RAM[0] = %0d", DUT.RAM.memory[0]);
        $display("RAM[1] = %0d", DUT.RAM.memory[1]);
        $display("RAM[2] = %0d", DUT.RAM.memory[2]);

        $display("PC = %0d", pc_out);
        $display("IR = %b", ir_out);
        $display("HALT = %b", is_halt);

        // Check expected results
        if (
            acc_out == 8'd2 &&
            DUT.RAM.memory[0] == 8'd7 &&
            DUT.RAM.memory[1] == 8'd5 &&
            DUT.RAM.memory[2] == 8'd12 &&
            is_halt == 1'b1
        ) begin
            $display("TEST PASSED");
        end
        else begin
            $display("TEST FAILED");
        end

        $finish;
    end

    // Timeout protection
    initial begin
        #2000;
        $display("ERROR: Simulation timeout");
        $finish;
    end

endmodule