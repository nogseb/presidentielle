-- =====================================================================
-- Repères 2027 · veille S51, du lundi 2026-12-14 au dimanche 2026-12-20
-- Saisie (état a_valider). Préparée le 21 décembre 2026 (Claude) : veille
-- indépendante consolidée avec la veille S51 de ChatGPT (rapport, section 7).
-- Période : semaine ISO (lundi-dimanche). À importer APRÈS la veille S50
-- (database/veille/2026-12-13).
-- Importée par le workflow « Importer une veille » (étape saisie) ou dans
-- phpMyAdmin. Rien n'est publié tant que validation.sql n'est pas exécuté.
-- Réimportable : sources, digest et sondage ne sont pas dupliqués ; les faits
-- non validés de la semaine sont remplacés.
-- =====================================================================

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- Sources (rapport, section 8)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO source (cle, url, titre, editeur, libelle_court, date_publication, niveau, consultee_le) VALUES
('lcp-2026-12-14-attal-primaire', 'https://lcp.fr/actualites/presidentielle-gabriel-attal-prend-acte-que-la-primaire-n-aura-pas-lieu-et-maintient-sa', 'Présidentielle: Gabriel Attal prend acte que la primaire n''aura pas lieu et maintient sa candidature', 'LCP', 'LCP', '2026-12-14', 3, '2026-12-21'),
('ifop-2026-12-16-barometre-v9', 'https://www.sudradio.fr/wp-content/uploads/2026/12/123025-Resultats-detailles-sondage-presidentielle-16-dec-2026.pdf', 'Le baromètre des intentions de vote à l''élection présidentielle 2027 – vague 9', 'Ifop', 'Ifop', '2026-12-16', 4, '2026-12-21'),
('commission-sondages-2026-12-16-ifop', 'https://www.commission-des-sondages.fr/files/notices/2026/decembre/10434-pres-iv-ifop-16-decembre.pdf', '10434 Pres IV IFOP 16 decembre', 'Commission des sondages', 'Commission des sondages', '2026-12-16', 1, '2026-12-21'),
('lcp-2026-12-17-hollande', 'https://lcp.fr/actualites/il-faut-qu-il-y-ait-un-rassemblement-large-francois-hollande-fixe-ses-conditions-pour', '"Il faut qu''il y ait un rassemblement large": François Hollande fixe ses conditions pour soutenir Raphaël Glucksmann', 'LCP', 'LCP', '2026-12-17', 3, '2026-12-21'),
('lcp-2026-12-18-cazeneuve', 'https://lcp.fr/actualites/presidentielle-2027-bernard-cazeneuve-officialise-son-soutien-a-la-candidature-de', 'Présidentielle 2027: Bernard Cazeneuve officialise son soutien à la candidature de Raphaël Glucksmann', 'LCP', 'LCP', '2026-12-18', 3, '2026-12-21'),
('publicsenat-2026-12-18-cazeneuve', 'https://www.publicsenat.fr/actualites/politique/presidentielle-2027-je-suis-la-pour-vous-aider-bernard-cazeneuve-pousse-raphael-glucksmann-au-rassemblement-au-dela-de-la-gauche', 'Présidentielle 2027 : « Je suis là pour vous aider », Bernard Cazeneuve pousse Raphaël Glucksmann au rassemblement au-delà de la gauche', 'Public Sénat', 'Public Sénat', '2026-12-18', 3, '2026-12-21'),
('franceinfo-2026-12-20-dates', 'https://www.franceinfo.fr/elections/la-decision-de-changer-les-dates-de-la-presidentielle-sera-prise-dans-les-jours-qui-viennent-selon-laurent-nunez_8337624.html', 'La décision sur les dates de l''élection présidentielle "sera prise dans les jours qui viennent", selon Laurent Nuñez', 'franceinfo', 'franceinfo', '2026-12-20', 3, '2026-12-21'),
('ici-2026-12-20-dates', 'https://www.ici.fr/infos/politique/dates-de-la-presidentielle-la-decision-sera-prise-dans-les-jours-qui-viennent-selon-laurent-nunez-1637931', 'Dates de la présidentielle : "La décision sera prise dans les jours qui viennent", selon Laurent Nuñez', 'ICI', 'ICI', '2026-12-20', 3, '2026-12-21');

