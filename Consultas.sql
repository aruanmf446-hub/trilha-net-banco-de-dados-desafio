USE [Filmes];
GO

-- 1. Nome e ano dos filmes.
SELECT Nome, Ano FROM dbo.Filmes;

-- 2. Nome e ano em ordem crescente de lançamento.
SELECT Nome, Ano FROM dbo.Filmes ORDER BY Ano, Nome;

-- 3. Nome, ano e duração de De Volta para o Futuro.
SELECT Nome, Ano, Duracao FROM dbo.Filmes WHERE Nome = N'De Volta para o Futuro';

-- 4. Filmes lançados em 1997.
SELECT Nome, Ano FROM dbo.Filmes WHERE Ano = 1997;

-- 5. Filmes lançados depois de 2000.
SELECT Nome, Ano FROM dbo.Filmes WHERE Ano > 2000 ORDER BY Ano, Nome;

-- 6. Filmes com duração entre 100 e 150 minutos, excluindo os limites.
SELECT Nome, Ano, Duracao FROM dbo.Filmes
WHERE Duracao > 100 AND Duracao < 150
ORDER BY Duracao, Nome;

-- 7. Quantidade de filmes por ano, ordenada pela maior duração de cada ano.
SELECT Ano, COUNT(*) AS QuantidadeFilmes FROM dbo.Filmes
GROUP BY Ano
ORDER BY MAX(Duracao) DESC, Ano;

-- 8. Atores do gênero masculino.
SELECT PrimeiroNome, UltimoNome FROM dbo.Atores WHERE Genero = 'M';

-- 9. Atores do gênero feminino, em ordem de primeiro nome.
SELECT PrimeiroNome, UltimoNome FROM dbo.Atores WHERE Genero = 'F'
ORDER BY PrimeiroNome, UltimoNome;

-- 10. Nome e gênero de cada filme.
SELECT f.Nome, g.Genero
FROM dbo.Filmes AS f
JOIN dbo.FilmesGenero AS fg ON fg.IdFilme = f.Id
JOIN dbo.Generos AS g ON g.Id = fg.IdGenero;

-- 11. Filmes do gênero Mistério.
SELECT f.Nome, g.Genero
FROM dbo.Filmes AS f
JOIN dbo.FilmesGenero AS fg ON fg.IdFilme = f.Id
JOIN dbo.Generos AS g ON g.Id = fg.IdGenero
WHERE g.Genero = N'Mistério';

-- 12. Filmes, atores e papéis do elenco.
SELECT f.Nome, a.PrimeiroNome, a.UltimoNome, e.Papel
FROM dbo.Filmes AS f
JOIN dbo.ElencoFilme AS e ON e.IdFilme = f.Id
JOIN dbo.Atores AS a ON a.Id = e.IdAtor;
