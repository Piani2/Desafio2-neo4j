CREATE
(a1:Ator {nome: "Keanu Reeves"}),
(a2:Ator {nome: "Laurence Fishburne"}),
(a3:Ator {nome: "Carrie-Anne Moss"}),
(a4:Ator {nome: "Leonardo DiCaprio"}),
(a5:Ator {nome: "Joseph Gordon-Levitt"}),

(d1:Diretor {nome: "Lana Wachowski"}),
(d2:Diretor {nome: "Lilly Wachowski"}),
(d3:Diretor {nome: "Christopher Nolan"}),

(f1:Filme {titulo: "Matrix", ano: 1999}),
(f2:Filme {titulo: "A Origem", ano: 2010}),
(f3:Filme {titulo: "John Wick", ano: 2014}),

(g1:Genero {nome: "Ficção Científica"}),
(g2:Genero {nome: "Ação"}),

(a1)-[:ATUOU_EM]->(f1),
(a2)-[:ATUOU_EM]->(f1),
(a3)-[:ATUOU_EM]->(f1),
(a4)-[:ATUOU_EM]->(f2),
(a5)-[:ATUOU_EM]->(f2),
(a1)-[:ATUOU_EM]->(f3),

(d1)-[:DIRIGIU]->(f1),
(d2)-[:DIRIGIU]->(f1),
(d3)-[:DIRIGIU]->(f2),

(f1)-[:PERTENCE_AO_GENERO]->(g1),
(f1)-[:PERTENCE_AO_GENERO]->(g2),
(f2)-[:PERTENCE_AO_GENERO]->(g1),
(f3)-[:PERTENCE_AO_GENERO]->(g2);