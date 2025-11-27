#!/bin/bash

# Script de Setup Automático do Ambiente
# Para o projeto de Hedge Algorítmico com Café

echo "=========================================="
echo "Setup do Ambiente - Hedge Café"
echo "=========================================="
echo ""

# Verificar se estamos no diretório correto
if [ ! -f "hedge-cafe.ipynb" ]; then
    echo "❌ ERRO: Execute este script no diretório hedge-algoritmo-cafe/"
    exit 1
fi

echo "✓ Diretório correto encontrado"
echo ""

# Ativar o venv
if [ -d "venv" ]; then
    echo "✓ Ambiente virtual encontrado"
    echo "  Ativando venv..."
    source venv/bin/activate
else
    echo "❌ ERRO: Ambiente virtual não encontrado!"
    echo "   Crie com: python3 -m venv venv"
    exit 1
fi

# Atualizar pip
echo ""
echo "📦 Atualizando pip..."
python -m pip install --upgrade pip -q

# Instalar dependências
echo ""
echo "📦 Instalando dependências..."
echo ""

packages=(
    "yfinance"
    "pandas"
    "numpy"
    "matplotlib"
    "seaborn"
    "scipy"
    "statsmodels"
    "requests"
    "beautifulsoup4"
    "lxml"
    "ipykernel"
    "jupyter"
    "notebook"
)

for package in "${packages[@]}"; do
    echo "  → Instalando $package..."
    pip install "$package" -q
done

echo ""
echo "✓ Dependências instaladas!"

# Salvar requirements.txt
echo ""
echo "📝 Gerando requirements.txt..."
pip freeze > requirements.txt
echo "✓ requirements.txt criado"

# Registrar kernel no Jupyter
echo ""
echo "🔧 Registrando kernel do Jupyter..."
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✓ Kernel registrado com sucesso!"
else
    echo "⚠ Aviso: Não foi possível registrar o kernel automaticamente"
    echo "  Execute manualmente: python -m ipykernel install --user --name=hedge-cafe-venv"
fi

# Criar diretório de dados se não existir
echo ""
echo "📁 Verificando diretório de dados..."
if [ ! -d "data" ]; then
    mkdir -p data
    echo "✓ Diretório 'data/' criado"
else
    echo "✓ Diretório 'data/' já existe"
fi

# Resumo final
echo ""
echo "=========================================="
echo "✅ SETUP CONCLUÍDO COM SUCESSO!"
echo "=========================================="
echo ""
echo "Próximos passos:"
echo ""
echo "1. No VS Code, abra o notebook: hedge-cafe.ipynb"
echo "2. Clique em 'Select Kernel' (canto superior direito)"
echo "3. Escolha: 'Python (hedge-cafe)'"
echo "4. Execute as células do notebook"
echo ""
echo "Para ativar o venv manualmente:"
echo "  $ source venv/bin/activate"
echo ""
echo "Para desativar:"
echo "  $ deactivate"
echo ""
echo "=========================================="
