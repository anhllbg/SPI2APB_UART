// Active-low receive readiness, including the reset recovery interval.
// RTS_N = 0 báo cho thiết bị bên kia rằng RX bật và đệm còn trống.
module rts_ctrl (
    input wire pclk, presetn, reset_hold, rx_dis, rx_done,
    output wire rts_n
);
    // SI-09: keep RTS high through the first post-reset clock sample.
    reg reset_pending;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) reset_pending <= 1'b1;
        else reset_pending <= 1'b0;
    end

    // Giữ RTS_N cao trong reset, tới cạnh pclk đầu sau khi nhả reset cứng,
    // và trong chu kỳ reset_hold sau reset mềm. RX tắt hoặc đệm đầy cũng giữ cao.
    assign rts_n = !presetn || reset_pending || reset_hold || rx_dis || rx_done;
endmodule
