// ============================================================
//  Modul:   top.v  - Yuqori daraja modul
//  Maqsad:  led_blink va gpio_control modullarini birlashtirish
// ============================================================



module top (
    input  wire        clk,
    input  wire        rst,
    input  wire [4:0]  btn,
    output wire [15:0] led
);

    wire blink_led;
    wire [4:0] gpio_led;

    led_blink u_blink (
        .clk (clk),
        .rst (rst),
        .led (blink_led)
    );

    gpio_control u_gpio (
        .clk (clk),
        .rst (rst),
        .btn (btn),
        .led (gpio_led)
    );

    assign led[0]    = blink_led;
    assign led[4:1]  = gpio_led[4:1];
    assign led[15:5] = 11'b0;

endmodule
