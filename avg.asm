// Preparação de dados para teste da média
// Configurar endereço base
@100
D=A
@endereco
M=D

// Colocar primeiro valor (10) no endereço 100
@10
D=A
@endereco
A=M
M=D

// Colocar segundo valor (20) no endereço 101  
@20
D=A
@endereco
M=M+1
A=M
M=D

// Colocar terceiro valor (30) no endereço 102
@30
D=A
@endereco
M=M+1
A=M
M=D

// Definir parâmetros: R1 = endereço inicial, R2 = quantidade
@100
D=A
@R1
M=D
@3
D=A
@R2
M=D

// Calcular média dos valores
// Verificar se há elementos para calcular
@R2
D=M
@ENCERRAR
D;JEQ

// Preparar variáveis para somatória
@R1
D=M
@posicao
M=D
@R2
D=M
@elementos
M=D
@acumulador
M=0

(SOMAR)
// Ler valor da posição atual
@posicao
A=M
D=M
// Somar ao acumulador
@acumulador
M=M+D
// Avançar para próxima posição
@posicao
M=M+1
// Decrementar contador
@elementos
M=M-1
D=M
// Continuar se ainda há elementos
@SOMAR
D;JGT

// Fazer a divisão: acumulador / R2
@acumulador
D=M
@numerador
M=D
@R0
M=0

(CALCULAR_MEDIA)
// Verificar se numerador >= R2
@numerador
D=M
@R2
D=D-M
@ENCERRAR
D;JLT

// Subtrair R2 do numerador
@R2
D=M
@numerador
M=M-D
// Incrementar resultado
@R0
M=M+1
// Repetir divisão
@CALCULAR_MEDIA
0;JMP

(ENCERRAR)
@ENCERRAR
0;JMP