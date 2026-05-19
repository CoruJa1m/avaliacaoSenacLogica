Algoritmo "Avaliacao1_contaEnergiaSolar"

Var
consumoMensal,geracaoSolarMensal,tarifaEnergia,taxaFixa: real
bandeiraTarifaria:inteiro
consumoLiquido,credito,adicionalBandeira: real
valorBandeira,valorEnergia,valorFinal:real
blocos100:inteiro

Inicio
  escreval("digite o consumo mensal em kWh")
  leia(consumoMensal)
  escreval("digite a geração solar  em kWh")
  leia(geracaoSolarMensal)

  escreval("digite a tarifa energia (R$/kWh)")
  leia(tarifaEnergia)

  escreval("digite a taxa fixa minima")
  leia(taxaFixa)

  escreval("digite a bandeira tarifaria que voce esta")
  escreval("0 - verde / 1 - amarela / 2 - vermelho 1 / 3- vermelho 2 ")
  leia(bandeiraTarifaria)


  se bandeiraTarifaria = 1 entao
  adicionalBandeira := 1,885
  senao

  se bandeiraTarifaria = 2 entao
  adicionalBandeira := 4,463
  senao

  se bandeiraTarifaria = 3 entao
  adicionalBandeira := 7,877
  senao
  adicionalBandeira := 0
  fimse
  fimse
  fimse


  consumoLiquido := consumoMensal - geracaoSolarMensal




  se consumoLiquido > 0 entao
  blocos100 <- int(consumoLiquido/100)
  valorEnergia <- consumoLiquido * tarifaEnergia
  valorBandeira <- blocos100 * adicionalBandeira
  credito <- 0
  valorFinal <- valorEnergia + valorBandeira + taxaFixa
  senao
  blocos100 <- 0
  valorEnergia <- 0
  valorBandeira <- 0
  credito <- consumoLiquido * (-1)
  valorFinal <- taxaFixa
  fimse

  escreval("consumo liquido ", consumoLiquido:0:2)
  escreval("blocos cobrados", blocos100)
  escreval("credito ",credito:0:2)
  escreval("valor bandeira",valorBandeira:0:2)
  escreval("valor final",valorFinal:0:2)


Fimalgoritmo