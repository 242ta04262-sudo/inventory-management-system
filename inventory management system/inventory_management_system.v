`timescale 1ns/1ps

module inventory_management (
    input  wire       clk,
    input  wire       reset,

    // 00 = No operation
    // 01 = Add stock
    // 10 = Remove stock
    // 11 = Check stock
    input  wire [1:0] operation,

    // Select one of 4 products
    input  wire [1:0] product_id,

    // Quantity to add/remove
    input  wire [3:0] quantity,

    // Outputs
    output reg        success,
    output reg [3:0]  stock
);

    // Four products
    reg [3:0] inventory [0:3];

    integer i;

    always @(posedge clk or posedge reset) begin
        if (reset) begin

            // Initialize all products with zero stock
            for (i = 0; i < 4; i = i + 1)
                inventory[i] <= 4'd0;

            success <= 1'b0;
            stock   <= 4'd0;

        end else begin

            success <= 1'b0;

            case (operation)

                // --------------------------------
                // ADD STOCK
                // --------------------------------
                2'b01: begin

                    if ((inventory[product_id] + quantity) <= 4'd15) begin

                        inventory[product_id] <=
                            inventory[product_id] + quantity;

                        success <= 1'b1;

                    end else begin

                        success <= 1'b0;

                    end
                end

                // --------------------------------
                // REMOVE STOCK
                // --------------------------------
                2'b10: begin

                    if (inventory[product_id] >= quantity) begin

                        inventory[product_id] <=
                            inventory[product_id] - quantity;

                        success <= 1'b1;

                    end else begin

                        success <= 1'b0;

                    end
                end

                // --------------------------------
                // CHECK STOCK
                // --------------------------------
                2'b11: begin

                    stock <= inventory[product_id];
                    success <= 1'b1;

                end

                // --------------------------------
                // NO OPERATION
                // --------------------------------
                default: begin

                    success <= 1'b0;

                end

            endcase
        end
    end

endmodule
