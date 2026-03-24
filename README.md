# 📚 Sistema de Biblioteca - Exercício de Banco de Dados

## 🧾 Introdução

Este projeto tem como objetivo aplicar conceitos fundamentais de banco de dados utilizando SQL no PostgreSQL. A atividade proposta envolve a criação e manipulação de tabelas relacionadas a um sistema de biblioteca, abordando temas como integridade referencial, inserção de dados (DML) e restrições de banco de dados.

Ao longo do exercício, foram desenvolvidas operações práticas que simulam o funcionamento real de um sistema, permitindo compreender como os dados são organizados, relacionados e protegidos contra inconsistências.

---

## 🏗️ Estrutura do Banco de Dados

O banco de dados foi estruturado com base em três principais entidades:

* **Livro**: armazena informações sobre os livros disponíveis.
* **Usuário**: representa os usuários cadastrados no sistema.
* **Empréstimo**: registra os empréstimos realizados, relacionando usuários e livros.

A tabela `emprestimo` possui chaves estrangeiras que garantem a integridade referencial, conectando os dados de usuários e livros.

---

## 📥 Inserção de Dados (DML)

Foram inseridos:

* 10 registros na tabela `livro`
* 5 registros na tabela `usuario`

Esses dados são fictícios e servem para simular um ambiente real de utilização do sistema, permitindo testar as operações de manipulação e relacionamento entre tabelas.

---

## 🔄 Atualização de Dados

Foi realizada a atualização do telefone de um usuário específico utilizando o comando `UPDATE`. Essa operação demonstra como é possível modificar informações existentes no banco de dados de forma controlada, utilizando condições para evitar alterações indesejadas.

---

## ❌ Tentativa de Exclusão com Integridade Referencial

Ao tentar remover um usuário que possui um empréstimo registrado, o sistema retornou um erro de violação de chave estrangeira.

Isso ocorre porque a tabela `emprestimo` possui uma dependência direta da tabela `usuario`. Dessa forma, o banco de dados impede a exclusão do usuário para evitar inconsistência, como um empréstimo vinculado a um usuário inexistente.

Esse comportamento demonstra a importância da **integridade referencial**, que garante a consistência dos dados entre tabelas relacionadas.

---

## ⚖️ Diferença entre DELETE FROM e TRUNCATE TABLE

O comando `DELETE FROM` é utilizado para remover registros de uma tabela de forma controlada, permitindo o uso da cláusula `WHERE`. Ele remove os dados linha por linha e pode ser utilizado quando se deseja excluir apenas registros específicos.

Já o comando `TRUNCATE TABLE` remove todos os registros da tabela de forma rápida e eficiente, sem permitir condições. Ele também reinicia o contador de auto incremento (como o SERIAL), sendo mais performático em tabelas com grande volume de dados.

Portanto:

* **DELETE FROM**: indicado para remoções específicas
* **TRUNCATE TABLE**: indicado para limpeza total da tabela

---

## 🧠 Conclusão

O desenvolvimento deste exercício permitiu compreender, na prática, como funcionam as operações básicas de manipulação de dados em um banco relacional. Além disso, foi possível observar a importância das restrições, especialmente as chaves estrangeiras, na manutenção da integridade dos dados.

A atividade reforça conceitos essenciais para o desenvolvimento de sistemas seguros e bem estruturados, sendo uma base importante para aplicações mais complexas no futuro.

---

## 🚀 Tecnologias Utilizadas

* PostgreSQL
* SQL (DDL e DML)

---

## 👨‍💻 Autor
Gabriel Botelho
Projeto desenvolvido como atividade prática de estudo em Banco de Dados.

