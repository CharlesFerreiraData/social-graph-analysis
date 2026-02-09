// 1. Limpar o Banco
MATCH (n) DETACH DELETE n;

// 2. Criar Usuários
CREATE (u1:Usuario {nome: 'Alice', idade: 25, cidade: 'São Paulo'})
CREATE (u2:Usuario {nome: 'Bruno', idade: 30, cidade: 'Rio de Janeiro'})
CREATE (u3:Usuario {nome: 'Carla', idade: 22, cidade: 'Belo Horizonte'})
CREATE (u4:Usuario {nome: 'Diego', idade: 28, cidade: 'São Paulo'});

// 3. Criar Relacionamentos de Seguidores
MATCH (a:Usuario {nome: 'Alice'}), (b:Usuario {nome: 'Bruno'}) CREATE (a)-[:SEGUE {desde: 2023}]->(b);
MATCH (b:Usuario {nome: 'Bruno'}), (c:Usuario {nome: 'Carla'}) CREATE (b)-[:SEGUE]->(c);
MATCH (c:Usuario {nome: 'Carla'}), (a:Usuario {nome: 'Alice'}) CREATE (c)-[:SEGUE]->(a);
MATCH (d:Usuario {nome: 'Diego'}), (b:Usuario {nome: 'Bruno'}) CREATE (d)-[:SEGUE]->(b);

MATCH (a:Usuario {nome: 'Alice'})-[:SEGUE]->()-[:SEGUE]->(sugestao)
WHERE NOT (a)-[:SEGUE]->(sugestao) AND a <> sugestao
RETURN sugestao.nome AS Recomendacao;

MATCH (u:Usuario)<-[:SEGUE]-()
RETURN u.nome, count(*) AS seguidores
ORDER BY seguidores DESC;