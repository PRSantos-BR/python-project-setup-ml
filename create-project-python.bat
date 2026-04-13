@ECHO OFF
CHCP 65001 > NUL 2>&1

REM =============================================================================
REM create-project-python.bat
REM Cria estrutura de projeto Python/ML no Windows
REM Uso: create-project-python.bat nome-do-projeto [vscode|pycharm]
REM =============================================================================

REM --- Validação do argumento --------------------------------------------------
IF "%1"=="" (
    ECHO Erro: informe o nome do projeto.
    ECHO.
    ECHO Uso:     create-project-python.bat nome-do-projeto [vscode^|pycharm]
    ECHO Exemplo: create-project-python.bat Analise01
    ECHO          create-project-python.bat Analise01 pycharm
    ECHO          IDE padrão: vscode
    EXIT /B 1
)

ECHO ============================================================
ECHO  O projeto será criado em:
ECHO  %CD%\pjt%1
ECHO ============================================================
ECHO.
SET /P CONFIRMA=Confirma? (s/n): 
IF /I NOT "%CONFIRMA%"=="s" (
    ECHO Operação cancelada.
    EXIT /B 0
)
ECHO.

SET IDE=%2
IF "%IDE%"=="" SET IDE=vscode

IF EXIST "pjt%1" (
    ECHO Erro: o projeto "pjt%1" já existe neste diretório.
    EXIT /B 1
)

REM --- Estrutura de diretórios -------------------------------------------------
ECHO Criando estrutura do projeto: pjt%1
MD pjt%1
CD pjt%1
MD src
MD src\tests
MD notebooks
MD datasets\raw
MD datasets\processed
MD models
MD reports
MD miscelaneas
ECHO Estrutura criada.
ECHO.

REM --- .gitignore --------------------------------------------------------------
ECHO Gerando .gitignore...
(
ECHO # Ambiente virtual
ECHO .venvPjt%1/
ECHO.
ECHO # Python
ECHO __pycache__/
ECHO *.pyc
ECHO *.pyo
ECHO *.pyd
ECHO.
ECHO # Jupyter
ECHO .ipynb_checkpoints/
ECHO *.ipynb_checkpoints
ECHO.
ECHO # Datasets
ECHO datasets/raw/*
ECHO datasets/processed/*
ECHO !datasets/raw/.gitkeep
ECHO !datasets/processed/.gitkeep
ECHO.
ECHO # Modelos serializados
ECHO models/*.pkl
ECHO models/*.joblib
ECHO models/*.h5
ECHO models/*.pt
ECHO models/*.pth
ECHO.
ECHO # Arquivos compactados
ECHO *.zip
ECHO *.rar
ECHO *.tar
ECHO *.tar.gz
ECHO *.tar.bz2
ECHO *.7z
ECHO *.gz
ECHO.
ECHO # Variáveis de ambiente
ECHO .env
ECHO .env.*
ECHO.
ECHO # IDEs
ECHO .idea/
ECHO .vscode/
ECHO.
ECHO # Sistema
ECHO Thumbs.db
ECHO .DS_Store
) > .gitignore
ECHO .gitignore gerado.
ECHO.

REM --- .gitkeep para preservar pastas vazias no Git ----------------------------
TYPE NUL > datasets\raw\.gitkeep
TYPE NUL > datasets\processed\.gitkeep
TYPE NUL > models\.gitkeep
TYPE NUL > reports\.gitkeep
TYPE NUL > notebooks\.gitkeep
ECHO.

REM --- README.md ---------------------------------------------------------------
ECHO Gerando README.md...
(
ECHO # pjt%1
ECHO.
ECHO ## Estrutura do projeto
ECHO.
ECHO ```
ECHO pjt%1/
ECHO ├── src/                  # Código-fonte
ECHO │   └── tests/            # Testes unitários
ECHO ├── notebooks/            # Jupyter Notebooks de exploração
ECHO ├── datasets/
ECHO │   ├── raw/              # Dados originais ^(não modificar^)
ECHO │   └── processed/        # Dados tratados
ECHO ├── models/               # Modelos treinados ^(.pkl, .joblib^)
ECHO ├── reports/              # Gráficos e relatórios exportados
ECHO ├── miscelaneas/          # Arquivos de apoio
ECHO ├── requirements.txt
ECHO └── README.md
ECHO ```
ECHO.
ECHO ## Ativação do ambiente
ECHO.
ECHO ```bat
ECHO .venvPjt%1\Scripts\activate.bat
ECHO ```
) > README.md
ECHO README.md gerado.
ECHO.

REM --- Ambiente virtual --------------------------------------------------------
ECHO Criando ambiente virtual...
python -m venv ".venvPjt%1"
ECHO Ambiente virtual criado.
ECHO.

ECHO Ativando ambiente virtual...
CALL .venvPjt%1\Scripts\activate.bat
ECHO Ambiente virtual ativado.
ECHO.

REM --- Dependências ------------------------------------------------------------
ECHO Atualizando pip...
python -m pip install --upgrade pip > NUL 2>&1
ECHO pip atualizado.
ECHO.

ECHO Instalando dependências de ML...
FOR %%P IN (numpy pandas matplotlib seaborn scikit-learn notebook jupyterlab) DO (
    ECHO.    Instalando %%P...
    python -m pip install %%P --quiet --quiet
    ECHO     ^> OK
)
ECHO Dependências instaladas.
ECHO.

REM --- requirements.txt --------------------------------------------------------
ECHO Gerando requirements.txt...
python -m pip freeze > requirements.txt
ECHO requirements.txt gerado.
ECHO.

REM --- Git ---------------------------------------------------------------------
ECHO Inicializando repositório Git...
git init -b main
git add .
git commit -m "chore: estrutura inicial do projeto pjt%1"
ECHO Git inicializado com commit inicial.
ECHO.

REM --- Abre a IDE -------------------------------------------------------------
IF /I "%IDE%"=="vscode" (
    ECHO Verificando VSCode...
    WHERE code > NUL 2>&1
    IF ERRORLEVEL 1 (
        ECHO VSCode nao encontrado no PATH.
        ECHO Instale em: https://code.visualstudio.com
        ECHO Abra manualmente: %CD%
    ) ELSE (
        ECHO     VSCode encontrado.
        <NUL SET /P "=    Verificando extensao WSL... "
        code --list-extensions 2>NUL | FINDSTR /I "ms-vscode-remote.remote-wsl" > NUL
        IF ERRORLEVEL 1 (
            ECHO nao instalada.
            ECHO     Instalando extensao WSL...
            code --install-extension ms-vscode-remote.remote-wsl --force > NUL 2>&1
            ECHO     Extensao WSL instalada.
        ) ELSE (
            ECHO OK
        )
        ECHO Abrindo VSCode...
        START "" code .
    )
) ELSE IF /I "%IDE%"=="pycharm" (
    START "" pycharm64 .
) ELSE (
    ECHO IDE "%IDE%" não reconhecida. Use "pycharm" ou "vscode".
    ECHO Abra manualmente: %CD%
)

ECHO.
ECHO ============================================================
ECHO  Projeto "pjt%1" criado com sucesso!
ECHO ============================================================