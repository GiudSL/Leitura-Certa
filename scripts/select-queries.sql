-- 1. Listar Ebooks, Autores e Editoras, ordenado por ano (JOIN e ORDER BY)
SELECT
    E.Titulo,
    A.Nome AS Autor,
    D.Nome_Editora,
    E.Ano_Publicacao
FROM
    EBOOK E
JOIN
    AUTOR A ON E.ID_Autor = A.ID_Autor
JOIN
    EDITORA D ON E.ID_Editora = D.ID_Editora
ORDER BY
    E.Ano_Publicacao DESC;


-- 2. Listar Leitores com E-books Ativos e a Data de Vencimento (JOIN e WHERE)
SELECT
    L.Nome_Leitor,
    E.Titulo AS Ebook_Emprestado,
    T.Data_Vencimento_Acesso
FROM
    LEITOR L
JOIN
    EMPRESTIMO T ON L.ID_Leitor = T.ID_Leitor
JOIN
    EBOOK E ON T.ID_Ebook = E.ID_Ebook
WHERE
    T.Status = 'Ativo';


-- 3. Top 3 E-books mais acessados (ORDER BY e LIMIT)
SELECT
    Titulo,
    Contador_Acessos
FROM
    EBOOK
ORDER BY
    Contador_Acessos DESC
LIMIT 3;


-- 4. Contar quantos leitores há em cada departamento (JOIN, GROUP BY e COUNT)
SELECT
    D.Nome_Departamento,
    COUNT(L.ID_Leitor) AS Total_Leitores
FROM
    LEITOR L
JOIN
    DEPARTAMENTO D ON L.Cod_Departamento = D.Cod_Departamento
GROUP BY
    D.Nome_Departamento
ORDER BY
    Total_Leitores DESC;


-- 5. Localizar empréstimos Ativos que já estão Vencidos (WHERE com comparação de data)
-- NOTA: O SGBD deve ser configurado para usar a sintaxe correta para data atual.
SELECT
    L.Nome_Leitor,
    E.Titulo,
    T.Data_Vencimento_Acesso
FROM
    EMPRESTIMO T
JOIN
    LEITOR L ON T.ID_Leitor = L.ID_Leitor
JOIN
    EBOOK E ON T.ID_Ebook = E.ID_Ebook
WHERE
    T.Status = 'Ativo' AND T.Data_Vencimento_Acesso < CURRENT_DATE(); -- CURRENT_DATE() é um placeholder, use a função do seu SGBD (ex: NOW(), GETDATE(), DATE('now'))