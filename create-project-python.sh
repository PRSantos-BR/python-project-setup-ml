#!/bin/bash

# =============================================================================
# create-project-python.sh
# Cria estrutura de projeto Python/ML no WSL2 (Ubuntu)
# Uso: bash create-project-python.sh nome-do-projeto [vscode|pycharm]
# Autor: prsantos@PRSantos
# =============================================================================

set -e  # Encerra o script imediatamente se qualquer comando falhar

BASE_DIR="$HOME/Desenvolvimentos/ProjetosPython/ProjetosPRSantos"
VENV_NAME=".venvPjt$1"
PROJECT_NAME="pjt$1"
PROJECT_DIR="$BASE_DIR/$PROJECT_NAME"
IDE="${2:-vscode}"

# --- Validação do argumento ---------------------------------------------------
if [ -z "$1" ]; then
    echo "Erro: informe o nome do projeto."
    echo
    echo "Uso:     bash create-project-python.sh nome-do-projeto [vscode|pycharm]"
    echo "Exemplo: bash create-project-python.sh Analise01"
    echo "         bash create-project-python.sh Analise01 pycharm"
    echo "         Cria: $BASE_DIR/pjtAnalise01"
    echo "         IDE padrão: vscode"
    exit 1
fi

echo "============================================================"
echo " O projeto será criado em:"
echo " $PROJECT_DIR"
echo "============================================================"
echo
read -p "Confirma? (s/n): " CONFIRMA
if [ "$CONFIRMA" != "s" ]; then
    echo "Operação cancelada."
    exit 0
fi
echo

if [ -d "$PROJECT_DIR" ]; then
    echo "Erro: o projeto '$PROJECT_NAME' já existe em $BASE_DIR"
    exit 1
fi

# --- Estrutura de diretórios --------------------------------------------------
echo "Criando estrutura do projeto: $PROJECT_NAME"
mkdir -p "$PROJECT_DIR"/{src/tests,notebooks,datasets/{raw,processed},models,reports,miscelaneas}
cd "$PROJECT_DIR"
echo "Estrutura criada em: $PROJECT_DIR"
echo

# --- .gitignore ---------------------------------------------------------------
echo "Gerando .gitignore..."
cat > .gitignore << 'EOF'
# Ambiente virtual
.venvPjt*/

# Python
__pycache__/
*.pyc
*.pyo
*.pyd
.Python

# Jupyter
.ipynb_checkpoints/
*.ipynb_checkpoints

# Datasets (preserva a estrutura mas ignora os arquivos)
datasets/raw/*
datasets/processed/*
!datasets/raw/.gitkeep
!datasets/processed/.gitkeep

# Modelos serializados
models/*.pkl
models/*.joblib
models/*.h5
models/*.pt
models/*.pth

# Arquivos compactados
*.zip
*.rar
*.tar
*.tar.gz
*.tar.bz2
*.7z
*.gz

# Variáveis de ambiente
.env
.env.*

# IDEs
.idea/
.vscode/
*.swp
*.swo

# Sistema
.DS_Store
Thumbs.db
EOF
echo ".gitignore gerado."
echo

# --- Arquivos .gitkeep para preservar pastas vazias no Git -------------------
touch datasets/raw/.gitkeep
touch datasets/processed/.gitkeep
touch models/.gitkeep
touch reports/.gitkeep
touch notebooks/.gitkeep

# --- Ambiente virtual ---------------------------------------------------------
echo "Criando ambiente virtual: $VENV_NAME"
python3 -m venv "$VENV_NAME"
echo "Ambiente virtual criado."
echo

echo "Ativando ambiente virtual..."
source "$VENV_NAME/bin/activate"
echo "Ambiente virtual ativado."
echo

# --- Dependências -------------------------------------------------------------
echo "Atualizando pip..."
pip install --upgrade pip --quiet
echo "pip atualizado."
echo

echo "Instalando dependências de ML..."
for PACOTE in numpy pandas matplotlib seaborn scikit-learn notebook jupyterlab; do
    printf "    Instalando %s... " "$PACOTE"
    pip install "$PACOTE" --quiet --quiet
    echo "OK"
done
echo "Dependências instaladas."
echo

# --- requirements.txt ---------------------------------------------------------
echo "Gerando requirements.txt..."
pip freeze > requirements.txt
echo "requirements.txt gerado."
echo

# --- README -------------------------------------------------------------------
echo "Gerando README.md..."
cat > README.md << EOF
# $PROJECT_NAME

## Estrutura do projeto

\`\`\`
$PROJECT_NAME/
├── src/                  # Código-fonte
│   └── tests/            # Testes unitários
├── notebooks/            # Jupyter Notebooks de exploração
├── datasets/
│   ├── raw/              # Dados originais (não modificar)
│   └── processed/        # Dados tratados
├── models/               # Modelos treinados (.pkl, .joblib)
├── reports/              # Gráficos e relatórios exportados
├── miscelaneas/          # Arquivos de apoio
├── requirements.txt
└── README.md
\`\`\`

## Ativação do ambiente

\`\`\`bash
source $VENV_NAME/bin/activate
\`\`\`
EOF
echo "README.md gerado."
echo

# --- Git ----------------------------------------------------------------------
echo "Inicializando repositório Git..."
git init -b main
git add .
git commit -m "chore: estrutura inicial do projeto $PROJECT_NAME"
echo "Git inicializado com commit inicial."
echo

# --- Abre a IDE (instalada no Windows, chamada via WSL2) ----------------------
WIN_PATH=$(wslpath -w "$PROJECT_DIR")
case "$IDE" in
    vscode)
        echo "Verificando VSCode..."
        if command -v code &> /dev/null; then
            echo "    VSCode encontrado."
            printf "    Verificando extensão WSL... "
            if code --list-extensions 2>/dev/null | grep -q "ms-vscode-remote.remote-wsl"; then
                echo "OK"
            else
                echo "não instalada."
                echo "    Instalando extensão WSL..."
                code --install-extension ms-vscode-remote.remote-wsl --force > /dev/null 2>&1
                echo "    Extensão WSL instalada."
            fi
            echo "Abrindo VSCode..."
            code .
        else
            echo "VSCode não encontrado no PATH."
            echo "Instale o VSCode: https://code.visualstudio.com"
            echo "Abra manualmente pelo Windows: $WIN_PATH"
        fi
        ;;
    pycharm)
        echo "PyCharm Community: abra manualmente pelo Windows."
        echo "  File -> Open e navegue até:"
        echo "  Caminho Windows: $WIN_PATH"
        echo "  Caminho WSL2:    $PROJECT_DIR"
        ;;
    *)
        echo "IDE '$IDE' não reconhecida. Use 'pycharm' ou 'vscode'."
        echo "Abra manualmente: $PROJECT_DIR"
        ;;
esac

echo
echo "============================================================"
echo " Projeto '$PROJECT_NAME' criado com sucesso!"
echo " Caminho: $PROJECT_DIR"
echo " Ative o venv com:"
echo "   source $PROJECT_DIR/$VENV_NAME/bin/activate"
echo "============================================================"
