`timescale 1ns/1ps

module inventory_management_tb;

    reg clk;
    reg reset;

    reg [1:0] operation;
    reg [1:0] product_id;
    reg [3:0] quantity;

    wire success;
    wire [3:0] stock;

    // Instantiate Inventory Management System
    inventory_management uut (

        .clk(clk),
        .reset(reset),
        .operation(operation),
        .product_id(product_id),
        .quantity(quantity),
        .success(success),
        .stock(stock)

    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("simulation/inventory_management.vcd");
        $dumpvars(0, inventory_management_tb);

        // Initial values
        clk = 0;
        reset = 1;
        operation = 2'b00;
        product_id = 2'b00;
        quantity = 4'd0;

        #10;

        // Release reset
        reset = 0;

        // -----------------------------------------
        // TEST 1: Add 5 units to Product 0
        // -----------------------------------------

        product_id = 2'b00;
        quantity = 4'd5;
        operation = 2'b01;

        #10;

        $display("Test 1 - Add 5 units to Product 0");
        $display("Success = %b", success);

        // -----------------------------------------
        // TEST 2: Check Product 0
        // -----------------------------------------

        operation = 2'b11;

        #10;

        $display("Test 2 - Check Product 0");
        $display("Stock = %d", stock);

        // -----------------------------------------
        // TEST 3: Add 3 more units
        // -----------------------------------------

        quantity = 4'd3;
        operation = 2'b01;

        #10;

        $display("Test 3 - Add 3 units to Product 0");
        $display("Success = %b", success);

        // -----------------------------------------
        // TEST 4: Check Product 0
        // -----------------------------------------

        operation = 2'b11;

        #10;

        $display("Test 4 - Check Product 0");
        $display("Stock = %d", stock);

        // -----------------------------------------
        // TEST 5: Remove 4 units
        // -----------------------------------------

        quantity = 4'd4;
        operation = 2'b10;

        #10;

        $display("Test 5 - Remove 4 units from Product 0");
        $display("Success = %b", success);

        // -----------------------------------------
        // TEST 6: Check Product 0
        // -----------------------------------------

        operation = 2'b11;

        #10;

        $display("Test 6 - Check Product 0");
        $display("Stock = %d", stock);

        // -----------------------------------------
        // TEST 7: Try removing more than stock
        // -----------------------------------------

        quantity = 4'd10;
        operation = 2'b10;

        #10;

        $display("Test 7 - Remove 10 units from Product 0");
        $display("Success = %b", success);

        // -----------------------------------------
        // TEST 8: Add stock to Product 2
        // -----------------------------------------

        product_id = 2'b10;
        quantity = 4'd7;
        operation = 2'b01;

        #10;

        $display("Test 8 - Add 7 units to Product 2");
        $display("Success = %b", success);

        // -----------------------------------------
        // TEST 9: Check Product 2
        // -----------------------------------------

        operation = 2'b11;

        #10;

        $display("Test 9 - Check Product 2");
        $display("Stock = %d", stock);

        #10;

        $finish;

    end

endmodule
