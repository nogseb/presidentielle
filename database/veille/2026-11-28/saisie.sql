-- =====================================================================
-- Repères 2027 · veille du 2026-11-22 au 2026-11-28 · saisie (état a_valider)
-- Préparée le 3 décembre 2026 (Claude) : veille indépendante consolidée avec
-- la veille S48 clôturée par ChatGPT le 30 novembre (rapport, section 7).
-- Importée par le workflow « Importer une veille » (étape saisie) ou dans
-- phpMyAdmin. Rien n'est publié tant que validation.sql n'est pas exécuté.
-- Réimportable : sources, digest et sondage ne sont pas dupliqués ; les faits
-- non validés de la semaine sont remplacés.
-- =====================================================================

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- Sources (rapport, section 8). La notice Toluna Harris Interactive
-- (fait 5) est déjà en base depuis la veille du 15 au 21 novembre.
-- ---------------------------------------------------------------------
INSERT IGNORE INTO source (cle, url, titre, editeur, libelle_court, date_publication, niveau, consultee_le) VALUES
('lcp-2026-11-23-generations', 'https://lcp.fr/actualites/presidentielle-generations-officialise-son-soutien-a-jean-luc-melenchon-445502', 'Présidentielle: Génération.s officialise son soutien à Jean-Luc Mélenchon', 'LCP', 'LCP', '2026-11-23', 3, '2026-12-03'),
('lalibre-2026-11-24-primaire', 'https://www.lalibre.be/international/europe/elections-france/2026/11/24/presidentielle-francaise-pourquoi-lorganisation-dune-primaire-de-la-droite-et-du-centre-est-au-point-mort-P5X4EPUEL5HWLJJSPSZNHS2R2U/', 'Présidentielle française : pourquoi l''organisation d''une primaire de la droite et du centre est au point mort ?', 'La Libre Belgique', 'La Libre', '2026-11-24', 3, '2026-12-03'),
('lcp-2026-11-27-le-pen-outre-mer', 'https://lcp.fr/actualites/pouvoir-d-achat-securite-aller-retour-dans-l-hexagone-ce-que-promet-marine-le-pen-aux', 'Pouvoir d''achat, sécurité, aller-retour dans l''Hexagone: Ce que promet Marine Le Pen aux outre-mer pour 2027', 'LCP', 'LCP', '2026-11-27', 3, '2026-12-03'),
('publicsenat-2026-11-27-cese', 'https://www.publicsenat.fr/actualites/politique/reconcilier-des-normes-budgetaires-et-des-aspirations-populaires-ouverture-dune-convention-citoyenne-sur-les-finances-publiques', '« Réconcilier des normes budgétaires et des aspirations populaires » : Ouverture d''une convention citoyenne sur les finances publiques', 'Public Sénat', 'Public Sénat', '2026-11-27', 3, '2026-12-03'),
('moneyvox-2026-11-27-cese', 'https://www.moneyvox.fr/impot/actualites/111463/158-citoyens-tires-au-sort-7-week-ends-de-reflexion-ce-quil-faut-savoir-sur-convention-citoyenne-sur-les-finances-publiques', '158 citoyens tirés au sort, 7 week-ends de réflexion... Ce qu''il faut savoir sur convention citoyenne sur les finances publiques', 'MoneyVox avec AFP', 'MoneyVox', '2026-11-27', 3, '2026-12-03'),
('ifop-2026-12-01-barometre', 'https://www.ifopgroup.com/wp-content/uploads/2026/12/122961-resultats-ensemble.pdf', 'Baromètre de l''élection présidentielle - vague 8', 'Ifop', 'Ifop', '2026-12-01', 4, '2026-12-03');

