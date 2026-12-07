-- =====================================================================
-- Repères 2027 · veille du 2026-11-29 au 2026-12-05 · saisie (état a_valider)
-- Préparée le 7 décembre 2026 (Claude) : veille indépendante consolidée avec
-- la veille S49 déposée par ChatGPT le 7 décembre (rapport, section 7).
-- Période : convention en vigueur sur main, du dimanche au samedi.
-- Importée par le workflow « Importer une veille » (étape saisie) ou dans
-- phpMyAdmin. Rien n'est publié tant que validation.sql n'est pas exécuté.
-- Réimportable : sources, digest et sondage ne sont pas dupliqués ; les faits
-- non validés de la semaine sont remplacés.
-- =====================================================================

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- Sources (rapport, section 8). Le rapport Ifop du 1er décembre (fait 3)
-- est déjà en base depuis la veille du 22 au 28 novembre.
-- ---------------------------------------------------------------------
INSERT IGNORE INTO source (cle, url, titre, editeur, libelle_court, date_publication, niveau, consultee_le) VALUES
('lcp-2026-11-30-tondelier-accord', 'https://lcp.fr/actualites/presidentielle-2027-marine-tondelier-annonce-un-accord-avec-lfi-pour-faire-gagner-jean', 'Présidentielle 2027: Marine Tondelier annonce un accord avec LFI pour faire gagner Jean-Luc Mélenchon', 'LCP', 'LCP', '2026-11-30', 3, '2026-12-07'),
('lcp-2026-12-01-accord-contenu', 'https://lcp.fr/actualites/presidentielle-legislatives-ukraine-6e-republique-ce-que-contient-l-accord-entre-les', 'Présidentielle, législatives, Ukraine, 6e République: ce que contient l''accord entre les insoumis et les écologistes', 'LCP', 'LCP', '2026-12-01', 3, '2026-12-07'),
('publicsenat-2026-12-01-larcher', 'https://www.publicsenat.fr/actualites/politique/primaire-de-la-droite-les-divergences-demeurent-gerard-larcher-ne-parvient-pas-a-mettre-daccord-edouard-philippe-et-david-lisnard', 'Primaire de la droite : « Les divergences demeurent », Gérard Larcher ne parvient pas à mettre d’accord Édouard Philippe et David Lisnard', 'Public Sénat', 'Public Sénat', '2026-12-01', 3, '2026-12-07'),
('lcp-2026-12-01-larcher', 'https://lcp.fr/actualites/presidentielle-pourquoi-rien-n-a-avance-sur-le-mode-de-selection-d-un-candidat-de-la', 'Présidentielle: pourquoi rien n''a avancé sur le mode de sélection d''un candidat de la droite et du centre, lors du dîner autour de Gérard Larcher', 'LCP', 'LCP', '2026-12-01', 3, '2026-12-07'),
('lcp-2026-12-02-attal-programme', 'https://lcp.fr/actualites/jusqu-a-noel-pour-decider-gabriel-attal-fixe-une-echeance-pour-la-primaire-et-donne', '"Jusqu’à Noël pour décider": Gabriel Attal fixe une échéance pour la primaire et donne rendez-vous en janvier', 'LCP', 'LCP', '2026-12-02', 3, '2026-12-07'),
('lcp-2026-12-03-bouamrane', 'https://lcp.fr/actualites/presidentielle-2027-karim-bouamrane-le-maire-ps-de-saint-ouen-retire-sa-candidature-et', 'Présidentielle 2027: Karim Bouamrane, le maire PS de Saint-Ouen, retire sa candidature et soutient Raphaël Glucksmann', 'LCP', 'LCP', '2026-12-03', 3, '2026-12-07'),
('ipsos-2026-12-06-enquete-electorale-v4', 'https://www.ipsos.com/sites/default/files/ct/news/documents/2026-12/enquete-electorale-francaise-2026-vague-4-rapport-complet-web.pdf', 'Enquête électorale française - Décembre 2026 - Vague 4', 'Ipsos bva', 'Ipsos bva', '2026-12-06', 4, '2026-12-07');

