`timescale 1ns / 1ps

module fifo_tb;

  // Testbench signals
  reg clk;
  reg rstn;
  reg wr_en;
  reg rd_en;
  reg [15:0] din;
  wire [15:0] dout;
  wire empty;
  wire full;

  // Instantiate the DUT
  fifo_s #(
    .DEPTH(8),
    .DWIDTH(16)
  ) dut (
    .clk   (clk),
    .rstn  (rstn),
    .wr_en (wr_en),
    .rd_en (rd_en),
    .din   (din),
    .dout  (dout),
    .empty (empty),
    .full  (full)
  );

  // Clock generation: 20 ns period
  initial clk = 0;
  always #10 clk = ~clk;

  // Stimulus
  initial begin
    // Initialize
    rstn  = 0;
    wr_en = 0;
    rd_en = 0;
    din   = 0;

    // Hold reset low for a few cycles
    #50;
    rstn = 1;

    // Write 5 values into FIFO
    repeat (5) begin
      @(posedge clk);
      if (!full) begin
        wr_en = 1;
        din   = $random;
      end
    end
    @(posedge clk);
    wr_en = 0;

    // Small delay
    #40;

    // Read back 5 values
    repeat (5) begin
      @(posedge clk);
      if (!empty) rd_en = 1;
    end
    @(posedge clk);
    rd_en = 0;

    // Finish simulation
    #100;
    $finish;
  end

  // Optional monitor
  initial begin
    $display("time\tclk\trstn\twr_en\trd_en\tdin\tdout\tempty\tfull");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%h\t%h\t%b\t%b",
             $time, clk, rstn, wr_en, rd_en, din, dout, empty, full);
  end

endmodule
