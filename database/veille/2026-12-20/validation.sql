-- =====================================================================
-- Repères 2027 · veille S51, du 2026-12-14 au 2026-12-20 · validation
-- Préparée le 21 décembre 2026 (Claude), publication demandée par Sébastien
-- Noguès le 21 décembre (« mets à jour le site »). Candidatures au 21 décembre.
-- Importée par le workflow « Importer une veille » (étape validation) ou dans
-- l'onglet SQL de phpMyAdmin, APRÈS import de saisie.sql et de la veille S50.
-- Les blocs 1 à 3 modifient des tables sans état de validation : ils sont
-- publiés dès la régénération suivante. Chaque bloc peut être retiré.
-- Réimportable.
-- =====================================================================

SET NAMES utf8mb4;
SET @dg := (SELECT id FROM digest WHERE debut = '2026-12-14');
SET @sd := (SELECT id FROM sondage WHERE institut = 'Ifop-Fiducial' AND terrain_fin = '2026-12-16' ORDER BY id LIMIT 1);

-- Bloc 1 · rapport 3.1 : Bernard Cazeneuve soutient Raphaël Glucksmann depuis le
-- 18 décembre sans avoir annoncé de retrait : candidature « à confirmer »
UPDATE candidat
SET statut = 'a_confirmer',
    note = 'Soutient la candidature de Raphaël Glucksmann depuis le 18 décembre 2026, sans annonce formelle de retrait ; il récuse le terme de ralliement (LCP et Public Sénat, 18 décembre 2026).'
WHERE slug = 'cazeneuve' AND statut = 'declare';

-- Bloc 2 · rapport 3.2 : dates des tours en réexamen depuis le 9 décembre
UPDATE calendrier_etape
SET intitule = 'Premier tour (samedi 17 avril dans plusieurs outre-mer) ; un avancement au 11 avril est à l''étude depuis le 9 décembre 2026'
WHERE date_cle = '2027-04-18' AND intitule LIKE 'Premier tour%';
UPDATE calendrier_etape
SET intitule = 'Second tour (samedi 1er mai dans plusieurs outre-mer) ; un avancement au 25 avril est à l''étude depuis le 9 décembre 2026'
WHERE date_cle = '2027-05-02' AND intitule LIKE 'Second tour%';

-- Bloc 3 · rapport 3.1 : note du chiffre clé (28 candidatures, dont 1 à confirmer)
UPDATE parametre
SET valeur = 'Base de Toute l''Europe au 14 octobre 2026 (30), mise à jour depuis : Teddy Riner (9 novembre) et Dominique de Villepin (20 novembre) candidats ; François Ruffin (21 novembre), Karim Bouamrane (3 décembre) et Marine Tondelier (13 décembre) retirés ; Lydie Massard retirée dès le 9 septembre ; Bernard Cazeneuve à confirmer depuis son soutien à Raphaël Glucksmann (18 décembre). En 2022, 12 candidats avaient obtenu leurs 500 parrainages.'
WHERE cle = 'chiffre_note';

-- Bloc 4 · rapport 3.3 : enquête Ifop-Fiducial, vague 9 (devient la référence :
-- terrain clos le 16 décembre)
UPDATE sondage SET etat = 'valide' WHERE id = @sd;

-- Bloc 5 · rapport 2 : les cinq faits du digest et sa publication
UPDATE evenement SET etat = 'valide', verifie_le = CURDATE(), verifie_par = 'SN'
WHERE digest_id = @dg AND etat = 'a_valider';
UPDATE digest SET publie = 1 WHERE id = @dg;

-- Contrôle : 28 candidatures, Cazeneuve « a_confirmer », Tondelier « retire »,
-- digest publié, 5 faits validés, 14 résultats, sondage « valide »
SELECT
  (SELECT COUNT(*) FROM candidat WHERE statut IN ('declare', 'a_confirmer', 'officiel')) AS candidatures,
  (SELECT statut FROM candidat WHERE slug = 'cazeneuve') AS cazeneuve,
  (SELECT statut FROM candidat WHERE slug = 'tondelier') AS tondelier,
  (SELECT publie FROM digest WHERE id = @dg) AS digest_publie,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide') AS faits_valides,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage,
  (SELECT etat FROM sondage WHERE id = @sd) AS sondage;
