/* //////////////////////////////////////////////////////////////////////// */
/* PART 2 - MISSING PLAYS_FOR RELATIONSHIPS WITH SALARY ON THE RELATIONSHIP */
/* //////////////////////////////////////////////////////////////////////// */

/* Connection 1: Jrue Holiday -> Boston Celtics */
MATCH (p:PLAYER {name:"Jrue Holiday"}), (t:TEAM {name:"Boston Celtics"})
MERGE (p)-[r:PLAYS_FOR]->(t)
SET r.salary = 24000000;

/* Connection 2: Aaron Gordon -> Denver Nuggets */
MATCH (p:PLAYER {name:"Aaron Gordon"}), (t:TEAM {name:"Denver Nuggets"})
MERGE (p)-[r:PLAYS_FOR]->(t)
SET r.salary = 22000000;

/* Connection 3: Jalen Williams -> Oklahoma City Thunder */
MATCH (p:PLAYER {name:"Jalen Williams"}), (t:TEAM {name:"Oklahoma City Thunder"})
MERGE (p)-[r:PLAYS_FOR]->(t)
SET r.salary = 12000000;

/* Connection 4: P.J. Washington -> Dallas Mavericks */
MATCH (p:PLAYER {name:"P.J. Washington"}), (t:TEAM {name:"Dallas Mavericks"})
MERGE (p)-[r:PLAYS_FOR]->(t)
SET r.salary = 16000000;

/* Connection 5: Bradley Beal -> Phoenix Suns */
MATCH (p:PLAYER {name:"Bradley Beal"}), (t:TEAM {name:"Phoenix Suns"})
MERGE (p)-[r:PLAYS_FOR]->(t)
SET r.salary = 46000000;
