-- 1. Finalizar um empréstimo específico (ID 2)
UPDATE EMPRESTIMO
SET Status = 'Finalizado'
WHERE ID_Emprestimo = 2;


-- 2. Aumentar o contador de acessos de um e-book (ID 1004) após o uso
UPDATE EBOOK
SET Contador_Acessos = Contador_Acessos + 1
WHERE ID_Ebook = 1004;


-- 3. Atualizar o email de um leitor (ID 103)
UPDATE LEITOR
SET Email = 'joao.almeida.novo@u.br'
WHERE ID_Leitor = 103;

-- 1. Deletar um registro de empréstimo (o empréstimo mais antigo finalizado, ID 1)
DELETE FROM EMPRESTIMO
WHERE ID_Emprestimo = 1 AND Status = 'Finalizado';


-- 2. Deletar o registro de um autor que não está mais associado a nenhum e-book
-- NOTA: Isso só funciona se a chave estrangeira (FK) não estiver configurada como RESTRICT
DELETE FROM AUTOR
WHERE ID_Autor = 3;


-- 3. Deletar um departamento (LIT02) se não houver leitores ativos associados a ele
-- NOTA: Este comando falhará se LEITOR.Cod_Departamento não aceitar NULL e houver leitores associados.
-- Para o exemplo, vamos assumir que não há (ou que os leitores seriam atualizados antes).
DELETE FROM DEPARTAMENTO
WHERE Cod_Departamento = 'LIT02';