-- ---------------------------------------------------------------------
-- Digest du 29 novembre au 5 décembre 2026, non publié (rapport, section 2)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO digest (debut, fin, publie) VALUES ('2026-11-29', '2026-12-05', 0);
SET @dg := (SELECT id FROM digest WHERE debut = '2026-11-29');
DELETE FROM evenement WHERE digest_id = @dg AND etat <> 'valide';
SET @deja := (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide');

-- Ordre d'affichage : date décroissante ; à date égale, le dernier fait inséré s'affiche en premier.
-- Les faits sont donc insérés du dernier au premier de l'ordre voulu (rapport, section 2).
-- Axe et portée : règle par défaut du type, sauf le fait 4 (ralliement en portée « signal »,
-- l'accord n'étant pas encore ratifié ; rapport, section 2).

-- Fait 5 (30 nov.) : dîner autour de Gérard Larcher, sans accord sur le départage
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-30', 'primaire', 1, 'signal', 'Le dîner réunissant Gabriel Attal, David Lisnard, Édouard Philippe et Bruno Retailleau autour de Gérard Larcher s''achève sans accord : les divergences « tant sur la méthode de départage que sur la faisabilité de débats préalables » demeurent.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e5 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e5, id, 1 FROM source WHERE cle = 'publicsenat-2026-12-01-larcher' AND @e5 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e5, id, 2 FROM source WHERE cle = 'lcp-2026-12-01-larcher' AND @e5 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e5, id FROM candidat WHERE slug IN ('attal', 'lisnard', 'philippe', 'retailleau') AND @e5 IS NOT NULL;

-- Fait 4 (30 nov.) : projet d'accord entre Les Écologistes et La France insoumise
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-11-30', 'ralliement', 1, 'signal', 'Marine Tondelier annonce un projet d''accord de « coalition gouvernementale, programmatique, législative » entre Les Écologistes et La France insoumise derrière Jean-Luc Mélenchon, soumis au vote des adhérents écologistes du 10 au 13 décembre.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e4 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 1 FROM source WHERE cle = 'lcp-2026-11-30-tondelier-accord' AND @e4 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 2 FROM source WHERE cle = 'lcp-2026-12-01-accord-contenu' AND @e4 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e4, id FROM candidat WHERE slug IN ('tondelier', 'melenchon') AND @e4 IS NOT NULL;

-- Fait 3 (1er déc.) : enquête Ifop-Fiducial, baromètre vague 8
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-01', 'sondage', 4, 'signal', 'Ifop-Fiducial publie pour LCI, Le Figaro et Sud Radio une enquête (terrain du 27 au 30 novembre) : Marine Le Pen à 34-39 %, Jean-Luc Mélenchon à 17-21 % et David Lisnard à 15-22 % selon les sept hypothèses.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e3 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e3, id, 1 FROM source WHERE cle = 'ifop-2026-12-01-barometre' AND @e3 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e3, id FROM candidat WHERE slug IN ('le-pen', 'melenchon', 'lisnard') AND @e3 IS NOT NULL;

-- Fait 2 (2 déc.) : livret programmatique de Gabriel Attal
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-02', 'programme', 3, 'engagement', 'Sous la formule « Prenons un temps d''avance », Gabriel Attal présente un livret programmatique de 70 pages réunissant 74 engagements, sans proposition nouvelle ; il en annonce d''autres et se donne jusqu''à Noël pour « décider d''un mode de départage » à droite et au centre.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e2 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 1 FROM source WHERE cle = 'lcp-2026-12-02-attal-programme' AND @e2 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e2, id FROM candidat WHERE slug IN ('attal') AND @e2 IS NOT NULL;

-- Fait 1 (3 déc.) : retrait de Karim Bouamrane, qui soutient Raphaël Glucksmann
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-03', 'retrait', 1, 'course', 'Karim Bouamrane, maire PS de Saint-Ouen et candidat depuis juin, retire sa candidature et soutient Raphaël Glucksmann, selon lui « le meilleur candidat pour incarner la social-démocratie ».', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e1 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 1 FROM source WHERE cle = 'lcp-2026-12-03-bouamrane' AND @e1 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e1, id FROM candidat WHERE slug IN ('bouamrane', 'glucksmann') AND @e1 IS NOT NULL;

-- ---------------------------------------------------------------------
-- Sondage Ipsos bva-CESI pour le CEVIPOF, la Fondation Jean-Jaurès,
-- l'Institut Montaigne et Le Monde : Enquête électorale française, vague 4,
-- terrain du 26 novembre au 3 décembre 2026, publiée le 6 décembre
-- (notice 10415 de la Commission des sondages ; rapport, section 3.2).
-- Résultats lus sur le rapport complet de l'institut, cinq hypothèses.
-- Devient l'enquête de référence une fois validé (terrain le plus récent).
-- ---------------------------------------------------------------------
INSERT INTO sondage (institut, commanditaires, terrain_debut, terrain_fin, echantillon, population, methode, tour, lecture, note, url_notice, source_id, etat)
SELECT 'Ipsos bva-CESI École d''ingénieurs', 'le CEVIPOF, la Fondation Jean-Jaurès, l''Institut Montaigne et Le Monde', '2026-11-26', '2026-12-03', 12490,
       'personnes inscrites sur les listes électorales',
       'Questionnaire auto-administré en ligne (Access Panel Online d''Ipsos), méthode des quotas', 1,
       'Chaque barre va du score le plus bas au plus haut obtenu selon les cinq hypothèses de candidatures testées. Ce n''est pas une marge d''erreur.',
       'Cinq hypothèses : quatre candidats de la droite et du centre, puis les paires Philippe-Lisnard, Attal-Lisnard, Philippe-Retailleau et Attal-Retailleau. Natacha Polony testée dans la première seulement.',
       'https://www.commission-des-sondages.fr/medias/fichiers/open/2444',
       (SELECT id FROM source WHERE cle = 'ipsos-2026-12-06-enquete-electorale-v4'), 'a_valider'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sondage WHERE institut LIKE 'Ipsos%' AND terrain_fin = '2026-12-03');

