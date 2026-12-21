-- =====================================================================
-- Repères 2027 · veille S50, du lundi 2026-12-07 au dimanche 2026-12-13
-- Saisie (état a_valider). Préparée le 21 décembre 2026 (Claude) : veille
-- indépendante consolidée avec la veille S50 de ChatGPT (rapport, section 7).
-- Période : semaine ISO (lundi-dimanche), retenue par Sébastien Noguès en
-- décembre 2026. Le dimanche 6 décembre est traité dans le rapport (section 3.4).
-- Importée par le workflow « Importer une veille » (étape saisie) ou dans
-- phpMyAdmin. Rien n'est publié tant que validation.sql n'est pas exécuté.
-- Réimportable : sources et digest ne sont pas dupliqués ; les faits non
-- validés de la semaine sont remplacés.
-- =====================================================================

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- Sources (rapport, section 8)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO source (cle, url, titre, editeur, libelle_court, date_publication, niveau, consultee_le) VALUES
('lcp-2026-12-07-grand-oral', 'https://lcp.fr/actualites/presse-presidentielle-ce-qu-il-faut-retenir-du-grand-oral-des-candidats-a-l-elysee', 'Presse présidentielle: ce qu''il faut retenir du grand oral des candidats à l''Elysée', 'LCP', 'LCP', '2026-12-07', 3, '2026-12-21'),
('publicsenat-2026-12-09-dates', 'https://www.publicsenat.fr/actualites/politique/emmanuel-macron-a-demande-a-laurent-nunez-dorganiser-de-nouvelles-consultations-sur-les-dates-de-la-presidentielle', 'Emmanuel Macron a demandé à Laurent Nuñez d’organiser de « nouvelles consultations » sur les dates de la présidentielle', 'Public Sénat', 'Public Sénat', '2026-12-09', 3, '2026-12-21'),
('lcp-2026-12-10-dates', 'https://lcp.fr/actualites/presidentielle-2027-jusqu-a-quand-les-dates-de-l-election-peuvent-elles-etre-modifiees', 'Présidentielle 2027: jusqu''à quand les dates de l''élection peuvent-elles être modifiées?', 'LCP', 'LCP', '2026-12-10', 3, '2026-12-21'),
('elysee-2026-12-09-conseil-ministres', 'https://www.elysee.fr/emmanuel-macron/2026/12/09/compte-rendu-du-conseil-des-ministres-du-9-decembre-2026', 'Compte rendu du Conseil des ministres du 9 décembre 2026', 'Présidence de la République', 'Élysée', '2026-12-09', 1, '2026-12-21'),
('maireinfo-2026-12-10-decret', 'https://www.maire-info.com/article.php?id=31383', 'Parrainages, date butoir pour demander une procuration : en 2027, les règles changent', 'Maire info', 'Maire info', '2026-12-10', 3, '2026-12-21'),
('commission-sondages-2026-12-12-elabe', 'https://www.commission-des-sondages.fr/medias/fichiers/add/2459', 'Pres Les Français et l''élection présidentielle ELABE 12 décembre (notice 10430)', 'Commission des sondages', 'Commission des sondages', '2026-12-12', 1, '2026-12-21'),
('lcp-2026-12-13-ecologistes', 'https://lcp.fr/actualites/presidentielle-2027-les-ecologistes-approuvent-leur-accord-de-coalition-avec-la-france', 'Présidentielle 2027: les Écologistes approuvent leur accord de coalition avec La France insoumise à 67%', 'LCP', 'LCP', '2026-12-13', 3, '2026-12-21'),
('publicsenat-2026-12-13-ecologistes', 'https://publicsenat.fr/actualites/politique/presidentielle-67-des-adherents-ecologistes-approuvent-la-coalition-avec-lfi-et-jean-luc-melenchon', 'Présidentielle : 67% des adhérents écologistes approuvent la coalition avec LFI et Jean-Luc Mélenchon', 'Public Sénat', 'Public Sénat', '2026-12-13', 3, '2026-12-21');

