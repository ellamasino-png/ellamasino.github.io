/* //////////////////////////////////////////////////////////////////////// */
/* PART 3 - QUERIES                                                         */
/* //////////////////////////////////////////////////////////////////////// */

/* ------------------------------------------------------------------ */
/* Q1: Celtics teammates of Jayson Tatum (exclude Tatum)               */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Boston Celtics"})
WHERE p.name <> "Jayson Tatum"
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Boston Celtics"})
WHERE p.name <> "Jayson Tatum"
RETURN p.name AS TeammateName;

/* ------------------------------------------------------------------ */
/* Q2: Guards on Celtics OR Nuggets with salary >= 20000000            */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.position = "Guard"
AND (t.name = "Boston Celtics" OR t.name = "Denver Nuggets")
AND p.salary >= 20000000
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.position = "Guard"
AND (t.name = "Boston Celtics" OR t.name = "Denver Nuggets")
AND p.salary >= 20000000
RETURN p.name AS PlayerName;

/* ------------------------------------------------------------------ */
/* Q3: Forwards on Mavericks OR Thunder with height >= 1.95            */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.position = "Forward"
AND (t.name = "Dallas Mavericks" OR t.name = "Oklahoma City Thunder")
AND p.height >= 1.95
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.position = "Forward"
AND (t.name = "Dallas Mavericks" OR t.name = "Oklahoma City Thunder")
AND p.height >= 1.95
RETURN p.name AS PlayerName;

/* ------------------------------------------------------------------ */
/* Q4: Not a Guard                                                      */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)
WHERE p.position <> "Guard"
RETURN p;

/* Return (one column) */
MATCH (p:PLAYER)
WHERE p.position <> "Guard"
RETURN p.name AS PlayerName;

/* ------------------------------------------------------------------ */
/* Q5: Teams with at least one high-salary player (>= 40000000)        */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.salary >= 40000000
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM)
WHERE p.salary >= 40000000
RETURN DISTINCT t.name AS TeamName;

/* ------------------------------------------------------------------ */
/* Q6: Phoenix Suns — number < 10 OR age > 30                          */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Phoenix Suns"})
WHERE p.number < 10 OR p.age > 30
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Phoenix Suns"})
WHERE p.number < 10 OR p.age > 30
RETURN p.name AS PlayerName;

/* ------------------------------------------------------------------ */
/* Q7: All coaches                                                      */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (c:COACH)-[:COACHES_FOR]->(t:TEAM)
RETURN c, t;

/* Return (one column) */
MATCH (c:COACH)-[:COACHES_FOR]->(t:TEAM)
RETURN c.name AS CoachName;

/* ------------------------------------------------------------------ */
/* Q8: Players coached by Michael Malone                               */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (c:COACH {name:"Michael Malone"})-[:COACHES_FOR]->(t:TEAM)<-[:PLAYS_FOR]-(p:PLAYER)
RETURN c, t, p;

/* Return (one column) */
MATCH (c:COACH {name:"Michael Malone"})-[:COACHES_FOR]->(t:TEAM)<-[:PLAYS_FOR]-(p:PLAYER)
RETURN p.name AS PlayerName;

/* ------------------------------------------------------------------ */
/* Q9: Celtics roster and count                                         */
/* ------------------------------------------------------------------ */

/* Show (graph) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Boston Celtics"})
RETURN p, t;

/* Return (one column) */
MATCH (p:PLAYER)-[:PLAYS_FOR]->(t:TEAM {name:"Boston Celtics"})
RETURN count(p) AS CelticsPlayers;

/* ------------------------------------------------------------------ */
/* Q10: Total relationships in the graph                                */
/* ------------------------------------------------------------------ */

/* Show (graph) — LIMIT used to keep result readable */
MATCH (n)-[r]->(m)
RETURN n, r, m LIMIT 25;

/* Return (one column) */
MATCH ()-[r]->()
RETURN count(r) AS NumberOfRelationships;
