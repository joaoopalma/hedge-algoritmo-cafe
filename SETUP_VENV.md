# Configuração do Ambiente Virtual (venv)

Este guia explica como configurar e usar o ambiente virtual Python para o projeto de hedge algorítmico.

## 🔧 Configuração Inicial

### 1. Ativar o ambiente virtual

No terminal, dentro do diretório `hedge-algoritmo-cafe/`:

```bash
source venv/bin/activate
```

Você verá `(venv)` no início da linha de comando.

### 2. Instalar as dependências

Instale os pacotes necessários:

```bash
pip install --upgrade pip
pip install yfinance pandas numpy matplotlib seaborn scipy statsmodels requests beautifulsoup4 lxml ipykernel jupyter
```

### 3. Registrar o kernel do Jupyter

Para que o Jupyter Notebook use o venv:

```bash
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)"
```

Este comando cria um kernel chamado "Python (hedge-cafe)" que aparecerá no VS Code.

## 📓 Usar o Notebook no VS Code

### Opção 1: Selecionar o Kernel (Recomendado)

1. Abra o arquivo `hedge-cafe.ipynb` no VS Code
2. No canto superior direito, clique em "Select Kernel" (ou o nome do kernel atual)
3. Escolha "Python (hedge-cafe)" da lista
4. O notebook agora usará o venv automaticamente!

### Opção 2: Usar o Python do venv diretamente

Se a opção 1 não funcionar:

1. Abra o notebook
2. Clique em "Select Kernel"
3. Escolha "Python Environments..."
4. Navegue até: `venv/bin/python`

## 🧪 Verificar a Configuração

Execute no notebook:

```python
import sys
print(f"Python: {sys.executable}")
print(f"Versão: {sys.version}")
```

O caminho deve conter `venv/bin/python` se estiver correto.

## 📦 Gerenciar Dependências

### Listar pacotes instalados

```bash
pip list
```

### Salvar dependências

Para criar um arquivo `requirements.txt`:

```bash
pip freeze > requirements.txt
```

### Instalar de requirements.txt

Se você tiver um `requirements.txt`:

```bash
pip install -r requirements.txt
```

## 🔄 Atualizar Pacotes

```bash
pip install --upgrade yfinance pandas numpy matplotlib seaborn scipy statsmodels
```

## 🗑️ Limpar e Recriar o venv

Se precisar começar do zero:

```bash
# Desativar o venv (se estiver ativo)
deactivate

# Remover o venv antigo
rm -rf venv

# Criar novo venv
python3 -m venv venv

# Ativar
source venv/bin/activate

# Instalar dependências
pip install --upgrade pip
pip install yfinance pandas numpy matplotlib seaborn scipy statsmodels requests beautifulsoup4 lxml ipykernel jupyter

# Registrar kernel
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)"
```

## 🐛 Resolução de Problemas

### Problema: "Kernel not found"

**Solução**: Registre o kernel novamente:
```bash
source venv/bin/activate
python -m ipykernel install --user --name=hedge-cafe-venv --display-name="Python (hedge-cafe)"
```

### Problema: "ModuleNotFoundError"

**Solução**: Verifique se o kernel correto está selecionado e instale o módulo:
```bash
source venv/bin/activate
pip install [nome-do-modulo]
```

### Problema: VS Code não mostra o kernel

**Solução**: 
1. Feche e reabra o VS Code
2. Ou use Command Palette (Ctrl+Shift+P) → "Reload Window"

### Problema: Permissões no venv

**Solução**:
```bash
chmod -R u+w venv/
```

## 📚 Estrutura do Ambiente

```
hedge-algoritmo-cafe/
├── venv/                      # Ambiente virtual
│   ├── bin/
│   │   ├── python            # Interpretador Python
│   │   ├── pip               # Gerenciador de pacotes
│   │   └── activate          # Script de ativação
│   ├── lib/
│   │   └── python3.10/
│   │       └── site-packages/ # Pacotes instalados
│   └── ...
├── data/                      # Dados do projeto
├── hedge-cafe.ipynb           # Notebook principal
└── README.md
```

## ✅ Checklist de Configuração

- [ ] venv criado e ativado
- [ ] Dependências instaladas no venv
- [ ] Kernel registrado no Jupyter
- [ ] Notebook abre e seleciona o kernel correto
- [ ] Importações funcionam sem erros
- [ ] Dados podem ser baixados/carregados

## 💡 Dicas

1. **Sempre ative o venv** antes de instalar pacotes
2. **Use o mesmo kernel** em todas as sessões do notebook
3. **Documente novas dependências** em requirements.txt
4. **Não commite o venv** no Git (deve estar no .gitignore)

---

**Última atualização**: Novembro 2025
