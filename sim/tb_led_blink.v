// ============================================================
//  Fayl:    tb_led_blink.v  - Testbench
//  Maqsad:  led_blink modulini simulyatsiya orqali tekshirish
//  Eslatma: Testbench board ga yuklanmaydi - faqat simulatsiya
// ============================================================
`timescale 1ns / 1ps

module tb_led_blink ();

    reg  clk;
    reg  rst;
    wire [15:0] led;
    wire [4:0]  btn;

    assign btn = 5'b00000;  // Buttonlar bosilmagan

    // UUT - top modulni test qilamiz
    top uut (
        .clk (clk),
        .rst (rst),
        .btn (btn),
        .led (led)
    );

    // Clok: har 5 ns da inversiya = 10 ns period = 100 MHz
    initial clk = 0;
    always #5 clk = ~clk;

    // Test stsenariyasi
    initial begin
        rst = 1;         // Reset ON
        #100;            // 100 ns kut
        rst = 0;         // Reset OFF - normal ishlash boshlaydi
        #100_000_000;         // 10 000 ns = 10 mks kut
        $finish;
    end

endmodule
