# **Desafio Técnico \- Indicium Lighthouse**

## **Sobre o Projeto**

Este repositório contém a solução completa para o case técnico da **LH Nautical**, desenvolvido para o processo seletivo do programa Indicium Lighthouse. O desafio abrange todo o ciclo de vida dos dados, atuando na higienização de bases brutas, modelagem analítica para regras de negócio (SQL) e construção de modelos de Inteligência Artificial (Previsão de Demanda e Sistema de Recomendação).

## **Estrutura do Repositório**

A arquitetura do projeto foi pensada para separar a camada de ingestão/transformação (Python) da camada de modelagem de negócios (SQL), facilitando a leitura.

```Plaintext

desafio-indicium-lighthouse/  
│  
├── dados/                              # Bases originais brutas (CSV e JSON)  
├── output/                             # Dados transformados e visualizações geradas (Gráficos)  
│  
├── sql/                                # Scripts de Modelagem e Regras de Negócio  
│   ├── 01\_questao\_1\_eda.sql         # Análise exploratória da base de vendas
│   ├── 04\_questao\_4\_prejuizos.sql   # Relatório de prejuízos com cruzamento cambial  
│   ├── 05\_questao\_5\_clientes.sql    # Segmentação do Top 10 Clientes  
│   └── 06\_questao\_6\_calendario.sql  # Dimensão de calendário para correção de médias  
│  
├── notebooks/                               # Ingestão, Limpeza, Análises Visuais e ML  
│   ├── 01\_EDA\_Vendas.ipynb            
│   ├── 02\_Transform\_Produtos.ipynb    
│   ├── 03\_Transform\_Importacao.ipynb  
│   ├── 04\_Extracao\_BCB\_API.ipynb         # Extração automatizada de câmbio (API BCB)  
│   ├── 04\_2\_Grafico\_Q4\_Prejuizos.ipynb  
│   ├── 05\_Grafico\_Q5\_Clientes.ipynb  
│   ├── 06\_Grafico\_Q6\_Calendario.ipynb  
│   ├── 07\_Modelo\_Preditivo\_Vendas.ipynb  # Baseline preditivo (Média Móvel s/ Data Leakage)  
│   └── 08\_Recomendacao\_Produto.ipynb      # Filtro Colaborativo (Similaridade de Cosseno)  
│  
├── .env.example                     # Variáveis de ambiente (Exemplo)  
├── requirements.txt                 # Arquivo com os pacotes python utilizados      
├── docker-compose.yaml              # Orquestração do banco de dados  
└── README.md                      
```

## **Como Executar o Projeto**

Este projeto foi construído garantindo total reprodutibilidade. Siga os passos abaixo para configurar o ambiente local.

### **1\. Pré-requisitos**

* **Docker** e **Docker Compose** instalados.  
* **Python 3.12+** instalado.  
* Recomendado: Gerenciador de pacotes **uv**.

### **2\. Configurando as Variáveis de Ambiente**

Renomeie o arquivo .env.example para .env e preencha com as credenciais locais do seu banco de dados:

```Bash
cp .env.example .env
```

### **3\. Subindo o Banco de Dados (PostgreSQL)**

Utilize o Docker para inicializar o contêiner do Postgres com a configuração mapeada no .env:

```Bash
docker-compose up -d
```

### **4\. Configurando o Ambiente Python**

Se estiver utilizando o uv (recomendado):

```Bash
# Crie e ative o ambiente virtual  
uv venv  
source .venv/bin/activate  # (Linux/Mac) ou .venv\\Scripts\\activate (Windows)

# Instale as dependências diretamente  
uv pip install -r requirements.txt
```
### **5\. Execução**

Com o banco rodando e o ambiente ativado, abra os cadernos na pasta /notebooks utilizando sua IDE de preferência. **É recomendado executá-los em ordem numérica**, pois a carga inicial dos dados no banco pelas Questões 1, 2, 3 e pela API do BCB é requisito para as lógicas subsequentes em SQL.

---

**Autor:** Keven Gomes  
**Contato:** [LinkedIn](https://www.linkedin.com/in/keven-gomes/) | [Email](mailto:kevengustavo2012@gmail.com)  
**Data:** Março, 2026  
