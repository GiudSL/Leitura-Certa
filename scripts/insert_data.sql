-- Inserção de dados de exemplo nas tabelas

-- DEPARTAMENTO
INSERT INTO DEPARTAMENTO (Cod_Departamento, Nome_Departamento) VALUES
('ENG01', 'Engenharia Civil'),
('LIT02', 'Literatura Clássica'),
('COMP3', 'Ciência da Computação');

-- EDITORA
INSERT INTO EDITORA (ID_Editora, Nome_Editora, Cidade, Pais) VALUES
(1, 'Editora Saber', 'São Paulo', 'Brasil'),
(2, 'Livros Tech', 'Nova York', 'EUA'),
(3, 'Global Books', 'Londres', 'Reino Unido');

-- AUTOR
INSERT INTO AUTOR (ID_Autor, Nome, Nacionalidade) VALUES
(1, 'Carlos Silva', 'Brasileiro'),
(2, 'Ana Santos', 'Portuguesa'),
(3, 'John Doe', 'Americano'); -- Autor para ser deletado depois

-- LEITOR
INSERT INTO LEITOR (ID_Leitor, Nome_Leitor, Email, Telefone, Cod_Departamento) VALUES
(101, 'Pedro Costa', 'pedro.c@u.br', '1199991111', 'ENG01'),
(102, 'Mariana Lima', 'mariana.l@u.br', '2199992222', 'LIT02'),
(103, 'João Almeida', 'joao.a@u.br', '3199993333', 'COMP3');

-- EBOOK
INSERT INTO EBOOK (ID_Ebook, Titulo, ISBN, Ano_Publicacao, Contador_Acessos, ID_Editora, ID_Autor) VALUES
(1001, 'Introdução à Mecânica', '978-1234567890', 2020, 50, 1, 1),  -- Mais acessado
(1002, 'Poemas do Século XX', '978-0987654321', 2018, 30, 2, 2),
(1003, 'Banco de Dados Avançado', '978-1122334455', 2022, 45, 2, 1), -- Segundo mais acessado
(1004, 'História da Arte Moderna', '978-6677889900', 2019, 10, 3, 2);

-- EMPRESTIMO
INSERT INTO EMPRESTIMO (ID_Emprestimo, ID_Leitor, ID_Ebook, Data_Emprestimo, Data_Vencimento_Acesso, Status) VALUES
(1, 101, 1001, '2025-11-20', '2025-12-05', 'Finalizado'), -- Vencido/Finalizado
(2, 102, 1002, '2025-11-15', '2025-11-30', 'Ativo'),
(3, 103, 1003, '2025-11-28', '2025-12-13', 'Ativo'),
(4, 101, 1004, '2025-11-29', '2025-12-14', 'Ativo');