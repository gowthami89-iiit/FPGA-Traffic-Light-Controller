module traffic_light_controller(
    input clk,
    input reset,
    input emergency,
    output reg [2:0] NS,
    output reg [2:0] EW
);

parameter RED = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN = 3'b001;

reg state;

always @(posedge clk or posedge reset)
begin
    if (reset)
        state <= 0;
    else
        state <= ~state;
end

always @(*)
begin
    if (emergency)
    begin
        NS = GREEN;
        EW = RED;
    end
    else
    begin
        if (state == 0)
        begin
            NS = GREEN;
            EW = RED;
        end
        else
        begin
            NS = RED;
            EW = GREEN;
        end
    end
end

endmodule