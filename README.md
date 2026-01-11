# northwind-databricks-lakehouse

# Northwind Databricks Lakehouse

## 📌 Visão Geral

Este projeto implementa um **Lakehouse completo no Databricks** utilizando o dataset clássico **Northwind**, seguindo a **arquitetura Medallion (Bronze / Silver / Gold)** e **Lakeflow (Delta Live Tables)** para ingestão, qualidade de dados e governança.

O objetivo é demonstrar, de forma prática e profissional, como construir pipelines de dados modernos para **Analytics e BI**, aplicando boas práticas de engenharia de dados.

---

## 🏗️ Arquitetura

### Medallion Architecture

* **Bronze**
  Dados brutos ingeridos a partir de arquivos CSV, sem transformações de negócio.

* **Silver**
  Dados limpos, tipados, padronizados e validados com **regras de qualidade de dados** (`EXPECT / CONSTRAINT`).

* **Gold**
  Tabelas analíticas prontas para consumo (fatos e dimensões), com joins e métricas de negócio.

---

## 🔄 Tecnologias Utilizadas

* **Databricks**
* **Delta Lake**
* **Lakeflow (Delta Live Tables)**
* **Unity Catalog**
* **SQL (Databricks SQL)**
* **Git & GitHub**

---

## 📂 Estrutura do Projeto

```
northwind-databricks-lakehouse/
│
├── datasets/                 # Dados brutos (CSV)
│   ├── categories.csv
│   ├── customers.csv
│   ├── employees.csv
│   ├── orderdetails.csv
│   ├── orders.csv
│   ├── products.csv
│   ├── shippers.csv
│   └── suppliers.csv
│
├── lakeflow/
│   ├── bronze/               # Tabelas Bronze (ingestão)
│   ├── silver/               # Tabelas Silver (limpeza e validação)
│   └── gold/                 # Tabelas Gold (analytics)
│
├── README.md
└── .gitignore
```

---

## 🥉 Camada Bronze

* Ingestão direta dos arquivos CSV
* Sem regras de negócio
* Dados no formato original

Exemplo:

* `bronze.orders`
* `bronze.orderdetails`

---

## 🥈 Camada Silver

Aplicações principais:

* Tipagem de dados (`CAST`)
* Padronização de strings (`TRIM`, `COALESCE`)
* Tratamento de valores nulos
* **Regras de qualidade de dados** com Lakeflow

### Exemplo de regra de qualidade

```sql
CONSTRAINT valid_productid EXPECT(ProductID IS NOT NULL) ON VIOLATION DROP ROW
```

Tabelas Silver:

* `silver.dim_products`
* `silver.dim_customers`
* `silver.fact_orders`
* `silver.fact_orderdetails`

---

## 🥇 Camada Gold

* Integração entre fatos e dimensões
* Dados prontos para BI
* Métricas de negócio

### Exemplo

* `gold.fact_sales`

Essa tabela consolida:

* Orders
* OrderDetails
* Products

---

## 📊 Exemplo de Tabela Gold – fact_sales

Campos principais:

* OrderID
* ProductID
* CategoryID
* Quantity
* UnitPrice
* Discount
* CustomerID
* EmployeeID
* ShipperID
* Datas de pedido e envio

---

## 🔐 Governança e Segurança

* **Unity Catalog** para controle de acesso

* Permissões baseadas em **grupos**:

  * `data_engineers`
  * `data_analysts`
  * `data_scientists`

* Possibilidade de aplicar:

  * Column Masking
  * Row Level Security

---

## 🎯 Objetivo do Projeto

Este projeto foi criado para:

* Estudo prático de **Lakehouse no Databricks**
* Demonstração de boas práticas de engenharia de dados
* Portfólio profissional (GitHub)

---

## 👤 Autor

**Borge Pambo**
Engenheiro de Dados

---

## 🚀 Próximos Passos

* Criação de dashboards no Power BI / Databricks SQL
* Inclusão de métricas financeiras
* Implementação de testes de qualidade mais avançados
* Automação CI/CD
