
`timescale 1ns/1ps

module digital_controller_tb;

    reg reset, enable, input_a, input_b;
    wire output_y;

    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    task run_test;
        input integer test_no;
        input reset_val, enable_val, a_val, b_val, expected;
        begin
            reset = reset_val;
            enable = enable_val;
            input_a = a_val;
            input_b = b_val;
            #10;

            if (output_y === expected)
                $display("T%0d PASS Expected=%b Observed=%b",
                         test_no, expected, output_y);
            else
                $display("T%0d FAIL Expected=%b Observed=%b",
                         test_no, expected, output_y);
        end
    endtask

    initial begin
        $dumpfile("controller.vcd");
        $dumpvars(0, digital_controller_tb);

        // Original 16 practice-data test cases
        run_test(1,0,0,0,0,0);
        run_test(2,0,0,0,1,0);
        run_test(3,0,0,1,0,0);
        run_test(4,0,0,1,1,0);
        run_test(5,0,1,0,0,0);
        run_test(6,0,1,0,1,0);
        run_test(7,0,1,1,0,0);
        run_test(8,0,1,1,1,1);
        run_test(9,1,0,0,0,0);
        run_test(10,1,0,0,1,0);
        run_test(11,1,0,1,0,0);
        run_test(12,1,0,1,1,0);
        run_test(13,1,1,0,0,0);
        run_test(14,1,1,0,1,0);
        run_test(15,1,1,1,0,0);
        run_test(16,1,1,1,1,0);

        // Additional synthetic missing/unknown input case
        reset=0; enable=1; input_a=1'bx; input_b=1;
        #10;
        if (output_y === 1'bx)
            $display("T17 PASS Unknown input produced X");
        else
            $display("T17 FAIL Expected=X Observed=%b", output_y);

        // Additional synthetic constraint-violation case
        reset=0; enable=1; input_a=1; input_b=1'bz;
        #10;
        if (output_y === 1'bx)
            $display("T18 PASS High-impedance input produced X");
        else
            $display("T18 FAIL Expected=X Observed=%b", output_y);

        $finish;
    end

endmodule
