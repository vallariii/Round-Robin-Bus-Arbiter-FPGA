
`timescale 1ns/1ps

module top();

reg clk;
reg rst;

reg req3;
reg req2;
reg req1;
reg req0;

wire gnt3;
wire gnt2;
wire gnt1;
wire gnt0;


// CLOCK GENERATOR
always #5 clk = ~clk;


// DUT CONNECTION
arbiter U (
    .clk(clk),
    .rst(rst),

    .req3(req3),
    .req2(req2),
    .req1(req1),
    .req0(req0),

    .gnt3(gnt3),
    .gnt2(gnt2),
    .gnt1(gnt1),
    .gnt0(gnt0)
);


// REQUEST TEST TASK
task test_request;
    input [3:0] request;
    input [3:0] expected;

    begin
        // RESET BEFORE EACH TEST
        @(negedge clk);
        rst = 1;
        {req3, req2, req1, req0} = 4'b0000;

        @(negedge clk);
        rst = 0;

        // APPLY REQUEST
        @(negedge clk);
        {req3, req2, req1, req0} = request;

        // CHECK GRANT
        @(posedge clk);
        #0.1;

        if ({gnt3, gnt2, gnt1, gnt0} !== expected)
        begin
            $display("FAIL: Req=%b Expected=%b Got=%b",
                     request, expected,
                     {gnt3, gnt2, gnt1, gnt0});
            $finish;
        end
        else
        begin
            $display("PASS: Req=%b Grant=%b",
                     request, {gnt3, gnt2, gnt1, gnt0});
        end
    end
endtask


// MAIN TEST SEQUENCE
initial
begin
    // INITIALIZATION
    $dumpfile("arbiter.vcd");
    $dumpvars(0, top);

    clk = 0;
    rst = 1;

    req0 = 0;
    req1 = 0;
    req2 = 0;
    req3 = 0;

    repeat(2) @(negedge clk);
    rst = 0;


    // TEST 1: INDIVIDUAL REQUESTS
    $display("\n--- INDIVIDUAL REQUEST TESTS ---");

    test_request(4'b0001, 4'b0001);
    test_request(4'b0010, 4'b0010);
    test_request(4'b0100, 4'b0100);
    test_request(4'b1000, 4'b1000);


    // TEST 2: MULTIPLE REQUESTS
    $display("\n--- MULTIPLE REQUEST TESTS ---");

    test_request(4'b0011, 4'b0010);
    test_request(4'b0101, 4'b0100);
    test_request(4'b1010, 4'b0010);
    test_request(4'b1001, 4'b1000);


    // TEST 3: GRANT HOLDING
    $display("\n--- GRANT HOLDING TEST ---");

    @(negedge clk);
    rst = 1;
    {req3, req2, req1, req0} = 4'b0000;

    @(negedge clk);
    rst = 0;

    @(negedge clk);
    {req3, req2, req1, req0} = 4'b1111;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0010)
    begin
        $display("FAIL: Initial grant should be requester 1");
        $finish;
    end

    repeat(2) @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0010)
    begin
        $display("FAIL: Grant was not held");
        $finish;
    end
    else
    begin
        $display("PASS: Grant 1 held while request remains active");
    end


    // RELEASE REQUESTER 1
    @(negedge clk);
    req1 = 0;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0100)
    begin
        $display("FAIL: Expected grant 2");
        $finish;
    end
    else
    begin
        $display("PASS: Grant rotated to requester 2");
    end


    // RELEASE REQUESTER 2
    @(negedge clk);
    req2 = 0;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b1000)
    begin
        $display("FAIL: Expected grant 3");
        $finish;
    end
    else
    begin
        $display("PASS: Grant rotated to requester 3");
    end


    // RELEASE REQUESTER 3
    @(negedge clk);
    req3 = 0;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0001)
    begin
        $display("FAIL: Expected grant 0");
        $finish;
    end
    else
    begin
        $display("PASS: Grant rotated to requester 0");
    end


    // RELEASE REQUESTER 0
    @(negedge clk);
    req0 = 0;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0000)
    begin
        $display("FAIL: Expected no grant");
        $finish;
    end
    else
    begin
        $display("PASS: All grants cleared");
    end


    // FINAL RESET TEST
    @(negedge clk);
    rst = 1;

    @(posedge clk);
    #0.1;

    if ({gnt3, gnt2, gnt1, gnt0} !== 4'b0000)
    begin
        $display("FAIL: Reset did not clear grants");
        $finish;
    end
    else
    begin
        $display("PASS: Reset clears all grants");
    end


    $display("\n================================");
    $display("ALL TESTS COMPLETED SUCCESSFULLY");
    $display("================================");

    $finish;

end

endmodule
