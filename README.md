Analisando Dados de Redes Sociais com Consultas de Grafos

Este projeto foi desenvolvido como o desafio final do curso de Neo4j da plataforma DIO (Digital Innovation One). 
O objetivo é simular uma rede social para extrair inteligência de dados, como recomendações de amizade e métricas 
de influência, utilizando a linguagem de consulta Cypher.


🎯 Objetivo do Projeto
Demonstrar a aplicação prática de bancos de dados orientados a grafos para resolver problemas complexos de 
conectividade que seriam custosos em bancos relacionais (SQL) tradicionais.

🛠️ Tecnologias e Ferramentas
Banco de Dados: Neo4j (Graph Database) 
Linguagem de Consulta: Cypher 


Interface: Neo4j Desktop / Browser 
📂 Estrutura do Repositório
scripts/: Contém o arquivo queries.cypher com toda a lógica de criação e consulta.

assets/: Imagens e capturas de tela das visualizações geradas no Neo4j.
README.md: Documentação detalhada do projeto.

🔍 Detalhes da Implementação
1. Modelagem de Dados
O grafo é composto por nós do tipo Usuario com as propriedades: nome, idade e cidade. Os relacionamentos são do tipo 
SEGUE, representando uma conexão direcionada entre dois usuários.


2. Principais Queries Analisadas
No script fornecido, implementamos duas lógicas essenciais de redes sociais:
Sugestão de Amizade (Amigos de Amigos): Identifica pessoas que seus amigos seguem, mas que você ainda não segue. 
Isso é a base dos algoritmos de "Pessoas que você talvez conheça".

Ranking de Influência: Utiliza funções de agregação (count) para listar os usuários com o maior número de seguidores, 
ordenando-os do mais influente para o menos influente.

🚀 Como Executar este Projeto
1. Certifique-se de ter o Neo4j Desktop instalado e uma instância ativa.
2. Abra o Neo4j Browser.
3. Copie o conteúdo do arquivo scripts/queries.cypher e cole no terminal do Browser.
4. Execute a query clicando no ícone de Play (triângulo azul).
5. Para visualizar o grafo completo, digite: MATCH (n) RETURN n.
