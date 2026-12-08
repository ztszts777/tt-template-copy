`timescale 1ns/1ps
`default_nettype none

module tb_alu;
    reg [7:0] inputs;
    wire [7:0] outputs;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

    tt_um_wokwi_482817911042729985 dut (
        .ui_in(inputs),
        .uo_out(outputs),
        .uio_in(8'h00),
        .uio_out(uio_out),
        .uio_oe(uio_oe),
        .ena(1'b1),
        .clk(1'b0),
        .rst_n(1'b1)
    );

    function automatic [6:0] segments(input [2:0] digit);
        case (digit)
            3'd0: segments = 7'h3f;
            3'd1: segments = 7'h06;
            3'd2: segments = 7'h5b;
            3'd3: segments = 7'h4f;
            3'd4: segments = 7'h66;
            3'd5: segments = 7'h6d;
            3'd6: segments = 7'h7d;
            3'd7: segments = 7'h07;
        endcase
    endfunction

    integer vector, a, b, mode, result;
    reg flag;
    reg [7:0] expected;

    initial begin
        for (vector = 0; vector < 256; vector = vector + 1) begin
            inputs = vector[7:0];
            a = vector & 7;
            b = (vector >> 3) & 7;
            mode = vector >> 6;
            flag = 0;
            case (mode)
                0: begin result = a + b; flag = result > 7; end
                1: begin result = a - b; flag = a < b; end
                2: result = a & b;
                3: result = a ^ b;
            endcase
            expected = {flag, segments(result[2:0])};
            #10;
            if (outputs !== expected || uio_out !== 8'h00 || uio_oe !== 8'h00)
                $fatal(1, "A=%0d B=%0d mode=%0d expected=%02h got=%02h uio_out=%02h uio_oe=%02h",
                    a, b, mode, expected, outputs, uio_out, uio_oe);
        end
        $display("PASS: all 256 ALU/display vectors");
        $finish;
    end
endmodule

`default_nettype wire
