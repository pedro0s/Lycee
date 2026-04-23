-- Schema relationnel de base - Lycee360

CREATE TABLE classe (
    id_classe INT PRIMARY KEY,
    nom_classe VARCHAR(50) NOT NULL,
    niveau VARCHAR(30) NOT NULL,
    annee_scolaire VARCHAR(20) NOT NULL
);

CREATE TABLE eleve (
    id_eleve INT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    classe VARCHAR(50) NOT NULL
);

CREATE TABLE enseignant (
    id_enseignant INT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    specialite VARCHAR(80) NOT NULL
);

CREATE TABLE matiere (
    id_matiere INT PRIMARY KEY,
    libelle VARCHAR(80) NOT NULL,
    coefficient INT NOT NULL
);

CREATE TABLE evaluation (
    id_evaluation INT PRIMARY KEY,
    id_matiere INT NOT NULL,
    type_eval VARCHAR(40) NOT NULL,
    date_eval DATE NOT NULL,
    coefficient INT NOT NULL,
    FOREIGN KEY (id_matiere) REFERENCES matiere(id_matiere)
);

CREATE TABLE note (
    id_note INT PRIMARY KEY,
    id_eleve INT NOT NULL,
    id_evaluation INT NOT NULL,
    valeur DECIMAL(4,2) NOT NULL,
    appreciation VARCHAR(200),
    FOREIGN KEY (id_eleve) REFERENCES eleve(id_eleve),
    FOREIGN KEY (id_evaluation) REFERENCES evaluation(id_evaluation)
);

CREATE TABLE absence (
    id_absence INT PRIMARY KEY,
    id_eleve INT NOT NULL,
    date_absence DATE NOT NULL,
    creneau VARCHAR(30) NOT NULL,
    justifiee BOOLEAN NOT NULL,
    motif VARCHAR(200),
    FOREIGN KEY (id_eleve) REFERENCES eleve(id_eleve)
);

CREATE TABLE retard (
    id_retard INT PRIMARY KEY,
    id_eleve INT NOT NULL,
    date_retard DATE NOT NULL,
    duree_minutes INT NOT NULL,
    motif VARCHAR(200),
    FOREIGN KEY (id_eleve) REFERENCES eleve(id_eleve)
);

CREATE TABLE message (
    id_message INT PRIMARY KEY,
    id_expediteur INT NOT NULL,
    type_expediteur VARCHAR(30) NOT NULL,
    id_destinataire INT NOT NULL,
    type_destinataire VARCHAR(30) NOT NULL,
    contenu VARCHAR(500) NOT NULL,
    date_envoi TIMESTAMP NOT NULL,
    lu BOOLEAN NOT NULL
);

CREATE TABLE alerte_risque (
    id_alerte INT PRIMARY KEY,
    id_eleve INT NOT NULL,
    score_risque DECIMAL(5,2) NOT NULL,
    niveau_risque VARCHAR(20) NOT NULL,
    motifs VARCHAR(300) NOT NULL,
    action_recommandee VARCHAR(300) NOT NULL,
    statut_traitement VARCHAR(30) NOT NULL,
    FOREIGN KEY (id_eleve) REFERENCES eleve(id_eleve)
);

-- =========================
-- Donnees de demonstration
-- =========================

INSERT INTO classe (id_classe, nom_classe, niveau, annee_scolaire) VALUES
(1, '2eme Info 1', 'Secondaire', '2025-2026'),
(2, '1ere Science 2', 'Secondaire', '2025-2026'),
(3, '3eme Lettres 1', 'Secondaire', '2025-2026');

INSERT INTO eleve (id_eleve, nom, prenom, email, classe) VALUES
(1, 'Ben Salah', 'Amira', 'amira@lycee.tn', '2eme Info 1'),
(2, 'Trabelsi', 'Youssef', 'youssef@lycee.tn', '1ere Science 2'),
(3, 'Mansouri', 'Aya', 'aya@lycee.tn', '3eme Lettres 1');

INSERT INTO enseignant (id_enseignant, nom, prenom, email, specialite) VALUES
(1, 'Hatem', 'Karim', 'hatem.karim@lycee.tn', 'Informatique'),
(2, 'Sarra', 'Ben Amor', 'sarra.benamor@lycee.tn', 'Maths'),
(3, 'Fatma', 'Gharbi', 'fatma.gharbi@lycee.tn', 'Francais');

INSERT INTO matiere (id_matiere, libelle, coefficient) VALUES
(1, 'Algorithmique', 2),
(2, 'Mathematiques', 3),
(3, 'Francais', 2);

INSERT INTO evaluation (id_evaluation, id_matiere, type_eval, date_eval, coefficient) VALUES
(1, 1, 'Controle', '2026-04-10', 1),
(2, 2, 'Devoir surveille', '2026-04-15', 2),
(3, 3, 'Oral', '2026-04-18', 1);

INSERT INTO note (id_note, id_eleve, id_evaluation, valeur, appreciation) VALUES
(1, 1, 1, 14.50, 'Bon travail, continue ainsi.'),
(2, 2, 2, 8.25, 'Resultat insuffisant, renforcer les bases.'),
(3, 3, 3, 12.00, 'Participation correcte.');

INSERT INTO absence (id_absence, id_eleve, date_absence, creneau, justifiee, motif) VALUES
(1, 1, '2026-04-03', '08:00-10:00', TRUE, 'Rendez-vous medical'),
(2, 2, '2026-04-08', '10:00-12:00', FALSE, 'Non renseigne'),
(3, 2, '2026-04-16', '14:00-16:00', FALSE, 'Non renseigne');

INSERT INTO retard (id_retard, id_eleve, date_retard, duree_minutes, motif) VALUES
(1, 1, '2026-04-04', 12, 'Transport'),
(2, 2, '2026-04-09', 20, 'Transport'),
(3, 2, '2026-04-17', 18, 'Retard au retour de pause');

INSERT INTO message (
    id_message, id_expediteur, type_expediteur, id_destinataire,
    type_destinataire, contenu, date_envoi, lu
) VALUES
(1, 1, 'enseignant', 101, 'parent', 'Bonjour, je souhaite un suivi pour Amira.', '2026-04-20 09:00:00', TRUE),
(2, 102, 'parent', 2, 'enseignant', 'Je voudrais comprendre la baisse des notes de Youssef.', '2026-04-21 17:30:00', TRUE),
(3, 2, 'enseignant', 102, 'parent', 'Un plan de soutien est propose des la semaine prochaine.', '2026-04-21 18:10:00', FALSE);

INSERT INTO alerte_risque (
    id_alerte, id_eleve, score_risque, niveau_risque, motifs, action_recommandee, statut_traitement
) VALUES
(1, 2, 44.80, 'Moyen', 'Absences non justifiees et moyenne en baisse', 'Entretien eleve + suivi hebdomadaire', 'A traiter'),
(2, 1, 42.00, 'Moyen', 'Absences ponctuelles et baisse de moyenne', 'Entretien avec conseiller pedagogique', 'En cours');