-- ---------------------------------------------------------------------
-- Digest du 7 au 13 décembre 2026, non publié (rapport, section 2)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO digest (debut, fin, publie) VALUES ('2026-12-07', '2026-12-13', 0);
SET @dg := (SELECT id FROM digest WHERE debut = '2026-12-07');
DELETE FROM evenement WHERE digest_id = @dg AND etat <> 'valide';
SET @deja := (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide');

-- Ordre d'affichage : date décroissante (aucune date en double cette semaine).
-- Axe et portée : règle par défaut du type, sauf le fait 5 (grand oral sur la
-- presse : axe 7 « médias et numérique », portée « signal » ; rapport, section 2).

-- Fait 5 (7 déc.) : grand oral de huit candidats sur la liberté d'informer
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-07', 'debat', 7, 'signal', 'Huit candidats répondent aux questions de l''Association de la presse présidentielle sur leur rapport aux médias, l''audiovisuel public et la liberté d''informer, lors d''un grand oral diffusé par LCP et Public Sénat.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e5 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e5, id, 1 FROM source WHERE cle = 'lcp-2026-12-07-grand-oral' AND @e5 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e5, id FROM candidat WHERE slug IN ('philippe', 'villepin', 'attal', 'glucksmann', 'zemmour', 'retailleau', 'le-pen', 'melenchon') AND @e5 IS NOT NULL;

-- Fait 4 (9 déc.) : nouvelles consultations sur les dates du scrutin
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-09', 'calendrier', 2, 'signal', 'Emmanuel Macron demande à Laurent Nuñez de « nouvelles consultations » sur les dates de l''élection, prévues les 18 avril et 2 mai ; la seule autre possibilité constitutionnelle est un scrutin les 11 et 25 avril.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e4 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 1 FROM source WHERE cle = 'publicsenat-2026-12-09-dates' AND @e4 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 2 FROM source WHERE cle = 'lcp-2026-12-10-dates' AND @e4 IS NOT NULL;

-- Fait 3 (10 déc.) : décret du 9 décembre sur les parrainages et les procurations
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-10', 'institutions', 2, 'signal', 'Publié le 10 décembre, le décret n° 2026-1137 permet de transmettre les parrainages par voie électronique pour 2027 et fixe au vendredi précédant chaque tour, à minuit, la date limite des demandes de procuration.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e3 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e3, id, 1 FROM source WHERE cle = 'elysee-2026-12-09-conseil-ministres' AND @e3 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e3, id, 2 FROM source WHERE cle = 'maireinfo-2026-12-10-decret' AND @e3 IS NOT NULL;

-- Fait 2 (12 déc.) : enquête Elabe pour BFMTV et La Tribune Dimanche
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-12', 'sondage', 4, 'signal', 'Elabe publie pour BFMTV et La Tribune Dimanche une enquête (terrain des 10 et 11 décembre) : Marine Le Pen à 30-38,5 %, Jean-Luc Mélenchon à 17-20 % et David Lisnard à 14,5-21 % selon les cinq configurations.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e2 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 1 FROM source WHERE cle = 'commission-sondages-2026-12-12-elabe' AND @e2 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e2, id FROM candidat WHERE slug IN ('le-pen', 'melenchon', 'lisnard') AND @e2 IS NOT NULL;

-- Fait 1 (13 déc.) : accord Écologistes-LFI approuvé, retrait de Marine Tondelier
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-13', 'retrait', 1, 'course', 'Les adhérents des Écologistes approuvent à 67 % des suffrages exprimés l''accord de coalition avec La France insoumise : Marine Tondelier renonce à sa candidature au profit de Jean-Luc Mélenchon.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e1 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 1 FROM source WHERE cle = 'lcp-2026-12-13-ecologistes' AND @e1 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 2 FROM source WHERE cle = 'publicsenat-2026-12-13-ecologistes' AND @e1 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e1, id FROM candidat WHERE slug IN ('tondelier', 'melenchon') AND @e1 IS NOT NULL;

-- Pas de nouveau sondage de référence cette semaine : l'enquête Elabe teste
-- François Hollande, absent de la base, et l'enquête Ifop du 16 décembre
-- (S51) la suit de près (rapport, section 3.3).

-- Contrôle : 8 sources de la veille, 5 faits
SELECT
  (SELECT COUNT(*) FROM source WHERE cle IN ('lcp-2026-12-07-grand-oral', 'publicsenat-2026-12-09-dates', 'lcp-2026-12-10-dates', 'elysee-2026-12-09-conseil-ministres', 'maireinfo-2026-12-10-decret', 'commission-sondages-2026-12-12-elabe', 'lcp-2026-12-13-ecologistes', 'publicsenat-2026-12-13-ecologistes')) AS sources_veille,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg) AS faits_digest;
