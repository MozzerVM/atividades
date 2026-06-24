import tkinter as tk
from tkinter import messagebox

janela = tk.Tk()
janela.tittle("Jovem Programador ")
janela.geometry("500X420") 
janela.configure(bg="#9D00FF")

titulo = tk.Label(
    janela,
    text = "Módulo: Python",
    font=("Arial", 12),
    fg="#a0a0c0",
    bg= "#9D00FF"   
)
titulo.pack(pady=20)

subtitulo = tk.Label(
    janela,
    text="Módulo: Python",
    font=("Arial, 12"),
    fg="#A0A0C0",
    bg="#1e1e2e"
)

subtitulo.pack

separador = tk.Label(
    janela,
    text="-" * 40,
    fg="#444446",
    bg="#1e1e2e"
)

separador.pack(pady=10)

instrucao = tk.Label(
    janela,
    text=("Digite seu nome para gerar o cartão"),
    font=("Arial", 12),
    fg="#cdd6f4",
    bg="#1e1e2e"
)

instrucao.pack(pady=(5,5))

campoNome = tk.Label(
    janela,
    font=("Arial", 12),
    width=28,
    justify="center",
    bg="#313244",
    fg="#cdd6f4",
    insertbackground="#f9c74f",
    relief="flat", 
    bd=6
)

campoNome.pack(pady=5)

resultado = tk.Label(
    janela,
    text="",
    font=("Arial", 12),
    fg="#ae63a1",
    bg="#1e1e2e",
    wraplength=420,
    justify="center"
)

def gerar_cartao():
    nome= campoNome.get()

    if nome == "":
        messagebox.showwarning("Por Favor, digite um nome")
        return

mensagem = (
    f"({nome.upper()})"
    f"concluiu o módulo de python"
)
resultado.config(text=mensagem)

botao = tk.Button(
    janela,
    text=("Gerar Cartão"),
    font=("Arial", 12, "bold"),
    font="#7c3ead",
    fg="white",
    activebackground="#6d28d9",
    activeforeground="white",
    relief="Flat",
    pady=8,
    cursor="hand2",
    command=gerar_cartao
)
botao.pack(pady=5)

janela.mainloop()
