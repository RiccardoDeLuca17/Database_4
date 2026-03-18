CREATE 
  // 1. Creazione dei nodi utente
  (anna:Utente {nome: 'Anna'}),
  (luca:Utente {nome: 'Luca'}),
  (marco:Utente {nome: 'Marco'}),
  (giulia:Utente {nome: 'Giulia'}),
  (elena:Utente {nome: 'Elena'}),
  
  // 2. Creazione delle relazioni
  (anna)-[:SEGUE]->(luca),
  (anna)-[:SEGUE]->(marco),
  
  (marco)-[:SEGUE]->(anna),
  
  (giulia)-[:SEGUE]->(anna),
  (giulia)-[:SEGUE]->(luca),
  (giulia)-[:SEGUE]->(marco),
  (giulia)-[:SEGUE]->(elena)
  
  // Elena e Luca non seguono nessuno, quindi non inseriamo archi uscenti per loro

MATCH (follower:Utente)-[:SEGUE]->(u:Utente)
WITH u, count(follower) AS numero_follower
WHERE numero_follower > 1
RETURN u.nome AS Utente, numero_follower AS Follower
ORDER BY numero_follower DESC

MATCH (follower:Utente)-[:SEGUE]->(u:Utente)
WITH u, count(follower) AS numero_follower
WHERE numero_follower > 1
RETURN u.nome AS Utente, numero_follower AS Follower
ORDER BY numero_follower DESC




CREATE 
  // Creazione dei nodi
  (alice:Persona {nome: 'Alice'}),
  (bob:Persona {nome: 'Bob'}),
  (carol:Persona {nome: 'Carol'}),
  (dan:Persona {nome: 'Dan'}),
  
  // Amicizia Alice <-> Bob
  (alice)-[:AMICO_DI]->(bob),
  (bob)-[:AMICO_DI]->(alice),
  
  // Amicizia Alice <-> Carol
  (alice)-[:AMICO_DI]->(carol),
  (carol)-[:AMICO_DI]->(alice),
  
  // Amicizia Bob <-> Dan
  (bob)-[:AMICO_DI]->(dan),
  (dan)-[:AMICO_DI]->(bob)

  MATCH (p1:Persona)-[:AMICO_DI]->(p2:Persona)
// Filtra tenendo solo la coppia in ordine alfabetico per evitare i duplicati
WHERE p1.nome < p2.nome 
RETURN p1.nome AS Amico_1, p2.nome AS Amico_2


CREATE
  (mario:Persona {nome: "Mario", ruolo: "paziente zero"}),
  (luca:Persona {nome: "Luca", ruolo: "impiegato"}),
  (sara:Persona {nome: "Sara", ruolo: "impiegato"}),
  (anna:Persona {nome: "Anna", ruolo: "manager"}),
  (paolo:Persona {nome: "Paolo", ruolo: "impiegato"}),
  (giulia:Persona {nome: "Giulia", ruolo: "manager"}),
  (marco:Persona {nome: "Marco", ruolo: "esterno"}),

  (mario)-[:HA_CONTAGIATO]->(luca),
  (mario)-[:HA_CONTAGIATO]->(sara),
  (luca)-[:HA_CONTAGIATO]->(anna),
  (sara)-[:HA_CONTAGIATO]->(paolo),
  (anna)-[:HA_CONTAGIATO]->(giulia),
  (paolo)-[:HA_CONTAGIATO]->(marco)

MATCH (follower:Utente)-[:SEGUE]->(u:Utente)
WITH u, count(follower) AS numero_follower
WHERE numero_follower > 1
RETURN u.nome AS Utente, numero_follower AS Follower
ORDER BY numero_follower DESC

MATCH (u:Utente)
WHERE NOT (u)-[:SEGUE]->(:Utente)
RETURN u.nome AS Utenti_Senza_Seguiti