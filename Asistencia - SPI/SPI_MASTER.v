//Reynoso Nelly

module spi_master (
 input clk,
 input miso,
output mosi,
 output ss
 );
 
 endmodule
 
 module spi_slave (
 input clk,
 input mosi,
 input ss,
 output miso
 );
 
 endmodule
 
 module spi_top (input CLK)
 
 wire c1, c2, c3;
 
 //instancia de master
 master puppeter (
 .clk(CLK),
 .miso(c3),
 .mosi(c1),
 .ss(c2)
 );
 
 slave mupet (
 .clk (CLK),
 .mosi (c1),
 .miso (c3),
 .ss(c2)
 );
 
 endmodule