Algoritmo "avaliacao2_buscaBinaria"

Var
v:vetor[1..100] de inteiro
n,i,p:inteiro
comeco,final,meio:inteiro
encontrado:logico

Inicio

escreval("busca binaria em ordem crescente")
escreval("digite o numero de vetor ")
leia(n)

para i de 1 ate n faca
   escreval("digite o ",i," numero")
   leia(v[i])
fimpara

escreval("digite o numero a ser procurado")
leia(p)

comeco := 1
final := n
encontrado := falso

enquanto (comeco <= final) e (encontrado = falso) faca

   meio := (comeco + final) div 2

   se v[meio] = p entao
      encontrado := verdadeiro

   senao

      se p < v[meio] entao
         final := meio - 1
      senao
         comeco := meio + 1
      fimse

   fimse

fimenquanto

se encontrado = verdadeiro entao
   escreval("Valor encontrado na posição ", meio)
senao
   escreval("Valor não encontrado")
fimse

Fimalgoritmo