-- ---------------------------------------------------------------------
-- Digest du 14 au 20 décembre 2026, non publié (rapport, section 2)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO digest (debut, fin, publie) VALUES ('2026-12-14', '2026-12-20', 0);
SET @dg := (SELECT id FROM digest WHERE debut = '2026-12-14');
DELETE FROM evenement WHERE digest_id = @dg AND etat <> 'valide';
SET @deja := (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide');

-- Ordre d'affichage : date décroissante ; à date égale, le dernier fait inséré
-- s'affiche en premier. Insertion du dernier au premier de l'ordre voulu.
-- Axe et portée : règle par défaut du type (rapport, section 2).

-- Fait 5 (14 déc.) : Gabriel Attal constate l'abandon de la primaire
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-14', 'primaire', 1, 'signal', 'Gabriel Attal prend acte que la primaire de la droite et du centre n''aura pas lieu (« Les egos ont tué la primaire ») et maintient sa candidature.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e5 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e5, id, 1 FROM source WHERE cle = 'lcp-2026-12-14-attal-primaire' AND @e5 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e5, id FROM candidat WHERE slug IN ('attal') AND @e5 IS NOT NULL;

-- Fait 4 (16 déc.) : enquête Ifop-Fiducial, baromètre vague 9
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-16', 'sondage', 4, 'signal', 'Ifop-Fiducial publie pour LCI, Le Figaro et Sud Radio une enquête (terrain du 14 au 16 décembre) : Marine Le Pen à 31,5-35,5 %, Jean-Luc Mélenchon à 19-21,5 % et David Lisnard à 17-23 % selon les quatre hypothèses.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e4 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 1 FROM source WHERE cle = 'ifop-2026-12-16-barometre-v9' AND @e4 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e4, id, 2 FROM source WHERE cle = 'commission-sondages-2026-12-16-ifop' AND @e4 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e4, id FROM candidat WHERE slug IN ('le-pen', 'melenchon', 'lisnard') AND @e4 IS NOT NULL;

-- Fait 3 (16 déc.) : François Hollande, non candidat « aujourd'hui »
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-16', 'autre', 1, 'signal', 'François Hollande déclare ne pas être « aujourd''hui » candidat, annonce sa décision pour la fin janvier et se dit prêt à soutenir Raphaël Glucksmann s''il opère un « rassemblement large ».', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e3 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e3, id, 1 FROM source WHERE cle = 'lcp-2026-12-17-hollande' AND @e3 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e3, id FROM candidat WHERE slug IN ('glucksmann') AND @e3 IS NOT NULL;

-- Fait 2 (18 déc.) : soutien de Bernard Cazeneuve à Raphaël Glucksmann
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-18', 'autre', 1, 'signal', 'Bernard Cazeneuve officialise son soutien à la candidature de Raphaël Glucksmann lors d''une conférence de presse commune : « Je ne vais pas me rallier à une ligne que je défends depuis 2022 ».', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e2 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 1 FROM source WHERE cle = 'lcp-2026-12-18-cazeneuve' AND @e2 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e2, id, 2 FROM source WHERE cle = 'publicsenat-2026-12-18-cazeneuve' AND @e2 IS NOT NULL;
INSERT INTO evenement_candidat (evenement_id, candidat_id) SELECT @e2, id FROM candidat WHERE slug IN ('cazeneuve', 'glucksmann') AND @e2 IS NOT NULL;

-- Fait 1 (20 déc.) : décision attendue sur les dates du scrutin
INSERT INTO evenement (date_evenement, type, axe, portee, titre, digest_id, etat)
SELECT '2026-12-20', 'calendrier', 2, 'signal', 'Après avoir reçu les formations politiques le 15 décembre, Laurent Nuñez annonce une décision sur les dates de l''élection « dans les jours qui viennent », une majorité demandant de les avancer aux 11 et 25 avril.', @dg, 'a_valider' FROM DUAL WHERE @deja = 0;
SET @e1 := IF(ROW_COUNT() > 0, LAST_INSERT_ID(), NULL);
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 1 FROM source WHERE cle = 'franceinfo-2026-12-20-dates' AND @e1 IS NOT NULL;
INSERT INTO evenement_source (evenement_id, source_id, ordre) SELECT @e1, id, 2 FROM source WHERE cle = 'ici-2026-12-20-dates' AND @e1 IS NOT NULL;

-- ---------------------------------------------------------------------
-- Sondage Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, baromètre vague 9,
-- terrain du 14 au 16 décembre 2026, publié le 16 décembre (notice 10434 ;
-- rapport, section 3.3). Résultats lus sur le rapport détaillé de l'institut,
-- quatre hypothèses. Devient l'enquête de référence une fois validé.
-- ---------------------------------------------------------------------
INSERT INTO sondage (institut, commanditaires, terrain_debut, terrain_fin, echantillon, population, methode, tour, lecture, note, url_notice, source_id, etat)
SELECT 'Ifop-Fiducial', 'LCI, Le Figaro et Sud Radio', '2026-12-14', '2026-12-16', 1605,
       'personnes inscrites sur les listes électorales, extraites d''un échantillon de 1 703 personnes représentatif de la population âgée de 18 ans et plus',
       'Questionnaire auto-administré en ligne, méthode des quotas', 1,
       'Chaque barre va du score le plus bas au plus haut obtenu selon les quatre hypothèses de candidatures testées. Ce n''est pas une marge d''erreur.',
       'Quatre hypothèses : offre élargie, Édouard Philippe et David Lisnard, puis chacun des deux en candidat unique de la droite et du centre. Gabriel Attal, Bruno Retailleau, Natacha Polony et Teddy Riner testés dans la première seulement.',
       'https://www.commission-des-sondages.fr/files/notices/2026/decembre/10434-pres-iv-ifop-16-decembre.pdf',
       (SELECT id FROM source WHERE cle = 'ifop-2026-12-16-barometre-v9'), 'a_valider'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-12-16');

SET @sd := (SELECT id FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-12-16' ORDER BY id LIMIT 1);
INSERT IGNORE INTO sondage_resultat (sondage_id, candidat_id, valeur_min, valeur_max)
SELECT @sd, id, 0.5, 0.5 FROM candidat WHERE slug = 'arthaud'
UNION ALL SELECT @sd, id, 19.0, 21.5 FROM candidat WHERE slug = 'melenchon'
UNION ALL SELECT @sd, id, 2.0, 3.0 FROM candidat WHERE slug = 'roussel'
UNION ALL SELECT @sd, id, 11.5, 15.5 FROM candidat WHERE slug = 'glucksmann'
UNION ALL SELECT @sd, id, 3.0, 3.0 FROM candidat WHERE slug = 'attal'
UNION ALL SELECT @sd, id, 6.0, 16.5 FROM candidat WHERE slug = 'philippe'
UNION ALL SELECT @sd, id, 1.5, 2.0 FROM candidat WHERE slug = 'villepin'
UNION ALL SELECT @sd, id, 2.5, 2.5 FROM candidat WHERE slug = 'retailleau'
UNION ALL SELECT @sd, id, 17.0, 23.0 FROM candidat WHERE slug = 'lisnard'
UNION ALL SELECT @sd, id, 1.0, 2.5 FROM candidat WHERE slug = 'dupont-aignan'
UNION ALL SELECT @sd, id, 31.5, 35.5 FROM candidat WHERE slug = 'le-pen'
UNION ALL SELECT @sd, id, 2.5, 5.0 FROM candidat WHERE slug = 'zemmour'
UNION ALL SELECT @sd, id, 1.0, 1.0 FROM candidat WHERE slug = 'polony'
UNION ALL SELECT @sd, id, 1.0, 1.0 FROM candidat WHERE slug = 'riner';

-- Contrôle : 8 sources de la veille, 5 faits, 14 résultats de sondage
SELECT
  (SELECT COUNT(*) FROM source WHERE cle IN ('lcp-2026-12-14-attal-primaire', 'ifop-2026-12-16-barometre-v9', 'commission-sondages-2026-12-16-ifop', 'lcp-2026-12-17-hollande', 'lcp-2026-12-18-cazeneuve', 'publicsenat-2026-12-18-cazeneuve', 'franceinfo-2026-12-20-dates', 'ici-2026-12-20-dates')) AS sources_veille,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg) AS faits_digest,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage;
