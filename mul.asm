// Valores de teste para multiplicação
// Primeiro número (multiplicando)
@72
D=A
@R1
M=D
// Segundo número (multiplicador)
@4
D=A
@R2
M=D

// Multiplicação: R0 = R1 * R2
// Zera o resultado
@R0
M=0

// Verifica se R2 é zero antes de começar
@R2
D=M
@FIM
D;JEQ

// Copia R2 para variável de controle
@R2
D=M
@vezes
M=D

(MULTIPLICAR)
// Soma R1 ao resultado acumulado
@R1
D=M
@R0
M=M+D

// Diminui o número de vezes restantes
@vezes
M=M-1
D=M

// Continua se ainda há multiplicações
@MULTIPLICAR
D;JGT

(FIM)
@FIM
0;JMP