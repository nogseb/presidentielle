-- =====================================================================
-- Repères 2027 · veille S50, du 2026-12-07 au 2026-12-13 · validation
-- Préparée le 21 décembre 2026 (Claude), publication demandée par Sébastien
-- Noguès le 21 décembre (« mets à jour le site »).
-- Importée par le workflow « Importer une veille » (étape validation) ou dans
-- l'onglet SQL de phpMyAdmin, APRÈS import de saisie.sql.
-- Les blocs 1 à 3 modifient des tables sans état de validation : ils sont
-- publiés dès la régénération suivante. Chaque bloc peut être retiré.
-- Réimportable.
-- =====================================================================

SET NAMES utf8mb4;
SET @dg := (SELECT id FROM digest WHERE debut = '2026-12-07');

-- Bloc 1 · rapport 3.1 : retrait de Marine Tondelier le 13 décembre, après
-- l'approbation de l'accord de coalition avec La France insoumise
UPDATE candidat
SET statut = 'retire', date_sortie = '2026-12-13',
    note = 'Retire sa candidature au profit de Jean-Luc Mélenchon après l''approbation à 67 % des suffrages exprimés, par les adhérents des Écologistes, de l''accord de coalition avec La France insoumise (13 décembre 2026).'
WHERE slug = 'tondelier';

-- Bloc 2 · rapport 3.2 : échéance du vote écologiste passée au statut « fait »
UPDATE calendrier_etape
SET intitule = 'Vote des adhérents écologistes : accord de coalition avec La France insoumise approuvé à 67 %, Marine Tondelier se retire au profit de Jean-Luc Mélenchon',
    statut = 'fait',
    source_id = (SELECT id FROM source WHERE cle = 'lcp-2026-12-13-ecologistes')
WHERE date_cle = '2026-12-13' AND intitule_court = 'Vote des adhérents écologistes';

-- Bloc 3 · rapport 3.1 : note du chiffre clé (28 candidatures dans la base)
UPDATE parametre
SET valeur = 'Base de Toute l''Europe au 14 octobre 2026 (30), mise à jour des déclarations et retraits relevés depuis : Teddy Riner (9 novembre) et Dominique de Villepin (20 novembre) candidats ; François Ruffin (21 novembre), Karim Bouamrane (3 décembre) et Marine Tondelier (13 décembre) retirés ; Lydie Massard retirée dès le 9 septembre selon Toute l''Europe. LCP recense d''autres candidatures plus confidentielles. En 2022, 12 candidats avaient obtenu leurs 500 parrainages.'
WHERE cle = 'chiffre_note';

-- Bloc 4 · rapport 2 : les cinq faits du digest et sa publication
UPDATE evenement SET etat = 'valide', verifie_le = CURDATE(), verifie_par = 'SN'
WHERE digest_id = @dg AND etat = 'a_valider';
UPDATE digest SET publie = 1 WHERE id = @dg;

-- Contrôle : Tondelier « retire », 28 candidatures, échéance « fait »,
-- digest publié, 5 faits validés
SELECT
  (SELECT statut FROM candidat WHERE slug = 'tondelier') AS tondelier,
  (SELECT COUNT(*) FROM candidat WHERE statut IN ('declare', 'a_confirmer', 'officiel')) AS candidatures,
  (SELECT statut FROM calendrier_etape WHERE date_cle = '2026-12-13' AND intitule_court = 'Vote des adhérents écologistes') AS vote_ecologiste,
  (SELECT publie FROM digest WHERE id = @dg) AS digest_publie,
  (SELECT COUNT(*) FROM evenement WHERE digest_id = @dg AND etat = 'valide') AS faits_valides;
