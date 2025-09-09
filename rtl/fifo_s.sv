`timescale 1ns / 1ps

module fifo_s #(
  parameter DEPTH  = 8,
  parameter DWIDTH = 16
)(
  input              clk,
  input              rstn,    // active-low synchronous reset
  input              wr_en,
  input              rd_en,
  input  [DWIDTH-1:0] din,
  output reg [DWIDTH-1:0] dout,
  output             empty,
  output             full
);

  // Pointer width
  localparam PTRW = (DEPTH <= 1) ? 1 : $clog2(DEPTH);

  reg [PTRW-1:0] wptr, rptr;
  reg [DWIDTH-1:0] fifo [0:DEPTH-1];

  // Write logic
  always @(posedge clk) begin
    if (!rstn) begin
      wptr <= 0;
    end else if (wr_en && !full) begin
      fifo[wptr] <= din;
      wptr <= (wptr == DEPTH-1) ? 0 : (wptr + 1);  // wrap around
    end
  end

  // Read logic
  always @(posedge clk) begin
    if (!rstn) begin
      rptr <= 0;
      dout <= 0;
    end else if (rd_en && !empty) begin
      dout <= fifo[rptr];
      rptr <= (rptr == DEPTH-1) ? 0 : (rptr + 1);  // wrap around
    end
  end

  // Status flags (leave-one-slot-empty scheme)
  assign empty = (wptr == rptr);
  assign full  = ((wptr + 1) % DEPTH == rptr);

`ifndef SYNTHESIS
  // Monitor for simulation
  initial begin
    $monitor("[%0t] [FIFO] wr_en=%0b din=0x%0h rd_en=%0b dout=0x%0h empty=%0b full=%0b wptr=%0d rptr=%0d",
             $time, wr_en, din, rd_en, dout, empty, full, wptr, rptr);
  end
`endif

endmodule
