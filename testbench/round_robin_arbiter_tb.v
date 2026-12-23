`timescale 1ns / 1ps

module round_robin_arbiter_tb;

    reg clk;
    reg rst_n;
    reg [3:0] req;
    wire [3:0] grant;

    // DUT: Device Under Test
    round_robin_arbiter dut (
        .clk   (clk),
        .rst_n (rst_n),
        .req   (req),
        .grant (grant)
    );

    // 10 ns clock period
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Apply a request pattern and check the expected grant.
    task check_grant;
        input [3:0] request_value;
        input [3:0] expected_grant;
        begin
            @(negedge clk);
            req = request_value;
            #1;
            if (grant !== expected_grant) begin
                $display("FAIL at %0t ns: req=%b, expected grant=%b, actual grant=%b",
                         $time, request_value, expected_grant, grant);
                $finish;
            end
            else begin
                $display("PASS at %0t ns: req=%b, grant=%b",
                         $time, request_value, grant);
            end
            @(posedge clk);
            #1;
        end
    endtask

    initial begin
        req = 4'b0000;
        rst_n = 1'b0;

        // Check asynchronous reset and initialize priority at requester 0.
        #2;
        if (grant !== 4'b0000) begin
            $display("FAIL: grant should be zero during reset.");
            $finish;
        end

        @(negedge clk);
        rst_n = 1'b1;

        // No request: no grant.
        check_grant(4'b0000, 4'b0000);

        // All requesters continuously request: priority must rotate 0,1,2,3.
        check_grant(4'b1111, 4'b0001);
        check_grant(4'b1111, 4'b0010);
        check_grant(4'b1111, 4'b0100);
        check_grant(4'b1111, 4'b1000);
        check_grant(4'b1111, 4'b0001);

        // Check that the arbiter skips inactive requesters.
        // Priority pointer is now 1; requester 2 should win over requester 3.
        check_grant(4'b1100, 4'b0100);

        // Priority pointer is now 3; requester 0 should win over requester 1.
        check_grant(4'b0011, 4'b0001);

        // A single active requester must be granted.
        check_grant(4'b1000, 4'b1000);

        // Check reset while the design is operating.
        @(negedge clk);
        rst_n = 1'b0;
        req = 4'b1111;
        #1;
        if (grant !== 4'b0001) begin
            $display("FAIL: after reset, requester 0 should have priority. grant=%b", grant);
            $finish;
        end

        @(negedge clk);
        rst_n = 1'b1;
        check_grant(4'b1111, 4'b0001);

        $display("\nAll testbench checks passed.");
        $finish;
    end

endmodule
