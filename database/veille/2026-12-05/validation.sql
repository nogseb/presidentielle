-- =====================================================================
-- Repères 2027 · veille du 2026-11-29 au 2026-12-05 · validation
-- Préparée le 7 décembre 2026 (Claude), soumise à l'accord de Sébastien
-- Noguès avant toute publication.
-- Importée par le workflow « Importer une veille » (étape validation) ou dans
-- l'onglet SQL de phpMyAdmin, APRÈS import de saisie.sql.
-- Le bloc 3 modifie une table sans état de validation : il est publié dès
-- la régénération suivante. Chaque bloc peut être retiré.
-- Candidatures au 7 décembre : aucun changement de statut depuis la
-- validation du 3 décembre (29 candidatures ; rapport, section 3.1).
-- Réimportable.
-- =====================================================================

SET NAMES utf8mb4;
SET @dg := (SELECT id FROM digest WHERE debut = '2026-11-29');
SET @sd := (SELECT id FROM sondage WHERE institut LIKE 'Ipsos%' AND terrain_fin = '2026-12-03' ORDER BY id LIMIT 1);

-- Bloc 1 · rapport 2 : les cinq faits du digest et sa publication
UPDATE evenement SET etat = 'valide', verifie_le = CURDATE(), verifie_par = 'SN'
WHERE digest_id = @dg AND etat = 'a_valider';
UPDATE digest SET publie = 1 WHERE id = @dg;

-- Bloc 2 · rapport 3.2 : Enquête électorale française Ipsos bva-CESI, vague 4
-- (devient l'enquête de référence : terrain clos le 3 décembre)
UPDATE sondage SET etat = 'valide' WHERE id = @sd;

-- Bloc 3 · rapport 3.3 et 6 (à arbitrer) : programme de Gabriel Attal, présenté
-- le 2 décembre (livret de 74 engagements ; page « Mon programme » du site de campagne).
-- Retirer ce bloc si le livret est jugé incomplet (« il y en aura d'autres », LCP).
UPDATE candidat SET programme_url = 'https://attalpresident.fr/programme', programme_date = '2026-12-02'
WHERE slug = 'attal' AND programme_url IS NULL;

-- Contrôle : 29 candidatures, Tondelier « a_confirmer », 5 faits validés,
-- digest publié, 15 résultats, sondage « valide », 4 programmes liés
SELECT
  (SELECT COUNT(*) FROM candidat WHERE statut IN ('declare', 'a_confirmer', 'officiel')) AS candidatures,
  (SELECT statut FROM candidat WHERE slug = 'tondelier') AS tondelier,
  (SELECT publie FROM digest WHERE id = @dg) AS digest_publie,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide') AS faits_valides,
  (SELECT COUNT(*) FROM sondage_resultat WHERE sondage_id = @sd) AS resultats_sondage,
  (SELECT etat FROM sondage WHERE id = @sd) AS sondage,
  (SELECT COUNT(*) FROM candidat WHERE programme_url IS NOT NULL AND statut <> 'retire') AS programmes;
