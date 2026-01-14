-- EXPLAIN avant index
EXPLAIN
SELECT e.nom, COUNT(i.id)
FROM ETUDIANT e
JOIN INSCRIPTION i ON i.etudiant_id = e.id
GROUP BY e.id;

-- Création index
CREATE INDEX idx_etudiant_id
ON INSCRIPTION(etudiant_id);

-- EXPLAIN après index
EXPLAIN
SELECT e.nom, COUNT(i.id)
FROM ETUDIANT e
JOIN INSCRIPTION i ON i.etudiant_id = e.id
GROUP BY e.id;

-- Suppression index
DROP INDEX idx_etudiant_id ON INSCRIPTION;
