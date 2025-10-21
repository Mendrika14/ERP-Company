CREATE SEQUENCE "public".demandeur_profil_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".note_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".note_test_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".offre_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".profil_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".question_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".questionnaire_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".reponse_test_id_seq START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE "public".utilisateur_id_seq START WITH 1 INCREMENT BY 1;

CREATE  TABLE "public".offre ( 
	id                   integer DEFAULT nextval('offre_id_seq'::regclass) NOT NULL  ,
	nom                  varchar(100)  NOT NULL  ,
	description          text    ,
	deadline             date DEFAULT CURRENT_DATE   ,
	nombre_candidat      integer DEFAULT 1 NOT NULL  ,
	CONSTRAINT pk_offre PRIMARY KEY ( id )
 );

CREATE  TABLE "public".profil ( 
	id                   integer DEFAULT nextval('profil_id_seq'::regclass) NOT NULL  ,
	label                varchar(50)  NOT NULL  ,
	CONSTRAINT pk_profil PRIMARY KEY ( id )
 );

CREATE  TABLE "public".questionnaire ( 
	id                   integer DEFAULT nextval('questionnaire_id_seq'::regclass) NOT NULL  ,
	question             varchar(100)  NOT NULL  ,
	reponse              varchar(1)    ,
	offre_id             integer  NOT NULL  ,
	CONSTRAINT pk_questionnaire PRIMARY KEY ( id )
 );

create view v_qcm_juste as select questionnaire.id,reponse_test.utilisateur_id,questionnaire.reponse,questionnaire.offre_id from questionnaire inner join offre on questionnaire.offre_id=offre.id inner join reponse_test.questionnaire_id=questionnaire.id;

CREATE  TABLE "public".utilisateur ( 
	id                   integer DEFAULT nextval('utilisateur_id_seq'::regclass) NOT NULL  ,
	email                varchar(100)  NOT NULL  ,
	mot_de_passe         varchar(15)  NOT NULL  ,
	"role"               varchar(50)  NOT NULL  ,
	CONSTRAINT pk_utulisateur PRIMARY KEY ( id )
 );

CREATE  TABLE "public".note ( 
	id                   integer DEFAULT nextval('note_id_seq'::regclass) NOT NULL  ,
	total                integer  NOT NULL  ,
	utilisateur_id       integer  NOT NULL  ,
	offre_id             integer  NOT NULL  ,
	CONSTRAINT pk_note PRIMARY KEY ( id )
 );

create view v_note as select note.total, note.utilisateur_id, utilisateur.email from note inner join utilisateur on note.utilisateur_id=utilisateur.id;  

CREATE  TABLE "public".note_test ( 
	id                   integer DEFAULT nextval('note_test_id_seq'::regclass) NOT NULL  ,
	offre_id             integer  NOT NULL  ,
	utilisateur_id       integer  NOT NULL  ,
	note                 integer DEFAULT 0 NOT NULL  ,
	CONSTRAINT pk_note_test PRIMARY KEY ( id )
 );

create view v_note_test as select note_test.offre_id,note_test.note,note_test.utilisateur_id,utilisateur.email from utilisateur inner join note_test on utilisateur.id=note_test.utilisateur_id

CREATE  TABLE "public".offre_profil ( 
	id                   integer DEFAULT nextval('question_id_seq'::regclass) NOT NULL  ,
	offre_id             integer    ,
	profil_id            integer  NOT NULL  ,
	coefficient          integer DEFAULT 0 NOT NULL  ,
	CONSTRAINT pk_question PRIMARY KEY ( id )
 );

CREATE  TABLE "public".reponse_test ( 
	id                   integer DEFAULT nextval('reponse_test_id_seq'::regclass) NOT NULL  ,
	utilisateur_id       integer  NOT NULL  ,
	reponse              varchar  NOT NULL  ,
	questionnaire_id     integer  NOT NULL  ,
	CONSTRAINT pk_reponse_test PRIMARY KEY ( id )
 );

 create view v_reponse_test as select reponse_test.utilisateur_id,reponse_test.reponse,reponse_test.questionnaire_id,questionnaire.offre_id,questionnaire.question form questionnaire inner join reponse_test

CREATE  TABLE "public".demandeur_profil ( 
	id                   integer DEFAULT nextval('demandeur_profil_id_seq'::regclass) NOT NULL  ,
	demandeur_id         integer  NOT NULL  ,
	offre_profil_id      integer  NOT NULL  ,
	valeur               varchar  NOT NULL  ,
	CONSTRAINT pk_demandeur_profil PRIMARY KEY ( id )
 );




ALTER TABLE "public".offre_profil ADD CONSTRAINT cns_offre_profil_note_positive CHECK ( (coefficient > 0) );

ALTER TABLE "public".demandeur_profil ADD CONSTRAINT fk_demandeur_profil FOREIGN KEY ( offre_profil_id ) REFERENCES "public".offre_profil( id );

ALTER TABLE "public".demandeur_profil ADD CONSTRAINT fk_demandeur_profil_demandeur FOREIGN KEY ( demandeur_id ) REFERENCES "public".utilisateur( id );

ALTER TABLE "public".note ADD CONSTRAINT fk_note_offre FOREIGN KEY ( offre_id ) REFERENCES "public".offre( id );

ALTER TABLE "public".note ADD CONSTRAINT fk_note_utilisateur FOREIGN KEY ( utilisateur_id ) REFERENCES "public".utilisateur( id ) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE "public".note_test ADD CONSTRAINT fk_note_test_offre FOREIGN KEY ( offre_id ) REFERENCES "public".offre( id );

ALTER TABLE "public".note_test ADD CONSTRAINT fk_note_test_utilisateur FOREIGN KEY ( utilisateur_id ) REFERENCES "public".utilisateur( id );

ALTER TABLE "public".offre_profil ADD CONSTRAINT fk_question_offre FOREIGN KEY ( offre_id ) REFERENCES "public".offre( id ) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE "public".offre_profil ADD CONSTRAINT fk_offre_profil FOREIGN KEY ( profil_id ) REFERENCES "public".profil( id ) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE "public".questionnaire ADD CONSTRAINT fk_questionnaire_offre FOREIGN KEY ( offre_id ) REFERENCES "public".offre( id ) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE "public".reponse_test ADD CONSTRAINT fk_reponse_test_questionnaire FOREIGN KEY ( questionnaire_id ) REFERENCES "public".questionnaire( id );

ALTER TABLE "public".reponse_test ADD CONSTRAINT fk_reponse_test_utilisateur FOREIGN KEY ( utilisateur_id ) REFERENCES "public".utilisateur( id ) ON DELETE CASCADE ON UPDATE CASCADE;