-- ---------------------------------------------------------------------
-- Digest du 22 au 28 novembre 2026, non publié (rapport, section 2)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO digest (debut, fin, publie) VALUES ('2026-11-22', '2026-11-28', 0);
SET @dg := (SELECT id FROM digest WHERE debut = '2026-11-22');
DELETE FROM evenement WHERE digest_id = @dg AND etat <> 'valide';
SET @deja := (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide');

-- Ordre d'affichage : date décroissante ; à date égale, le dernier fait inséré s'affiche en premier.
-- Les faits sont donc insérés du dernier au premier de l'ordre voulu (rapport, section 2).
-- Axe et portée : règle par défaut du type pour les cinq faits.

-- Fait 5 (23 nov.) : enquête Toluna Harris Interactive, vague 10
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-23', 'sondage', 4, 'signal', 'Toluna Harris Interactive publie pour M6, RTL et L''Express une enquête (terrain des 18 et 19 novembre) : Marine Le Pen à 30-31 %, Jean-Luc Mélenchon à 18-19 % et David Lisnard à 11-12 % selon les hypothèses.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e5 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e5, id, 1 FROM source WHERE cle = 'commission-sondages-2026-11-23-toluna' AND @e5 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e5, id FROM candidat WHERE slug IN ('le-pen', 'melenchon', 'lisnard') AND @e5 IS NOT NULL;

-- Fait 4 (23 nov.) : report de la deuxième réunion sur une primaire de la droite et du centre
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-23', 'primaire', 1, 'signal', 'La deuxième réunion des équipes de Gabriel Attal, Bruno Retailleau et David Lisnard sur une primaire de la droite et du centre, prévue le jeudi 26 novembre, est reportée ; Gérard Larcher cherche à réunir les candidats.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e4 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 1 FROM source WHERE cle = 'lalibre-2026-11-24-primaire' AND @e4 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e4, id FROM candidat WHERE slug IN ('attal', 'retailleau', 'lisnard') AND @e4 IS NOT NULL;

-- Fait 3 (23 nov.) : ralliement de Génération.s à Jean-Luc Mélenchon
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-23', 'ralliement', 1, 'course', 'Génération.s officialise son soutien à Jean-Luc Mélenchon après un vote de ses adhérents approuvé à 85 % et conclut avec La France insoumise un accord de majorité législative qui lui réserve douze circonscriptions.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e3 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e3, id, 1 FROM source WHERE cle = 'lcp-2026-11-23-generations' AND @e3 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e3, id FROM candidat WHERE slug IN ('melenchon') AND @e3 IS NOT NULL;

-- Fait 2 (27 nov.) : ouverture de la convention citoyenne du CESE sur les finances publiques
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-27', 'societe_civile', 8, 'signal', 'Le CESE ouvre une convention citoyenne sur les finances publiques : 158 citoyens tirés au sort, sept week-ends de travaux et des conclusions attendues le 21 mars 2027, « en pleine campagne présidentielle », destinées au prochain gouvernement et au Parlement.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e2 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 1 FROM source WHERE cle = 'publicsenat-2026-11-27-cese' AND @e2 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 2 FROM source WHERE cle = 'moneyvox-2026-11-27-cese' AND @e2 IS NOT NULL;

-- Fait 1 (27 nov.) : projet de Marine Le Pen pour les outre-mer
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-27', 'programme', 3, 'engagement', 'Marine Le Pen présente son projet pour les outre-mer, dont une loi de programmation sur douze ans « afin de bâtir l''autonomie économique », un aller-retour annuel à prix plafonné vers l''Hexagone pour chaque habitant et la fin du droit du sol à Mayotte et en Guyane.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e1 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 1 FROM source WHERE cle = 'lcp-2026-11-27-le-pen-outre-mer' AND @e1 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e1, id FROM candidat WHERE slug IN ('le-pen') AND @e1 IS NOT NULL;

-- ---------------------------------------------------------------------
-- Sondage Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, baromètre
-- vague 8, terrain du 27 au 30 novembre 2026, publié le 1er décembre
-- (rapport, section 3.4). Résultats lus sur le rapport de l'institut ;
-- colonnes réattribuées par les totaux à 100 de chaque hypothèse.
-- Devient l'enquête de référence une fois validé. Karim Bouamrane, testé
-- dans la seule hypothèse 1 sans score lisible et retiré le 3 décembre,
-- n'est pas saisi.
-- ---------------------------------------------------------------------
INSERT INTO sondage (institut, commanditaires, terrain_debut, terrain_fin, echantillon, population, methode, tour, lecture, note, source_id, etat)
SELECT 'Ifop-Fiducial', 'LCI, Le Figaro et Sud Radio', '2026-11-27', '2026-11-30', 1694,
       'personnes inscrites sur les listes électorales, extraites d''un échantillon de 1 820 personnes représentatif de la population âgée de 18 ans et plus',
       'Questionnaire auto-administré en ligne, méthode des quotas', 1,
       'Chaque barre va du score le plus bas au plus haut obtenu selon les sept hypothèses de candidatures testées. Ce n''est pas une marge d''erreur.',
       'Sept hypothèses : offre élargie, quatre candidats de la droite et du centre, Édouard Philippe et David Lisnard, puis chacun des quatre en candidat unique. Natacha Polony et Teddy Riner testés dans la première seulement, Marine Tondelier et Dominique de Villepin dans les trois premières.',
       (SELECT id FROM source WHERE cle = 'ifop-2026-12-01-barometre'), 'a_valider'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-11-30');

SET @sd := (SELECT id FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-11-30' ORDER BY id LIMIT 1);
INSERT IGNORE INTO sondage_resultat (sondage_id, candidat_id, valeur_min, valeur_max)
SELECT @sd, id, 0.5, 1.5 FROM candidat WHERE slug = 'arthaud'
UNION ALL SELECT @sd, id, 17.0, 21.0 FROM candidat WHERE slug = 'melenchon'
UNION ALL SELECT @sd, id, 1.5, 3.5 FROM candidat WHERE slug = 'roussel'
UNION ALL SELECT @sd, id, 2.0, 2.5 FROM candidat WHERE slug = 'tondelier'
UNION ALL SELECT @sd, id, 8.0, 17.0 FROM candidat WHERE slug = 'glucksmann'
UNION ALL SELECT @sd, id, 3.0, 13.0 FROM candidat WHERE slug = 'attal'
UNION ALL SELECT @sd, id, 8.0, 19.0 FROM candidat WHERE slug = 'philippe'
UNION ALL SELECT @sd, id, 2.0, 2.0 FROM candidat WHERE slug = 'villepin'
UNION ALL SELECT @sd, id, 3.0, 13.0 FROM candidat WHERE slug = 'retailleau'
UNION ALL SELECT @sd, id, 15.0, 22.0 FROM candidat WHERE slug = 'lisnard'
UNION ALL SELECT @sd, id, 1.5, 3.5 FROM candidat WHERE slug = 'dupont-aignan'
UNION ALL SELECT @sd, id, 34.0, 39.0 FROM candidat WHERE slug = 'le-pen'
UNION ALL SELECT @sd, id, 2.0, 4.5 FROM candidat WHERE slug = 'zemmour'
UNION ALL SELECT @sd, id, 1.0, 1.0 FROM candidat WHERE slug = 'polony'
UNION ALL SELECT @sd, id, 1.5, 1.5 FROM candidat WHERE slug = 'riner';

-- Contrôle : 6 sources de la veille, 5 faits, 15 résultats de sondage
SELECT
  (SELECT COUNT(*) FROM source WHERE consultee_le = '2026-12-03') AS sources_veille,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg) AS faits_digest,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage;