SET @sd := (SELECT id FROM sondage WHERE institut LIKE 'Ipsos%' AND terrain_fin = '2026-12-03' ORDER BY id LIMIT 1);
INSERT IGNORE INTO sondage_resultat (sondage_id, candidat_id, valeur_min, valeur_max)
SELECT @sd, id, 0.5, 0.5 FROM candidat WHERE slug = 'arthaud'
UNION ALL SELECT @sd, id, 17.5, 17.5 FROM candidat WHERE slug = 'melenchon'
UNION ALL SELECT @sd, id, 2.0, 2.0 FROM candidat WHERE slug = 'roussel'
UNION ALL SELECT @sd, id, 2.5, 3.0 FROM candidat WHERE slug = 'tondelier'
UNION ALL SELECT @sd, id, 11.0, 14.0 FROM candidat WHERE slug = 'glucksmann'
UNION ALL SELECT @sd, id, 3.0, 7.5 FROM candidat WHERE slug = 'attal'
UNION ALL SELECT @sd, id, 7.5, 12.0 FROM candidat WHERE slug = 'philippe'
UNION ALL SELECT @sd, id, 2.5, 4.0 FROM candidat WHERE slug = 'villepin'
UNION ALL SELECT @sd, id, 3.0, 9.0 FROM candidat WHERE slug = 'retailleau'
UNION ALL SELECT @sd, id, 13.5, 17.0 FROM candidat WHERE slug = 'lisnard'
UNION ALL SELECT @sd, id, 2.0, 2.0 FROM candidat WHERE slug = 'dupont-aignan'
UNION ALL SELECT @sd, id, 29.5, 34.0 FROM candidat WHERE slug = 'le-pen'
UNION ALL SELECT @sd, id, 3.0, 3.5 FROM candidat WHERE slug = 'zemmour'
UNION ALL SELECT @sd, id, 1.0, 1.0 FROM candidat WHERE slug = 'polony'
UNION ALL SELECT @sd, id, 1.5, 3.0 FROM candidat WHERE slug = 'riner';

-- Contrôle : 7 sources de la veille, 5 faits, 15 résultats de sondage
SELECT
  (SELECT COUNT(*) FROM source WHERE consultee_le = '2026-12-07') AS sources_veille,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg) AS faits_digest,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage;
