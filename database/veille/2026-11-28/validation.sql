-- =====================================================================
-- Repères 2027 · veille du 2026-11-22 au 2026-11-28 · validation
-- Préparée le 3 décembre 2026 (Claude). Publication demandée par
-- Sébastien Noguès le 3 décembre 2026 (« Lance les deux et mets à jour le
-- site et les candidatures à ce jour jeudi 3 décembre »).
-- Importée par le workflow « Importer une veille » (étape validation) ou dans
-- l'onglet SQL de phpMyAdmin, APRÈS import de saisie.sql.
-- Les blocs 1 à 5 modifient des tables sans état de validation : ils sont
-- publiés dès la régénération suivante. Chaque bloc peut être retiré.
-- Réimportable.
-- =====================================================================

SET NAMES utf8mb4;
SET @dg := (SELECT id FROM digest WHERE debut = '2026-11-22');
SET @sd := (SELECT id FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-11-30' ORDER BY id LIMIT 1);

-- Bloc 1 · rapport 3.1 : retrait de Karim Bouamrane le 3 décembre, qui soutient
-- Raphaël Glucksmann (fiche conservée pour l'historique, hors des listes)
UPDATE candidat SET statut = 'retire', date_sortie = '2026-12-03' WHERE slug = 'bouamrane';

-- Bloc 2 · rapport 3.2 : retrait de Lydie Massard, daté du 9 septembre 2026 par
-- Toute l'Europe (mise à jour du 1er décembre) ; absente de la liste LCP du 1er décembre
UPDATE candidat SET statut = 'retire', date_sortie = '2026-09-09' WHERE slug = 'massard';

-- Bloc 3 · rapport 3.3 : note de la fiche de Marine Tondelier (statut inchangé : à confirmer)
UPDATE candidat
SET note = 'Vote des adhérents du 10 au 13 décembre 2026 : maintien de sa candidature ou accord de coalition avec La France insoumise autour de Jean-Luc Mélenchon, que Marine Tondelier appelle à approuver (Toute l''Europe, 1er décembre 2026).'
WHERE slug = 'tondelier';

-- Bloc 4 · rapport 3.5 : note du chiffre clé (29 candidatures dans la base)
UPDATE parametre
SET valeur = 'Base de Toute l''Europe au 14 octobre 2026 (30), mise à jour des déclarations et retraits relevés depuis : Teddy Riner (9 novembre) et Dominique de Villepin (20 novembre) candidats ; François Ruffin (21 novembre) et Karim Bouamrane (3 décembre) retirés ; Lydie Massard retirée dès le 9 septembre selon Toute l''Europe. LCP recense d''autres candidatures plus confidentielles. En 2022, 12 candidats avaient obtenu leurs 500 parrainages.'
WHERE cle = 'chiffre_note';

-- Bloc 5 · rapport 3.6 : échéance de la société civile au calendrier (axe 8, signal)
INSERT INTO calendrier_etape (date_cle, libelle_date, libelle_court, intitule, intitule_court, statut, societe_civile, axe, portee, source_id)
SELECT '2027-03-21', 'Dimanche 21 mars 2027', '21 mars', 'Conclusions de la convention citoyenne du CESE sur les finances publiques (158 citoyens tirés au sort), destinées au prochain gouvernement et au Parlement',
       'Convention citoyenne du CESE', 'annonce', 1, 8, 'signal',
       (SELECT id FROM source WHERE cle = 'moneyvox-2026-11-27-cese')
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM calendrier_etape WHERE date_cle = '2027-03-21' AND societe_civile = 1);

-- Bloc 6 · rapport 2 : les cinq faits du digest et sa publication
UPDATE evenement SET etat = 'valide', verifie_le = CURDATE(), verifie_par = 'SN'
WHERE digest_id = @dg AND etat = 'a_valider';
UPDATE digest SET publie = 1 WHERE id = @dg;

-- Bloc 7 · rapport 3.4 : enquête Ifop-Fiducial (devient l'enquête de référence)
UPDATE sondage SET etat = 'valide' WHERE id = @sd;

-- Contrôle : 29 candidatures (Bouamrane et Massard sortent), 5 faits validés, 15 résultats
SELECT
  (SELECT statut FROM candidat WHERE slug = 'bouamrane') AS bouamrane,
  (SELECT statut FROM candidat WHERE slug = 'massard') AS massard,
  (SELECT statut FROM candidat WHERE slug = 'tondelier') AS tondelier,
  (SELECT COUNT(*) FROM candidat WHERE statut IN ('declare', 'a_confirmer', 'officiel')) AS candidatures,
  (SELECT COUNT(*) FROM calendrier_etape WHERE date_cle = '2027-03-21' AND societe_civile = 1) AS echeance_cese,
  (SELECT publie FROM digest WHERE id = @dg) AS digest_publie,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide') AS faits_valides,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage,
  (SELECT etat FROM sondage WHERE id = @sd) AS sondage;
