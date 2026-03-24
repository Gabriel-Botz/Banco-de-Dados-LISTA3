--CREATE DATABASE minhaBiblioteca
--CREATE SCHEMA biblioteca

--drop table biblioteca.livro

CREATE TABLE biblioteca.livro(
	id_livro SERIAL PRIMARY KEY,
	titulo varchar (40) NOT NULL,
	autor varchar (40) NOT NULL,
	ano_publicacao int NOT NULL,
	genero varchar(20) NOT NULL,
	quantidade_estoque int NOT NULL
);

CREATE TABLE biblioteca.usuario(
	id_usuario SERIAL PRIMARY KEY,
	nome varchar (40) NOT NULL,
	cpf varchar (15) UNIQUE,
	email varchar (40) UNIQUE,
	telefone varchar(20) NOT NULL,
	endereco varchar (40) NOT NULL	
);

	UPDATE biblioteca.usuario
	SET telefone = '(22)2222-2222'
	WHERE id_usuario = 3;

	CREATE TYPE status_pedido AS ENUM ('emprestado', 'devolvido')

CREATE TABLE biblioteca.emprestimo(
	id_emprestimo SERIAL PRIMARY KEY,
	id_usuario int REFERENCES biblioteca.usuario(id_usuario),
	id_livro int REFERENCES biblioteca.livro(id_livro),
	data_emprestimo DATE UNIQUE,
	data_devolucao DATE,
	status status_pedido	 	
);
	
	ALTER TABLE biblioteca.emprestimo
	ALTER COLUMN data_emprestimo SET NOT NULL;

	ALTER TABLE biblioteca.livro 
	ADD COLUMN editora varchar(100);

	INSERT INTO biblioteca.livro (titulo, autor, ano_publicacao, genero, quantidade_estoque, editora)
	VALUES ('A Sombra do Amanhã', 'Lucas Andrade', 2018, 'Ficção', 5, 'Nova Era'),
		   ('Código Invisível', 'Mariana Silva', 2021, 'Tecnologia', 8, 'TechBooks'),
		   ('O Último Horizonte', 'Rafael Costa', 2015, 'Aventura', 3, 'Mundo Livre'),
		   ('Entre Linhas e Segredos', 'Fernanda Rocha', 2019, 'Romance', 6, 'Coração Literário'),
		   ('A Fórmula do Caos', 'Bruno Martins', 2020, 'Suspense', 4, 'Mistério Editora'),
		   ('Ecos do Passado', 'Juliana Alves', 2017, 'Drama', 7, 'Memória Viva' ),
		   ('Além do Código', 'Gabriel Souza', 2022, 'Tecnologia', 9, 'DevBooks'),
		   ('A Cidade Perdida', 'Ricardo Nunes', 2016, 'Aventura', 2, 'Explorar'),
		   ('Segredos da Mente', 'Patrícia Lima', 2014, 'Psicologia', 5, 'Saber'),
		   ('O Despertar Final', 'André Ferreira', 2023, 'Ficção', 10, 'Futuro');

	INSERT INTO biblioteca.usuario (nome, cpf, email, telefone, endereco)
	VALUES ('Gabriel Botelho', '111.111.111-11', 'email@1.com', '(11)1111-1112', 'rua 1'),
		   ('João Pedro Pires', '111.111.111-12', 'email@2.com', '(11)1111-1113', 'rua 2'),
		   ('Emanuel Ribeiro', '111.111.111-13', 'email@3.com', '(11)1111-1114', 'rua 3'),
		   ('Jonathan Carvalho', '111.111.111-14', 'email@4.com', '(11)1111-1115', 'rua 4'),
		   ('Eduardo Motta', '111.111.111-15', 'email@5.com', '(11)1111-1116', 'rua 5');
	

	INSERT INTO biblioteca.emprestimo (id_livro, id_usuario, data_emprestimo, data_devolucao, status)
	VALUES (1, 2, '2026-03-12', '2026-03-22', 'emprestado'),
		   (2, 3, '2026-02-15', '2026-04-02', 'devolvido'),
		   (3, 4, '2026-01-05', '2026-04-05', 'emprestado')

	DELETE FROM biblioteca.usuario
	WHERE id_usuario = 2;
			
	SELECT * FROM biblioteca.usuario
	SELECT * FROM biblioteca.emprestimo
	SELECT * FROM biblioteca.livro



	/*O DELETE FROM deve ser utilizado quando há necessidade de excluir registros 
	específicos da tabela, permitindo o uso de condições. Já o TRUNCATE TABLE é mais 
	indicado quando se deseja apagar todos os dados de forma rápida e eficiente, 
	especialmente em tabelas grandes, pois realiza a remoção de forma mais performática. */
	


	








	
		
