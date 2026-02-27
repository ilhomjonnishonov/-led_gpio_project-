//  Modul:   gpio_control.v
//  Maqsad:  Button bilan LED boshqaruvi + Debounce
//           BTNC -> LD0  |  BTNU -> LD1  |  BTNL -> LD2
//           BTNR -> LD3  |  BTND -> LD4
// Engineer: Nishonov I.U.
//////////////////////////////////////////////////////////////////////////////////

// Engineer: Nishonov I.U.
// 
// Create Date: 02/25/2026 01:12:16 PM
// Design Name: 
// Module Name: gpio_control
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module gpio_control(
    input  wire       clk,      // 100 MHz clok
    input  wire       rst,      // Global reset (boshqa button)
    input  wire [4:0] btn,      // 5 ta button: [BTNC,BTNU,BTNL,BTNR,BTND]
    output wire [4:0] led       // 5 ta LED: [LD4, LD3, LD2, LD1, LD0]
    );
    
        // 式式 Debounce parametri 式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式
    // 20 ms debounce: 100MHz * 0.02s = 2_000_000 takt
    parameter DEBOUNCE_LIMIT = 2_000_000;

    reg [4:0] btn_sync_0, btn_sync_1;  // Metastabillik uchun 2-bosqich
    reg [4:0] btn_debounced;           // Tozalangan button holati
    reg [4:0] btn_prev;                // Oldingi holat
    reg [20:0] db_counter [4:0];       // Har button uchun sanagich

    integer i;

    // 式式 1-bosqich: Sinxronizatsiya (metastabillik kamaytirish) 式
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            btn_sync_0 <= 5'b0;
            btn_sync_1 <= 5'b0;
        end else begin
            btn_sync_0 <= btn;
            btn_sync_1 <= btn_sync_0;
        end
    end

    // 式式 2-bosqich: Debounce 式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式
    genvar g;
    generate
        for (g = 0; g < 5; g = g + 1) begin : debounce_gen
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    db_counter[g]   <= 21'd0;
                    btn_debounced[g] <= 1'b0;
                end
                else begin
                    if (btn_sync_1[g] != btn_debounced[g]) begin
                        if (db_counter[g] == DEBOUNCE_LIMIT - 1) begin
                            btn_debounced[g] <= btn_sync_1[g];
                            db_counter[g]   <= 21'd0;
                        end else begin
                            db_counter[g] <= db_counter[g] + 1;
                        end
                    end else begin
                        db_counter[g] <= 21'd0;
                    end
                end
            end
        end
    endgenerate

    // 式式 3-bosqich: LED chiqishi 式式式式式式式式式式式式式式式式式式式式式式式式式式式式式式
    // Button bosilganda LED yonadi, qo'yilganda o'chadi
    assign led = btn_debounced;

endmodule
