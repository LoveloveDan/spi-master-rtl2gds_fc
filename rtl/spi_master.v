module spi_master (
    // SYSTEM
    input  wire       clk, rst_n,
    // CONTROLLER
    input  wire       start,
    input  wire [7:0] clk_div, tx_data,
    output reg  [7:0] rx_data,
    output reg        busy, done,
    // SPI
    input  wire       miso,
    output reg        sclk, mosi, cs_n
);

    // 3 trạng thái của FSM
    localparam [1:0] IDLE     = 2'd0;
    localparam [1:0] TRANSFER = 2'd1;
    localparam [1:0] FINISH   = 2'd2;

    // 5 thanh ghi nội bộ
    reg [1:0] state;
    reg [7:0] div_cnt;
    reg [2:0] bit_cnt;
    reg [7:0] tx_shift;
    reg [7:0] rx_shift;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= IDLE;
            div_cnt  <= 8'd0;
            bit_cnt  <= 3'd0;
            tx_shift <= 8'd0;
            rx_shift <= 8'd0;
            rx_data  <= 8'd0;
            busy     <= 1'b0;
            done     <= 1'b0;
            sclk     <= 1'b0;
            mosi     <= 1'b0;
            cs_n     <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    sclk <= 1'b0;
                    cs_n <= 1'b1;
                    busy <= 1'b0;
                    done <= 1'b0;

                    if (start) begin
                        cs_n     <= 1'b0;
                        busy     <= 1'b1;
                        div_cnt  <= 8'd0;
                        bit_cnt  <= 3'd0;
                        mosi     <= tx_data[7];              // Đặt bit MSB lên dây trước cạnh lên đầu tiên
                        tx_shift <= {tx_data[6:0], 1'b0};    // Đẩy 7 bit còn lại lên đợi sẵn
                        rx_shift <= 8'd0;
                        state    <= TRANSFER;
                    end
                end

                TRANSFER: begin
                    done <= 1'b0;
                    if (div_cnt >= clk_div) begin
                        div_cnt <= 8'd0;

                        if (sclk == 1'b0) begin
                            // Cạnh lên SCLK (0 -> 1): ĐỌC dữ liệu từ MISO
                            sclk     <= 1'b1;
                            rx_shift <= {rx_shift[6:0], miso};
                        end else begin
                            // Cạnh xuống SCLK (1 -> 0): ĐỔI bit tiếp theo ra MOSI
                            sclk <= 1'b0;
                            if (bit_cnt == 3'd7) begin
                                state <= FINISH;             // Đã xong đủ 8 bit (0..7)
                            end else begin
                                bit_cnt  <= bit_cnt + 3'd1;
                                mosi     <= tx_shift[7];
                                tx_shift <= {tx_shift[6:0], 1'b0};
                            end
                        end
                    end else begin
                        div_cnt <= div_cnt + 8'd1;
                    end
                end

                FINISH: begin
                    cs_n    <= 1'b1;
                    mosi    <= 1'b0;
                    rx_data <= rx_shift;
                    done    <= 1'b1;
                    busy    <= 1'b0;
                    state   <= IDLE;
                end

                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule



