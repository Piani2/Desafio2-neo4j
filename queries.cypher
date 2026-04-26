// 1. Listar todos os filmes e seus atores
MATCH (a:Ator)-[:ATUOU_EM]->(f:Filme)
RETURN f.titulo AS Filme, collect(a.nome) AS Atores;

// 2. Ver quais filmes pertencem ao gênero Ação
MATCH (f:Filme)-[:PERTENCE_AO_GENERO]->(g:Genero {nome: "Ação"})
RETURN f.titulo AS Filme, f.ano AS Ano;

// 3. Buscar filmes dirigidos por Christopher Nolan
MATCH (d:Diretor {nome: "Christopher Nolan"})-[:DIRIGIU]->(f:Filme)
RETURN d.nome AS Diretor, f.titulo AS Filme;

// 4. Recomendação simples: filmes do mesmo gênero que Matrix
MATCH (:Filme {titulo: "Matrix"})-[:PERTENCE_AO_GENERO]->(g:Genero)<-[:PERTENCE_AO_GENERO]-(recomendado:Filme)
WHERE recomendado.titulo <> "Matrix"
RETURN recomendado.titulo AS Filme_Recomendado, g.nome AS Genero;

// 5. Atores que trabalharam no mesmo filme
MATCH (a1:Ator)-[:ATUOU_EM]->(f:Filme)<-[:ATUOU_EM]-(a2:Ator)
WHERE a1.nome < a2.nome
RETURN f.titulo AS Filme, a1.nome AS Ator_1, a2.nome AS Ator_2;