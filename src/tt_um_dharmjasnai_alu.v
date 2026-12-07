
`default_nettype none

module tt_um_dharmjasnai_alu (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,

    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

    // Step 1: Divide inputs into A and B
    wire [3:0] A = ui_in[3:0];
    wire [3:0] B = ui_in[7:4];

    // Step 2: Select lines
    wire [2:0] S = uio_in[2:0];
    wire _unused_uio = &{1'b0, uio_in[7:3]};

    // Step 3: Internal variables
    reg [3:0] F;
    reg Z, C, V;
    reg [4:0] temp;

    // Step 4: ALU operation selection
    always @(*) begin

        F = 4'b0000;
        Z = 1'b0;
        C = 1'b0;
        V = 1'b0;
        temp = 5'b00000;

        case (S)

            // 000: Addition
            3'b000: begin
                temp = {1'b0,A} + {1'b0,B};
                F = temp[3:0];
                C = temp[4];
                V = (~(A[3] ^ B[3])) & (A[3] ^ F[3]);
            end

            // 001: Subtraction
            3'b001: begin
                F = A - B;
                C = (A < B);
                V = (A[3] ^ B[3]) & (A[3] ^ F[3]);
            end

            // 010: Decrement
            3'b010: begin
                F = A - 4'b0001;
                C = (A == 4'b0000);
                V = (A == 4'b1000);
            end

            // 011: Increment
            3'b011: begin
                F = A + 4'b0001;
                C = (A == 4'b1111);
                V = (A == 4'b0111);
            end

            // 100: AND
            3'b100: F = A & B;

            // 101: OR
            3'b101: F = A | B;

            // 110: NOT
            3'b110: F = ~A;

            // 111: XOR
            3'b111: F = A ^ B;

        endcase

        // Step 5: Zero flag
        Z = (F == 4'b0000);

    end

    // Step 6: Assign outputs
    assign uo_out = {1'b0, V, C, Z, F};

    // Select pins are inputs, so output enable is zero
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    // Unused TinyTapeout signals
    wire _unused = &{ena, clk, rst_n, 1'b0};

endmodule

`default_nettype wire
