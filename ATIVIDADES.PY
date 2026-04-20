nome  = input("Digite seu nome: ")
idade = int(input("Digite sua idade: "))
cidade = input("Digite sua cidade: ")

print (f"Oi, me chamo {nome}, tenho {idade} e moro em {cidade}")


n1 = int(input("Digite seu número: "))
n2 = int(input("Digite seu número: "))

print (n1 + n2)
print (n1 - n2)
print (n1 * n2)
print (n1 / n2)

n1 = int(input("Digite seu número: "))

for i in range (n1, n1*11, n1):
    print (i) 

while True:
    numero = int(input("Digite seu número: "))
    if numero == 19:
        break
    elif numero > 19:
        print ("O número é maior do que o solicitado")
    
    elif numero < 19:
        print ("O Número é menor do que é solicitado")


compras = []

c1 = input("Digite uma compra: ")
c2 = input("Digite uma compra: ")
c3 = input("Digite uma compra: ")
c4 = input("Digite uma compra: ")
c5 = input("Digite uma compra: ")


compras = [c1, c2, c3, c4, c5]


print("lista de compras:")
for i, item in enumerate(compras, start=1):
    print(f"{i}. {item}")

c6 = input("Alguma nova compra? ")

compras.append(c6)


print("lista atualizada:")
for i, item in enumerate(compras,start=1):
    print(f"{i}. {item}")

def par_impar ():
    n1 = int(input("Digite seu número: "))
    if n1 %2==0:
        print ("Seu número é par.")
    
    else:
        print("Seu número é ímpar.")
        
par_impar()

def calcular_imc(peso,altura):
    peso=int(input("qual seu peso: "))
    altura=float(input("qual sua altura: "))
    imc=peso/(altura2)

calcular_imc()



def calcular_imc():
    peso=int(input("qual seu peso: "))
    altura=float(input("qual sua altura: "))
    imc=peso/(altura2)
    print(imc)




def calcular_imc():
    peso=float(input("qual seu peso: "))
    altura=float(input("qual sua altura: "))
    imc=int(peso/(altura**2))
    print(imc)



def classificar_imc():
    print("qual seu imc?")
    classificacao=int(input("digite aqui seu imc: "))
    if  (classificacao<18.5 or classificacao>25):
        print("imc ruim")
    else:
        print("imc bom")

while True:
    print("                            Menu                               ")
    print("1-Calcular imc")
    print("2-Classificação")
    print("3-Sair")
    escolha=(input("escolha uma das opção acima: "))

    if escolha == "1":
        calcular_imc()
    elif escolha == "2":
        classificar_imc()
    elif escolha == "3":
         break

tarefas = []

def listar():
    if len(tarefas) == 0:
        print('Nenhuma tarefa cadastrada.')
    else:
        for i, t in enumerate(tarefas, 1):
            print(f'{i}. {t}')

def adicionar():
    print("Adicionar tarefas")
    t1=(input("Tarefa Nova: "))
    t2=(input("Tarefa Nova:  "))
    tarefas.append([t1,t2])
    



def remover(tarefas):
    if tarefas=="":
        print("Nenhuma tarefa para remover.")
        return tarefas

    print("\nTarefas:")
    for i, tarefa in enumerate(tarefas):
        print(f"{i+1} - {tarefa}")

    escolha = int(input("Digite o número da tarefa que deseja remover: "))
    indice = escolha - 1

    if 0 <= indice < len(tarefas):
        print(f"Tarefa '{tarefas[indice]}' removida com sucesso!")
        del tarefas[indice]
    else:
        print("Número inválido.")

    return tarefas
        

while True:
    print('\n1 - Adicionar 2 - Remover 3 - Listar 4 - Sair')
    
    opcao = input('Escolha: ')

    if opcao == "3":
        listar()
    elif opcao == "1":
        adicionar()
    elif opcao == "2":
        remover(tarefas)
    elif opcao == "4":
        print("Saindo")
        break