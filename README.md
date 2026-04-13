# python-project-creator

Scripts para criação automática de projetos Python com estrutura profissional, ambiente virtual configurado e dependências de Machine Learning instaladas — prontos para uso em segundos.

Desenvolvidos para quem trabalha com **Windows + WSL2**, com suporte a VSCode e PyCharm.

---

## Pré-requisitos

| Requisito | Versão mínima |
|---|---|
| Windows 11 | qualquer |
| WSL2 com Ubuntu | 22.04+ |
| Python | 3.10+ |
| Git | 2.x |
| VSCode (Windows) | qualquer |
| PyCharm Community (opcional) | 2023.x+ |

> O VSCode é a IDE padrão. A extensão WSL é verificada e instalada automaticamente pelo script caso não esteja presente.

---

## Scripts disponíveis

| Script | Ambiente | Comando |
|---|---|---|
| `create-project-python.bat` | Windows (Command Prompt) | `create-project-python.bat NomeProjeto` |
| `create-project-python.sh` | WSL2 (Ubuntu) | `bash create-project-python.sh NomeProjeto` |

---

## Uso

### WSL2

```bash
# VSCode (padrão)
bash create-project-python.sh NomeProjeto

# PyCharm
bash create-project-python.sh NomeProjeto pycharm
```

### Windows (Command Prompt)

```bat
REM VSCode (padrão)
create-project-python.bat NomeProjeto

REM PyCharm
create-project-python.bat NomeProjeto pycharm
```

> O projeto será criado no diretório onde o script for executado.
> O script solicita confirmação antes de criar qualquer arquivo.

---

## O que os scripts fazem

```
1. Valida o argumento e verifica se o projeto já existe
2. Exibe o caminho completo e solicita confirmação
3. Cria a estrutura de diretórios
4. Gera o .gitignore
5. Cria arquivos .gitkeep para preservar pastas vazias no Git
6. Cria o ambiente virtual (.venvPjtNomeProjeto)
7. Ativa o ambiente virtual
8. Atualiza o pip
9. Instala as dependências de ML
10. Gera o requirements.txt
11. Gera o README.md do projeto
12. Inicializa o repositório Git (branch main + commit inicial)
13. Verifica/instala a extensão WSL do VSCode (se aplicável)
14. Abre a IDE
```

---

## Estrutura criada

```
pjtNomeProjeto/
├── src/                  # Código-fonte
│   └── tests/            # Testes unitários
├── notebooks/            # Jupyter Notebooks de exploração
├── datasets/
│   ├── raw/              # Dados originais (não modificar)
│   └── processed/        # Dados tratados
├── models/               # Modelos treinados (.pkl, .joblib)
├── reports/              # Gráficos e relatórios exportados
├── miscelaneas/          # Arquivos de apoio
├── .gitignore
├── requirements.txt
└── README.md
```

---

## Dependências instaladas

Focadas em Machine Learning, mas o projeto serve para qualquer contexto Python:

```
numpy
pandas
matplotlib
seaborn
scikit-learn
notebook
jupyterlab
```

### Adaptando para outros tipos de projeto

Basta substituir o bloco de dependências no script ou instalar as bibliotecas diretamente no ambiente virtual já criado:

```bash
source .venvPjtNomeProjeto/bin/activate

# Web Scraping
pip install requests beautifulsoup4 selenium playwright

# RAG / LLM
pip install langchain openai chromadb tiktoken sentence-transformers

# API / Backend
pip install fastapi uvicorn sqlalchemy pydantic python-dotenv
```

O ambiente está pronto — as bibliotecas são sua escolha.

---

## Para desenvolvedores iniciantes

Não é preciso instalar Conda, Anaconda ou similares para começar. Essas ferramentas têm seu valor em contextos específicos, mas para quem está iniciando elas poluem o ambiente, instalam centenas de pacotes desnecessários e — quando algo dá errado — dificultam muito o diagnóstico.

O `venv` nativo do Python + `pip` é tudo que você precisa. É leve, transparente e está em qualquer instalação Python. Você aprende o que está fazendo desde o primeiro dia.

> Sim, existem alternativas modernas ao pip — `uv`, `poetry`, `pipenv`. Cada uma tem seu mérito. A escolha aqui é consciente: `pip` + `venv` são universais, transparentes e suficientes para começar com solidez.

---

## Observações para usuários do PyCharm Community

- O PyCharm **não é aberto automaticamente** pelo WSL2 — limitação da versão Community
- O script exibe os dois caminhos para abertura manual via `File → Open`:
  - **Caminho Windows:** `\\wsl.localhost\Ubuntu-24.04\home\usuario\...\pjtNomeProjeto`
  - **Caminho WSL2:** `/home/usuario/.../pjtNomeProjeto`
- Os avisos de plugins que aparecem no terminal são inofensivos — relacionados a recursos exclusivos do PyCharm Ultimate

---

## Princípios que guiam cada decisão no código

> *"Usuário não erra. Se aconteceu, foi porque a aplicação permitiu — e se permitiu, foi porque foi mal desenvolvida."*

> *"Em informática tudo é possível. Algumas demandas demoram mais que outras — mas tudo é possível."*

---

## Versionamento

| Versão | Descrição |
|---|---|
| v1.0 | Estrutura local, venv, dependências ML, Git local, suporte VSCode e PyCharm |
| v2.0 | Versionamento remoto automático via GitHub CLI *(em desenvolvimento)* |

---

## Licença

MIT — use, modifique e compartilhe à vontade.
