# Repères 2027 — Veille S49, du 29 novembre au 5 décembre 2026

Clôture : 5 décembre. Consultation : 7 décembre 2026. Rapport soumis à validation humaine, sans SQL ni import (périmètre demandé).

## 1. Synthèse
- LFI et Les Écologistes annoncent un projet de coalition, soumis au vote des adhérents écologistes du 10 au 13 décembre.
- La rencontre du 30 novembre entre quatre candidats de droite et du centre ne débouche pas sur un accord de départage.
- Gabriel Attal présente un livret de 74 engagements le 2 décembre.
- OpinionWay publie un baromètre pour RCF et La Vie ; trois enquêtes de premier tour sont repérées dans les notices de la semaine.
- Le JSON de production reste inaccessible : contrôle anti-doublon définitif indispensable.

## 2. Faits proposés pour le digest

| Date | Type | Axe | Portée | Fait | Candidats | Sources |
|---|---|---|---|---|---|---|
| 02/12 | programme | 3 | engagement | Gabriel Attal présente un livret de 74 engagements, regroupant ses propositions pour l'éducation, le travail, les finances publiques et d'autres domaines. | attal | S3, S4 |
| 02/12 | sondage | 4 | signal | OpinionWay pour RCF et La Vie mesure Marine Le Pen à 33 %, Jean-Luc Mélenchon à 16 %, David Lisnard à 11 % et Raphaël Glucksmann à 10 % dans son scénario de premier tour. | le-pen, melenchon, lisnard, glucksmann | S5, S6 |
| 30/11 | autre | 1 | signal | LFI et Les Écologistes annoncent un projet d'accord prévoyant le soutien à Jean-Luc Mélenchon, soumis au vote des adhérents écologistes du 10 au 13 décembre. | melenchon, tondelier | S1, S2 |
| 30/11 | primaire | 1 | signal | La réunion de Gabriel Attal, Édouard Philippe, Bruno Retailleau et David Lisnard autour de Gérard Larcher se termine sans accord sur le mode de départage. | attal, philippe, retailleau, lisnard | S7, S8 |

Le projet de coalition est classé « autre », axe 1, signal, car il ne constitue pas encore un ralliement ratifié. Quatre faits seulement sont proposés ; pas de remplissage.

## 3. Autres mises à jour proposées

### État initial
Le snapshot main est généré le 4 novembre à 01:23:21 +01:00, phase declares, dernier digest du 25 au 31 octobre. Trente fiches, dont Tondelier a_confirmer, les autres declare. Riner et de Villepin absents ; Ruffin encore declare. Biographies absentes : labib, markovic, mikolajczak. Sondage en ligne dans le snapshot : Ipsos bva-CESI pour Le Parisien, terrain 21–22 octobre, 1 500 inscrits. Calendrier : vote écologiste le 13 décembre ; ouverture des parrainages calculée début février ; clôture calculée le 12 mars ; liste officielle au plus tard le 26 mars ; tours les 18 avril et 2 mai. Débats : nouveaux-reacteurs, thermiques-2035, moratoire-centres-donnees, encadrement-ia, hebergement-souverain, budget-culture-1-pourcent, revenu-artistes-auteurs, enseignement-superieur-prive.

| Domaine | Situation snapshot | Proposition | Source |
|---|---|---|---|
| Candidatures | Tondelier a_confirmer | Conserver le statut jusqu'au vote ; noter le projet d'accord | S1–S2 |
| Calendrier | Vote le 13 décembre déjà présent | Préciser la fenêtre 10–13 décembre et l'objet du vote, sans créer une seconde échéance | S1 |
| Primaire | Aucun départage acté | Ne pas inscrire de date de primaire ; Larcher évoque des débats en décembre et janvier sans accord définitif | S9 |
| Programme Attal | prog null dans snapshot | Documenter le livret du 2 décembre ; ne pas présenter toutes ses mesures comme nouvelles | S3–S4 |
| Sondage | Ipsos octobre | OpinionWay 2 décembre, candidat à la mise à jour après vérification production et autres enquêtes | S5–S6 |
| Débats / quiz | huit débats ; quiz 2027 créé le 3 décembre selon docs/saisie.md | Pas de nouveau cran sans citation précise et comparaison avec positions existantes | S3 |
| Shift Project | dispositif existant | Aucun nouveau fait directement lié à la présidentielle établi par la recherche effectuée | — |
| Biographies | trois absences | Recherche biographique non aboutie ; aucune création proposée | — |

### Sondages
OpinionWay pour RCF et La Vie : terrain 25–26 novembre, 1 020 adultes dont 912 inscrits, base utile 632, questionnaire en ligne, quotas ; marges indiquées pour cette base de ±1,7 à ±3,9 points selon score. Notice 10406, publication datée du 2 décembre dans le registre. Résultats publiés : Arthaud 1, Mélenchon 16, Roussel 2, Tondelier 2, Glucksmann 10, de Villepin 3, Attal 5, Philippe 7, Riner 2, Retailleau 4, Lisnard 11, Dupont-Aignan 1, Zemmour 3, Le Pen 33 (%). Ne pas importer tant que les identifiants Riner et de Villepin ne sont pas confirmés en production. Ce terrain précède l'accord LFI–Écologistes.

Deux autres notices repérées : Cluster17 pour Politico, 30 novembre (10404, terrain 24–26 novembre) ; Ifop, 1er décembre (10405, terrain 27–30 novembre). La page de l'institut Cluster17 confirme la publication ; les tableaux complets de l'institut et le rapport de publication Ifop n'ont pas été suffisamment contrôlés pour proposer leurs résultats. Voir S10–S12. Ne pas confondre dates de terrain et de publication.

