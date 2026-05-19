Algoritmo "avaliacao3_quickSort"

Var
   v: vetor[1..100] de inteiro
   n, i, count: inteiro

procedimento quicksort(start, endd: inteiro)

var
   i, j, pivo, temp: inteiro

inicio

   i := start
   j := endd

   pivo := v[(start + endd) div 2]

   enquanto i <= j faca

      enquanto v[i] < pivo faca
         i := i + 1
      fimenquanto

      enquanto v[j] > pivo faca
         j := j - 1
      fimenquanto

      se i <= j entao

         temp := v[i]
         v[i] := v[j]
         v[j] := temp

         i := i + 1
         j := j - 1

      fimse

   fimenquanto

   se start < j entao
      quicksort(start, j)
   fimse

   se i < endd entao
      quicksort(i, endd)
   fimse

   count := count + 1

fimprocedimento

Inicio

   escreval("QUICK SORT")
   escreval("Digite o numero de elementos do vetor")
   leia(n)

   para i de 1 ate n faca
      escreval("Digite o ", i, " numero")
      leia(v[i])
   fimpara

   count := 0

   quicksort(1, n)

   escreval("Vetor ordenado: ")

   para i de 1 ate n faca
      escreva(v[i], " ")
   fimpara

   escreval("")
   escreval("Quantidade de chamadas do procedimento: ", count)

Fimalgoritmo