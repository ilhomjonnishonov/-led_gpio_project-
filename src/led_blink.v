//////////////////////////////////////////////////////////////////////////////////
//  Modul:   led_blink.v
//  Maqsad:  100 MHz clokdan 1 Hz signal hosil qilib, LED ni
//           yondirib-o'chirish (Blink)
//  Board:   Basys3 (Artix-7)  |  Vivado 2022.2
// Engineer: Nishonov I.U.
//////////////////////////////////////////////////////////////////////////////////


module led_blink(
    input  wire clk,        // 100 MHz tashqi clok (W5 pini)
    input  wire rst,        // Reset tugmasi (BTNC - U18 pini)
    output reg  led         // LED chiqishi (LD0 - U16 pini)
    );
    
        // 100 MHz = 100_000_000 Hz
    // 1 Hz signal uchun 50_000_000 ga sanab, holatni almashtiramiz
    // (0 dan 49_999_999 gacha = 50_000_000 ta takt)
    parameter CLK_FREQ    = 10;  // 100 MHz
    parameter BLINK_FREQ  = 1;            // 1 Hz - sekundiga bir marta
    parameter COUNT_MAX   = (CLK_FREQ / (2 * BLINK_FREQ)) - 1;

    reg [25:0] counter;   // 26-bit: 2^26 = 67_108_864 > 50_000_000

    // 式式 Asosiy sanagich 式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 26'd0;
            led     <= 1'b0;
        end
        else begin
            if (counter == COUNT_MAX) begin
                counter <= 26'd0;       // Sanagichni nolga qaytaramiz
                led     <= ~led;        // LED holatini teskarisiga alamashtir
            end
            else begin
                counter <= counter + 1; // Har taktda 1 ga oshir
            end
        end
    end

endmodule
