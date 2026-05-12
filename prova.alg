
Algoritmo "cadastro_funcionarios"
Var
  funcionarios : vetor[1..10,1..4] de caractere
  opcao, i, total : inteiro
  nomeBusca : caractere
  encontrado : logico
Inicio
  total <- 0
  repita
     escreval("===================================")
     escreval("        MENU DO SISTEMA")
     escreval("===================================")
     escreval("1 - Cadastrar funcionario")
     escreval("2 - Pesquisar funcionario pelo nome")
     escreval("3 - Exibir todos os funcionarios")
     escreval("4 - Sair do programa")
     escreval("===================================")
     escre("Escolha uma opcao: ")
     leia(opcao)
     escolha opcao
        caso 1
           se total < 10 entao
              total <- total + 1
              escreval("")
              escreval("=== CADASTRO DE FUNCIONARIO ===")
              escre("Nome: ")
              leia(funcionarios[total,1])
              escre("Cargo: ")
              leia(funcionarios[total,2])
              escre("Salario: ")
              leia(funcionarios[total,3])
              escre("Data de admissao: ")
              leia(funcionarios[total,4])
              escreval("")
              escreval("Funcionario cadastrado com sucesso!")
           senao
              escreval("")
              escreval("Limite maximo de funcionarios atingido!")
           fimse
        caso 2
           escreval("")
           escreval("=== PESQUISA DE FUNCIONARIO ===")
           escre("Digite o nome do funcionario: ")
           leia(nomeBusca)
           encontrado <- falso
           para i de 1 ate total faca
              se funcionarios[i,1] = nomeBusca entao
                 escreval("")
                 escreval("Funcionario encontrado!")
                 escreval("Nome: ", funcionarios[i,1])
                 escreval("Cargo: ", funcionarios[i,2])
                 encontrado <- verdadeiro
              fimse
           fimpara
           se encontrado = falso entao
              escreval("")
              escreval("Nenhum resultado para a pesquisa.")
           fimse
        caso 3
           escreval("")
           escreval("=== LISTA DE FUNCIONARIOS ===")
           se total = 0 entao
              escreval("Nenhum funcionario cadastrado.")
           senao
              escreval("---------------------------------------------------------------")
              escreval("NOME        | CARGO       | SALARIO     | DATA ADMISSAO")
              escreval("---------------------------------------------------------------")
              para i de 1 ate total faca
                 escreval(funcionarios[i,1], " | ",
                           funcionarios[i,2], " | ",
                           funcionarios[i,3], " | ",
                           funcionarios[i,4])
              fimpara
           fimse
        caso 4
           escreval("")
           escreval("Programa encerrado com sucesso!")
        outrocaso
           escreval("")
           escreval("Opcao invalida!")
     fimescolha
     escreval("")
  ate opcao = 4
Fimalgoritmo 