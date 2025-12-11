module sync_router_tb();

  // Signals
  reg clock, resetn, detect_add, full_0, full_1, full_2, empty_0, empty_1, empty_2;
  reg write_enb_reg, read_enb_0, read_enb_1, read_enb_2;
  reg [1:0] data_in; // 2-bit input

  wire vld_out_0, vld_out_1, vld_out_2;
  wire soft_reset_0, soft_reset_1, soft_reset_2;

  wire [2:0] write_enb;
  wire fifo_full;

  parameter cycle = 10;

  // DUT instantiation
  sync dut(
    clock, resetn, data_in, detect_add,
    full_0, full_1, full_2,
    empty_0, empty_1, empty_2,
    write_enb_reg,
    read_enb_0, read_enb_1, read_enb_2,
    fifo_full,
    vld_out_0, vld_out_1, vld_out_2,
    soft_reset_0, soft_reset_1, soft_reset_2,
    write_enb
  );

  // Clock generation
  initial clock = 0;
  always #(cycle/2) clock = ~clock;

  // Reset task
  task resetf;
  begin
    @(negedge clock);
    resetn = 1'b0;
    @(negedge clock);
    resetn = 1'b1;
  end
  endtask

  // Initialization task
  task initialize;
  begin
    data_in = 2'b00;
    detect_add = 1'b0;
    full_0 = 1'b0; full_1 = 1'b0; full_2 = 1'b0;
    empty_0 = 1'b0; empty_1 = 1'b0; empty_2 = 1'b0;
    write_enb_reg = 1'b0;
    read_enb_0 = 1'b0; read_enb_1 = 1'b0; read_enb_2 = 1'b0;
  end
  endtask

  // Test sequence
  initial begin
    resetf;
    initialize;
    #10
    read_enb_0 = 1'b1; empty_0 = 1'b0;
    #10
    read_enb_0 = 1'b0; empty_0 = 1'b1;
    #10
    read_enb_0 = 1'b1; empty_0 = 1'b1;
    #10
    read_enb_0 = 1'b0; empty_0 = 1'b0;
  end

  // Monitor signals
  initial begin
    $monitor("read_enb_0=%b, vld_out_0=%b, soft_reset_0=%b", read_enb_0, vld_out_0, soft_reset_0);
  end

  // VCD dump for GTKWave
  initial begin
    $dumpfile("sync_tb.vcd");
    $dumpvars(0, sync_router_tb);
    #1000 $finish;
  end

endmodule
