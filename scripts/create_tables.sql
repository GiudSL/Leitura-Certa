-- ------------------------------------------------------------------
-- 1. Tabela DEPARTAMENTO
-- ------------------------------------------------------------------
CREATE TABLE DEPARTAMENTO (
    Cod_Departamento VARCHAR(10) PRIMARY KEY,
    Nome_Departamento VARCHAR(100) NOT NULL
);

-- ------------------------------------------------------------------
-- 2. Tabela EDITORA
-- ------------------------------------------------------------------
CREATE TABLE EDITORA (
    ID_Editora INT PRIMARY KEY,
    Nome_Editora VARCHAR(100) NOT NULL,
    Cidade VARCHAR(50),
    Pais VARCHAR(50)
);

-- ------------------------------------------------------------------
-- 3. Tabela AUTOR
-- ------------------------------------------------------------------
CREATE TABLE AUTOR (
    ID_Autor INT PRIMARY KEY,
    Nome VARCHAR(150) NOT NULL,
    Nacionalidade VARCHAR(50)
);

-- ------------------------------------------------------------------
-- 4. Tabela LEITOR
-- ------------------------------------------------------------------
CREATE TABLE LEITOR (
    ID_Leitor INT PRIMARY KEY,
    Nome_Leitor VARCHAR(150) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL, -- Email é UNIQUE
    Telefone VARCHAR(20),
    Cod_Departamento VARCHAR(10),

    FOREIGN KEY (Cod_Departamento) REFERENCES DEPARTAMENTO(Cod_Departamento)
);

-- ------------------------------------------------------------------
-- 5. Tabela EBOOK
-- ------------------------------------------------------------------
CREATE TABLE EBOOK (
    ID_Ebook INT PRIMARY KEY,
    Titulo VARCHAR(255) NOT NULL,
    ISBN VARCHAR(17) UNIQUE NOT NULL,
    Ano_Publicacao INT,
    Arquivo_Ebook VARCHAR(255),
    Contador_Acessos INT DEFAULT 0,
    ID_Editora INT,
    ID_Autor INT,

    FOREIGN KEY (ID_Editora) REFERENCES EDITORA(ID_Editora),
    FOREIGN KEY (ID_Autor) REFERENCES AUTOR(ID_Autor)
);

-- ------------------------------------------------------------------
-- 6. Tabela EMPRÉSTIMO
-- ------------------------------------------------------------------
CREATE TABLE EMPRESTIMO (
    ID_Emprestimo INT PRIMARY KEY,
    ID_Leitor INT NOT NULL,
    ID_Ebook INT NOT NULL,
    Data_Emprestimo DATE NOT NULL,
    Data_Vencimento_Acesso DATE NOT NULL,
    Status VARCHAR(20) NOT NULL, -- Ex: 'Ativo', 'Finalizado'

    FOREIGN KEY (ID_Leitor) REFERENCES LEITOR(ID_Leitor),
    FOREIGN KEY (ID_Ebook) REFERENCES EBOOK(ID_Ebook)
);