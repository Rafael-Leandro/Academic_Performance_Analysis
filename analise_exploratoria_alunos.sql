CREATE DATABASE escola;
USE escola;

-- Verificando a tabela
SELECT * FROM tabela_alunos;

-- Verificando a quantidade de alunos
SELECT COUNT(student_id) AS total_alunos
FROM tabela_alunos;

-- Encontrando valores médios, mínimos e máximos
SELECT
    AVG(hours_studied) AS media_horas_estudadas,
    MIN(hours_studied) AS min_horas_estudadas,
    MAX(hours_studied) AS max_horas_estudadas,
    AVG(sleep_hours) AS media_horas_sono,
    AVG(attendance_percent) AS media_frequencia,
    AVG(previous_scores) AS media_notas_anteriores,
    AVG(exam_score) AS media_nota_exame
FROM tabela_alunos;

-- Verificando a nota média do exame por faixas de horas estudadas
SELECT
    CASE
        WHEN hours_studied < 5 THEN 'Menos de 5h'
        WHEN hours_studied >= 5 AND hours_studied < 10 THEN '5h a 10h'
        WHEN hours_studied >= 10 THEN 'Mais de 10h'
        ELSE 'Não informado'
    END AS faixa_horas_estudadas,
    AVG(exam_score) AS media_nota_exame,
    COUNT(student_id) AS total_alunos
FROM tabela_alunos
GROUP BY faixa_horas_estudadas
ORDER BY media_nota_exame DESC;

-- Verificando a nota média do exame por faixas de horas de sono
SELECT
    CASE
        WHEN sleep_hours < 5 THEN 'Menos de 5h'
        WHEN sleep_hours >= 5 AND sleep_hours < 8 THEN '5h a 8h'
        WHEN sleep_hours >= 8 THEN 'Mais de 8h'
        ELSE 'Não informado'
    END AS faixa_horas_sono,
    AVG(exam_score) AS media_nota_exame,
    COUNT(student_id) AS total_alunos
FROM tabela_alunos
GROUP BY faixa_horas_sono
ORDER BY media_nota_exame DESC;

-- Alunos que apresentaram melhor desempenho
SELECT *
FROM tabela_alunos
ORDER BY exam_score DESC
LIMIT 5;

-- Alunos que apresentaram pior desempenho
SELECT *
FROM tabela_alunos
ORDER BY exam_score ASC
LIMIT 5;

-- Verificando se houveram alunos que melhoraram sua performance
SELECT
    student_id,
    previous_scores,
    exam_score
FROM
    tabela_alunos
WHERE
    exam_score > previous_scores;