## 4. Faits écartés
- Baromètres de popularité et enquêtes sur la violence politique : ne constituent pas des intentions de vote de premier tour.
- Ipsos vague 4 et Harris vague 11 : publications signalées autour du 5–7 décembre, date exacte de première publication Ipsos à confirmer ; Harris notice datée du 6 décembre, hors fenêtre. Aucun résultat repris.
- Annonces antérieures de Riner, de Villepin et Ruffin : hors période, à contrôler séparément.
- Proposition de débats de Larcher le 2 décembre : intégrée au suivi du fait du 30 novembre, sans doublon.

## 5. Points à vérifier
- Production inaccessible via la consultation web ; semaines du 1–7, 8–14, 15–21 et 22–28 novembre absentes du dernier digest du snapshot, sans preuve qu'elles manquent réellement en base. Ne pas les rattraper.
- Confirmer le résultat du vote écologiste seulement après le 13 décembre.
- Vérifier les publications primaires des autres sondages, les dates exactes de publication Ipsos et les slugs de tous les candidats.
- Couverture institutionnelle, biographies, Shift Project et positions thématiques non exhaustive ; aucun changement de règle ni nouvelle position suffisamment vérifiés pour proposition.
- Vérifier le texte complet des 74 engagements et les différences avec les propositions déjà enregistrées.

## 6. Arbitrages
Pas de modification du comparateur : calcul sur trois enquêtes et état réel de production à vérifier. Aucun nouveau débat ni erratum certain. Le retard du snapshot ne suffit pas à prouver une erreur du site. Aucun SQL, changement de quiz, fusion ou import demandé.

## 7. Sources
Consultées le 7 décembre 2026. Niveaux selon docs/prompt-veille.md.

- S1 — N2, 30/11, LFI, [Communiqué - Un projet d’accord historique entre la France insoumise et les Écologistes](https://lafranceinsoumise.fr/2026/11/30/communique-un-projet-daccord-historique-entre-la-france-insoumise-et-les-ecologistes/).
- S2 — N3, 01/12, TF1/AFP, [Ukraine, Otan, Europe : avec leur accord, les Écologistes poussent LFI à revoir certaines de leurs positions](https://www.tf1info.fr/politique/elections/presidentielle/ukraine-otan-europe-avec-leur-accord-les-ecologistes-poussent-lfi-a-revoir-certaines-de-leurs-positions-2479210.html).
- S3 — N2, 02/12, [Gabriel Attal présente sa vision pour la France : « Prenons un temps d’avance »](https://attalpresident.fr/actualites/gabriel-attal-presente-sa-vision-pour-la-france-prenons-un-temps-davance).
- S4 — N3, 02/12, LCP, [Présidentielle: Gabriel Attal veut un rassemblement 'des sociaux-démocrates jusqu'à la droite républicaine'](https://lcp.fr/actualites/jusqu-a-noel-pour-decider-gabriel-attal-fixe-une-echeance-pour-la-primaire-et-donne).
- S5 — N4, décembre, OpinionWay, [Baromètre élection Présidentielle 2027](https://www.opinion-way.com/fr/publications/barometre-election-presidentielle-2027-2026-24933/).
- S6 — N1, 02/12, [Notice 10406 Pres Barometre de l'election Vague 1 OPINIONWAY 2 décembre](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10406-pres-barometre-de-l-election-vague-1-opinionway-2-decembre.pdf).
- S7 — N3, 01/12, RTL, ["Les divergences demeurent" : les candidats de la droite et du centre toujours en désaccord sur la tenue d'une primaire après le dîner avec Gérard Larcher](https://www.rtl.fr/actu/politique/les-divergences-demeurent-les-candidats-de-la-droite-et-du-centre-toujours-en-desaccord-sur-la-tenue-d-une-primaire-apres-la-reunion-avec-gerard-larcher-7900702407).
- S8 — N3, 01/12, Le Monde, [Présidentielle 2027 : chez Gérard Larcher, un dîner presque pour rien entre Gabriel Attal, David Lisnard, Edouard Philippe et Bruno Retailleau](https://www.lemonde.fr/politique/article/2026/12/01/presidentielle-2027-chez-gerard-larcher-un-diner-presque-pour-rien-entre-les-quatre-candidats-de-la-droite-et-du-centre_6817151_823448.html).
- S9 — N3, 02/12, Le Monde, [Présidentielle 2027 : « La primaire, j'ai compris que ce n'était pas la volonté », reconnaît Gérard Larcher, qui évoque l'organisation de débats pour désigner le candidat de la droite et du centre](https://www.lemonde.fr/election-presidentielle-2027/article/2026/12/02/presidentielle-2027-la-primaire-j-ai-compris-que-ce-n-etait-pas-la-volonte-reconnait-gerard-larcher-qui-evoque-l-organisation-de-debats-pour-designer-le-candidat-de-la-droite-et-du-centre_6817516_6205049.html) (signal à confirmer avant ajout au calendrier).
- S10 — N1, [Notice 10404](https://www.commission-des-sondages.fr/files/notices/2026/novembre/10404-pres-iv-cluster17-politico-30-novembre.pdf).
- S11 — N1, [Notice 10405](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10405-pres-iv-ifop-1er-decembre.pdf).
- S12 — N4, [Nos sondages — Cluster17](https://cluster17.com/nos-sondages/).
- Dépôt : public/data/site.json, docs/prompt-veille.md, docs/saisie.md, docs/modele-de-donnees.md. Schéma SQL non contrôlé intégralement, aucun SQL produit.

Contrôle : période et plafond respectés ; axes et portées renseignés ; anti-doublon production et couverture exhaustive non acquis. Rapport de travail à relire avant validation.
