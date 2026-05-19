Algoritmo "atividade04_torreHanoi"

Var
   n: inteiro

procedimento hanoi(discos: inteiro; origem, destino, auxiliar: literal)

inicio

   se discos = 1 entao
      escreval("Mover disco 1 de ", origem, " para ", destino)
   senao

      hanoi(discos - 1, origem, auxiliar, destino)

      escreval("Mover disco ", discos, " de ", origem, " para ", destino)

      hanoi(discos - 1, auxiliar, destino, origem)

   fimse

fimprocedimento

Inicio

   escreval("Digite a quantidade de discos")
   leia(n)

   hanoi(n, "A", "C", "B")

Fimalgoritmo