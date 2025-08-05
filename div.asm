// Valores de teste para divisão
// Dividendo
@782
D=A
@R1
M=D
// Divisor
@16
D=A
@R2
M=D

// Divisão: R0 = R1 / R2
// Inicializar quociente com zero
@R0
M=0

// Verificar divisão por zero
@R2
D=M
@FINAL
D;JEQ

// Preparar variáveis para divisão
@R1
D=M
@resto
M=D

(DIVIDIR)
// Verificar se ainda é possível dividir
@resto
D=M
@R2
D=D-M
@FINAL
D;JLT // Se resto < divisor, parar

// Fazer uma subtração
@R2
D=M
@resto
M=M-D

// Contar mais uma divisão
@R0
M=M+1

// Repetir processo
@DIVIDIR
0;JMP

(FINAL)
@FINAL
0;JMP