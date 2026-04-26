# Desafio Neo4j - Sistema de Filmes e Atores

## Contexto do Projeto

Este projeto foi desenvolvido como parte de um desafio prático utilizando o banco de dados em grafos Neo4j.

O objetivo é representar uma base simples de filmes, atores, diretores e gêneros, mostrando como o modelo em grafo facilita a análise de relacionamentos entre entidades.

## Problema

Em bases relacionais tradicionais, consultas envolvendo muitos relacionamentos podem exigir várias junções entre tabelas.  
Com o Neo4j, é possível navegar diretamente pelas conexões entre os dados, facilitando perguntas como:

- Quais atores atuaram em determinado filme?
- Quais filmes pertencem a determinado gênero?
- Quais filmes podem ser recomendados com base em gêneros semelhantes?
- Quais atores trabalharam juntos?

## Modelo do Grafo

O projeto utiliza os seguintes nós:

- `Ator`
- `Filme`
- `Diretor`
- `Genero`

E os seguintes relacionamentos:

- `(:Ator)-[:ATUOU_EM]->(:Filme)`
- `(:Diretor)-[:DIRIGIU]->(:Filme)`
- `(:Filme)-[:PERTENCE_AO_GENERO]->(:Genero)`

## Como executar o projeto

1. Acesse o Neo4j Browser.
2. Copie e execute o conteúdo do arquivo `dados.cypher`.
3. Depois, execute as consultas disponíveis no arquivo `queries.cypher`.
4. Visualize os resultados em formato de grafo ou tabela.

## Consultas Criadas

### 1. Listar todos os filmes e seus atores

```cypher
MATCH (a:Ator)-[:ATUOU_EM]->(f:Filme)
RETURN f.titulo AS Filme, collect(a.nome) AS Atores;
