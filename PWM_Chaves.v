module PWM_Chaves (
    input wire clk_50mhz,
    input wire [7:0] sw,      // Entrada de 8 bits para o Duty Cycle (0 a 255)
    output wire [9:0] ledr    // Saída para os 10 LEDs da placa
);

    reg [7:0] counter = 0;
    reg pwm_out = 0;

    // Bloco Sequencial e Comparador do PWM
    always @(posedge clk_50mhz) begin
        counter <= counter + 1'b1; // Contador de corrida livre (Free-running)
        
        // Comparador Lógico
        if (counter < sw) begin
            pwm_out <= 1'b1; // Mantém em Alto
        end else begin
            pwm_out <= 1'b0; // Mantém em Baixo
        end
    end

    // Replica o mesmo sinal PWM para todos os 10 LEDs simultaneamente
    assign ledr = {10{pwm_out}};

endmodule