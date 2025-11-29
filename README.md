# 💾 Sistema de Gerenciamento de Biblioteca Digital "Leitura Certa"

Este projeto de estudo tem como objetivo a modelagem, normalização e implementação de um Banco de Dados Relacional para gerenciar o acervo de livros digitais (e-books) de uma biblioteca universitária. O foco principal foi a aplicação prática dos conceitos de Modelagem de Dados, Normalização (até 3FN) e manipulação via SQL.

---

## 🛠️ Tecnologias e Conceitos Aplicados

- *Diagrama Entidade-Relacionamento (DER):* Identificação de entidades (EBOOK, LEITOR, EMPRESTIMO), atributos e definição de cardinalidades (1:N e N:M).

- *Terceira Forma Normal (3FN):* O modelo foi otimizado para eliminar redundâncias e inconsistências, resolvendo dependências transitivas e parciais.

- *SQL (DDL):* Script para criação das tabelas, definição de Chaves Primárias (PK) e Chaves Estrangeiras (FK) para estabelecer os relacionamentos.

- *SQL (DML):* Povoamento das tabelas com dados de teste; Consultas avançadas utilizando JOIN, WHERE, GROUP BY e ORDER BY; Demonstração de manutenção de dados.

---

## 📂 Estrutura de arquivos

*A organização de arquivos segue o padrão para projetos de banco de dados, separando os scripts SQL por propósito:*

```
Leitura-Certa/
├── README.md               # Este arquivo
├── scripts/
│   ├── create_tables.sql    # DDL: Criação das tabelas e FKs
│   ├── insert_data.sql      # DML: Inserção dos dados de teste
│   ├── select_queries.sql   # DML: Consultas usando JOIN, WHERE
│   └── update_delete.sql    # DML: Atualização e exclusão de dados
└──
