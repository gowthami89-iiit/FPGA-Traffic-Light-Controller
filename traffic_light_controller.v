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

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

reg [1:0] state;

always @(posedge clk or posedge reset)
begin
    if(reset)
        state <= S0;
    else if(emergency)
        state <= S0;
    else
    begin
        case(state)
            S0: state <= S1;
            S1: state <= S2;
            S2: state <= S3;
            S3: state <= S0;
            default: state <= S0;
        endcase
    end
end

always @(*)
begin
    case(state)
        S0:
        begin
            NS = GREEN;
            EW = RED;
        end

        S1:
        begin
            NS = YELLOW;
            EW = RED;
        end

        S2:
        begin
            NS = RED;
            EW = GREEN;
        end

        S3:
        begin
            NS = RED;
            EW = YELLOW;
        end

        default:
        begin
            NS = RED;
            EW = RED;
        end
    endcase
end

endmodule