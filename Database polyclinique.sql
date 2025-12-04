-- Database: polyclinique_DB_query

--DROP DATABASE IF EXISTS "polyclinique_DB_query";

--CREATE DATABASE "polyclinique_DB_query"
    -- WITH
    -- OWNER = postgres
    -- ENCODING = 'UTF8'
    -- LC_COLLATE = 'en_US.UTF-8'
    -- LC_CTYPE = 'en_US.UTF-8'
    -- LOCALE_PROVIDER = 'libc'
    -- TABLESPACE = pg_default
    -- CONNECTION LIMIT = -1
    -- IS_TEMPLATE = False; 


CREATE TABLE IF NOT EXISTS medecins (
	id int NOT NULL,
	nom VARCHAR(150) NOT NULL, 
	prenom VARCHAR(100) NOT NULL, 
	num_telephone int NOT NULL, 
	primary key (id)
);

CREATE TABLE IF NOT EXISTS medecins_specialistes (
	id int NOT NULL,
	nom VARCHAR(150) NOT NULL, 
	prenom VARCHAR(100) NOT NULL, 
	primary key (id)
);

	
CREATE TABLE IF NOT EXISTS adresses (
	id bigint NOT NULL,
	rue VARCHAR(200) NOT NULL,
	numero INT NOT NULL,
	ville VARCHAR(100) NOT NULL,
	npa INT NOT NULL,
	canton VARCHAR(50) NOT NULL,
	complement_adresse VARCHAR(100),
	PRIMARY KEY (id) 
);

CREATE TABLE IF NOT EXISTS polycliniques (
	id int NOT NULL,
	nom VARCHAR(150) NOT NULL, 
	localite VARCHAR(50) NOT NULL,
	num_telephone int NOT NULL, 
	id_adresse bigint NOT NULL, 
	primary key (id),
	CONSTRAINT FK_adresse_polyclinique FOREIGN KEY (id_adresse)
	REFERENCES adresses(id)
);
CREATE TABLE IF NOT EXISTS competences (
	id int NOT NULL,
	nom VARCHAR(100) NOT NULL, 
	PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS patients (
	id bigint NOT NULL,
	nom VARCHAR(150) NOT NULL, 
	num_telephone int NOT NULL, 
	id_medecin int NOT NULL,
	id_medecin_specialiste int NOT NULL, 
	PRIMARY KEY (id), 
	CONSTRAINT FK_medecin_patient FOREIGN KEY (id_medecin) 
	REFERENCES medecins(id),
	CONSTRAINT FK_medecin_specialite_patient FOREIGN KEY (id_medecin_specialiste)
	REFERENCES medecins_specialistes(id)
);

CREATE TABLE IF NOT EXISTS consultations (
	id bigint NOT NULL,
	id_polyclinique int NOT NULL,
	id_medecin_specialiste int NOT NULL,
	id_patient bigint NOT NULL,
	PRIMARY KEY (id),
	CONSTRAINT FK_polyclinique_consultation FOREIGN KEY (id_polyclinique)
	REFERENCES polycliniques(id),
	CONSTRAINT FK_medecin_specialite_consultation FOREIGN KEY (id_medecin_specialiste) 
	REFERENCES medecins_specialistes(id),
	CONSTRAINT FK_patient_consultation FOREIGN KEY (id_patient)
	REFERENCES patients(id)
);          


CREATE TABLE IF NOT EXISTS medecins_polycliniques (
	id int NOT NULL,
	id_medecin int NOT NULL,
	id_polyclinique int NOT NULL,
	CONSTRAINT FK_medecin_medecin_polyclinique FOREIGN KEY (id_medecin)
	REFERENCES medecins(id),
	CONSTRAINT FK_polyclinique_medecin_polyclinique FOREIGN KEY (id_polyclinique) 
	REFERENCES polycliniques(id)
);


CREATE TABLE IF NOT EXISTS medecins_specialistes_polycliniques (
	id int NOT NULL,
	id_medecin_specialiste int NOT NULL, 
	id_polyclinique int NOT NULL,
	CONSTRAINT FK_medecin_specialiste_medecin_specialiste_polyclinique FOREIGN KEY (id_medecin_specialiste) 
	REFERENCES medecins_specialistes(id),
	CONSTRAINT FK_ FOREIGN KEY (id_polyclinique) 
	REFERENCES polycliniques(id)
);


CREATE TABLE IF NOT EXISTS medecins_consultations (
	id int NOT NULL,
	id_medecin int NOT NULL,
	id_consultation int NOT NULL,
	CONSTRAINT FK_medecin_medecin_consultation FOREIGN KEY (id_medecin) 
	REFERENCES medecins(id),
	CONSTRAINT FK_consultation_medecin_consultation FOREIGN KEY (id_consultation)
	REFERENCES consultations(id)
	);
	
CREATE TABLE IF NOT EXISTS patients_adresses (
	id bigint NOT NULL,
	id_patient bigint NOT NULL,
	id_adresse bigint NOT NULL, 
	CONSTRAINT FK_patient_patient_adresse FOREIGN KEY (id_patient) 
	REFERENCES patients(id),
	CONSTRAINT FK_adresse_patient_adresse FOREIGN KEY (id_adresse) 
	REFERENCES adresses(id)
	
	);
	
CREATE TABLE IF NOT EXISTS competences_medecins_specialistes (
	id int NOT NULL,
	id_competence int NOT NULL, 
	id_medecin_specialiste int NOT NULL,
	CONSTRAINT FK_competence_competence_medecin_specialiste FOREIGN KEY (id_competence)
	REFERENCES competences(id),
	CONSTRAINT FK_medecin_specialite_competence_medecin_specialiste FOREIGN KEY (id_medecin_specialiste)
	REFERENCES medecins_specialistes(id)
);


