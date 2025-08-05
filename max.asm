// Valores de teste para encontrar o maior
// Primeiro valor
@65
D=A
@R1
M=D
// Segundo valor  
@43
D=A
@R2
M=D
// Terceiro valor
@64
D=A
@R3
M=D

// Encontrar o maior entre R1, R2 e R3
// Começar assumindo que R1 é o maior
@R1
D=M
@maior
M=D

// Comparar com R2: se R2 > maior, atualizar
@R2
D=M
@maior
D=D-M
@VERIFICA_R3
D;JLE   // Se R2 <= maior, pula para verificar R3

// R2 é maior que o atual, atualizar
@R2
D=M
@maior
M=D

(VERIFICA_R3)
// Comparar com R3: se R3 > maior, atualizar  
@R3
D=M
@maior
D=D-M
@RESULTADO
D;JLE   // Se R3 <= maior, vai para resultado

// R3 é maior que o atual, atualizar
@R3
D=M
@maior
M=D

(RESULTADO)
// Colocar o maior valor em R0
@maior
D=M
@R0
M=D

(TERMINAR)
@TERMINAR
0;JMP