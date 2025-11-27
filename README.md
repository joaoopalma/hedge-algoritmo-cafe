# Hedge Algorítmico com Contratos Futuros de Café ☕

**Artigo Final - Disciplina de Algotrading**

Este projeto implementa e compara diferentes estratégias de hedge utilizando contratos futuros de café arábica para proteção contra oscilações no preço spot.

## 📋 Descrição

O notebook analisa quatro abordagens de hedge:

1. **Sem Hedge**: Exposição total ao risco de preço (baseline)
2. **Hedge Ingênuo (Naive)**: Razão de hedge fixa 1:1
3. **Hedge de Variância Mínima**: Razão ótima via regressão OLS
4. **Hedge Dinâmico (Rolling)**: Razão recalculada periodicamente

### Métricas Avaliadas

- Volatilidade do portfólio
- Efetividade do hedge (redução de variância)
- Value at Risk (VaR)
- Índice de Sharpe
- Correlação spot-futuros

## 🚀 Quick Start

### Pré-requisitos

- Python 3.10+
- Git

### 1. Clonar o repositório

```bash
git clone https://github.com/joaoopalma/algotrading.git
cd algotrading/artigo-final/hedge-algoritmo-cafe
```

### 2. Setup Automático (Recomendado)

Execute o script de setup:

```bash
./setup.sh
```

Este script irá:
- Ativar o ambiente virtual
- Instalar todas as dependências
- Registrar o kernel do Jupyter
- Criar estrutura de diretórios

### 3. Setup Manual (Alternativa)

```bash
# Ativar o venv
source venv/bin/activate

# Instalar dependências
pip install -r requirements.txt

# Registrar kernel
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)"
```

### 4. Abrir o Notebook

1. Abra `hedge-cafe.ipynb` no VS Code
2. Selecione o kernel "Python (hedge-cafe)" no canto superior direito
3. Execute as células sequencialmente

## 📁 Estrutura do Projeto

```
hedge-algoritmo-cafe/
├── hedge-cafe.ipynb          # Notebook principal
├── data/                     # Dados importados
│   ├── cafe_combined.csv    # Dados combinados spot + futuros
│   ├── futures_data.csv     # Dados de futuros
│   └── spot_data.csv        # Dados spot
├── venv/                     # Ambiente virtual (não versionado)
├── requirements.txt          # Dependências Python
├── setup.sh                  # Script de instalação automática
├── SETUP_VENV.md            # Guia detalhado do ambiente virtual
├── DADOS_README.md          # Instruções para obter dados reais
└── README.md                # Este arquivo
```

## 📊 Fontes de Dados

### Contratos Futuros

- **Preferencial**: B3 - Contrato ICF (Café Arábica 4/5)
- **Fallback**: Yahoo Finance - KC=F (Coffee C - ICE)

### Preço Spot

- **Preferencial**: CEPEA/ESALQ - Indicador de Café Arábica
- **Fallback**: Série sintética baseada nos futuros

📖 Consulte `DADOS_README.md` para instruções detalhadas sobre como obter dados reais.

## 🔧 Configuração

Parâmetros configuráveis no notebook (primeira célula de código):

```python
# Período de análise
START_DATE = '2020-01-01'
END_DATE = '2025-11-27'

# Fonte de dados
USE_B3_DATA = True      # True: B3, False: Yahoo Finance
USE_CEPEA_SPOT = True   # True: CEPEA, False: sintético

# Parâmetros de hedge
ROLLING_WINDOW = 60     # Janela para regressão rolling (dias)
VAR_CONFIDENCE = 0.95   # Nível de confiança para VaR

# Taxa de referência
CDI = 14.5             # Taxa CDI anual (%)
```

## 📈 Resultados Esperados

O notebook gera:

1. **Gráficos de preços**: Evolução temporal de spot e futuros
2. **Análise de correlação**: Scatter plots e correlação rolling
3. **Basis**: Diferença entre spot e futuro
4. **Estratégias de hedge**: Comparação de performance
5. **Métricas de risco**: VaR, volatilidade, efetividade

## 🛠️ Tecnologias Utilizadas

- **Python 3.10+**
- **Pandas**: Manipulação de dados
- **NumPy**: Computação numérica
- **Matplotlib/Seaborn**: Visualização
- **Statsmodels**: Regressão e análise estatística
- **SciPy**: Estatística avançada
- **yfinance**: Download de dados financeiros
- **Jupyter**: Ambiente interativo

## 📚 Referências

Consulte a pasta `refs/` no diretório principal para artigos acadêmicos sobre:
- Hedge de commodities
- Estratégias de variância mínima
- Mercado de café brasileiro
- Análise de risco em algotrading

## 👤 Autor

**João Palma**
- GitHub: [@joaoopalma](https://github.com/joaoopalma)

## 📄 Licença

Este projeto é parte de um trabalho acadêmico para a disciplina de Algotrading.

## 🆘 Suporte

### Problemas Comuns

**Kernel não encontrado**
```bash
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)"
```

**Módulos não encontrados**
```bash
source venv/bin/activate
pip install -r requirements.txt
```

**Dados não carregam**
- Verifique se os arquivos estão em `data/`
- Consulte `DADOS_README.md` para fontes

Para mais detalhes, consulte `SETUP_VENV.md`.

---

**Última atualização**: Novembro 2025