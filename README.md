# Projeto E-commerce: Análise de Dados e Insights com SQL

Projeto de análise de dados em cenário de e-commerce utilizando SQL para extração de insights de negócio a partir de um banco de dados relacional.
O objetivo é analisar o comportamento de clientes, desempenho de produtos e eficiência operacional, apoiando a tomada de decisão com base em dados.

## MER - Diagrama 
![MER](./Diagram%20MER.png)
---

## 🛠 Tecnologias Utilizadas

- SQL
- DBeaver
- PostgreSQL
- Git
- GitHub
- Modelagem Relacional
- Análise de Dados

---

## Relatório de Insights Extraídos

### 1. Comportamento e Fidelização do Cliente
* **Recorrência de Compra:** A cliente **Ana Silva** apresentou a maior fidelidade no período, realizando **3 pedidos** distintos.
* **Recompra:** Identificamos um comportamento de recompra em clientes como **Ana Silva, Elena Pires e João Gomes**, o que sugere potencial para criação de programas de fidelidade.
* **Alcance Geográfico:** A base de clientes possui um **amplo alcance nacional**, com vendas distribuídas por diversas cidades brasileiras.

### 2. Análise de Faturamento e Produtos
* **Produtos High-Ticket:** O **Smartphone Samsung S23** destacou-se pelo alto faturamento individual, consolidando-se como um item de alto valor agregado.
* **Impacto no Faturamento:** Itens de tecnologia pesada (Notebook, Smartphone e Placa de Vídeo) são os principais responsáveis pelo volume financeiro total.

### 3. Gestão de Inventário e Riscos
* **Alerta de Estoque Crítico:** Identificamos necessidade de reposição imediata para os seguintes produtos com níveis baixos de estoque:
  * Placa de Vídeo RTX
  * Impressora Jato de Tinta
  * Cadeira Gamer
  * Microfone Condensador
  * Mesa de Escritório

### 4. Eficiência Operacional
* **Processo de Vendas:** A presença de pedidos com status **"Cancelado"** e **"Pendente"** revela oportunidades para melhorias no fluxo de checkout ou suporte ao cliente para evitar a perda de conversões.

---

## 📁 Estrutura do Repositório
* **`01_setup_banco.sql`**: Script de criação das tabelas e inserção dos dados fictícios.
* **`02_analises_negocio.sql`**: Consultas desenvolvidas para responder às perguntas de negócio.

---
**Desenvolvido por Maria Eduarda**  
*Estudante de Ciência da Computação - Focada em Análise de Dados e BI.*
