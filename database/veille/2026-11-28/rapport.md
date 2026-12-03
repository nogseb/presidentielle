# Veille Repères 2027 · semaine du 22 au 28 novembre 2026

Préparée le jeudi 3 décembre 2026 par Claude avec le prompt `docs/prompt-veille.md`, à la demande de Sébastien Noguès (« Lance les deux et mets à jour le site et les candidatures à ce jour jeudi 3 décembre ») : une veille indépendante, puis l'analyse et la consolidation de la veille S48 clôturée par ChatGPT le 30 novembre sur cette même branche (section 7). La version de ChatGPT reste consultable dans l'historique Git (commit `461dfb3`). Chaque élément retenu a été lu sur sa source le 3 décembre, sauf mention contraire.

Digest : du dimanche 22 au samedi 28 novembre 2026. Autres mises à jour : tout ce qui est paru depuis la veille du 15 au 21 novembre, jusqu'au jeudi 3 décembre.

État de départ : publication du 3 décembre (`database/veille/2026-11-21/publication.json`) : digest du 15 au 21 novembre, enquête Toluna Harris Interactive de référence, 31 candidatures, 11 éléments à valider. La base locale de test reproduit cet état.

## 1. Synthèse

- **Candidatures à ce jour : 29 au lieu de 31.** Karim Bouamrane retire sa candidature le 3 décembre et soutient Raphaël Glucksmann. Le retrait de Lydie Massard, daté du 9 septembre par Toute l'Europe, est désormais corroboré par une seconde source.
- **À gauche**, Génération.s se rallie à Jean-Luc Mélenchon le 23 novembre. Le 30, Les Écologistes annoncent un accord de coalition avec La France insoumise, soumis au vote des adhérents du 10 au 13 décembre : Marine Tondelier reste « à confirmer ».
- **À droite et au centre**, la réunion du 26 novembre sur une primaire est reportée. Le dîner organisé par Gérard Larcher le 30 novembre se conclut sur des « divergences » persistantes (digest suivant).
- **Programme** : Marine Le Pen présente le 27 novembre son projet pour les outre-mer.
- **Sondage de référence** : l'enquête Ifop-Fiducial publiée le 1er décembre (terrain du 27 au 30 novembre), la plus récente, remplace Toluna Harris Interactive : Marine Le Pen de 34 à 39 %, Jean-Luc Mélenchon de 17 à 21 %, David Lisnard de 15 à 22 % selon les hypothèses.

## 2. Faits retenus pour le digest (5)

Ordre d'affichage du site : date décroissante ; à date égale, le dernier fait inséré en premier. Axe et portée : règle par défaut du type pour les cinq faits.

| Ordre | Date | Type | Radar | Fait | Candidats liés | Sources |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 27 nov. | programme | 3 · engagement | Marine Le Pen présente son projet pour les outre-mer, dont une loi de programmation sur douze ans « afin de bâtir l'autonomie économique », un aller-retour annuel à prix plafonné vers l'Hexagone pour chaque habitant et la fin du droit du sol à Mayotte et en Guyane. | le-pen | LCP, 27 nov. |
| 2 | 27 nov. | societe_civile | 8 · signal | Le CESE ouvre une convention citoyenne sur les finances publiques : 158 citoyens tirés au sort, sept week-ends de travaux et des conclusions attendues le 21 mars 2027, « en pleine campagne présidentielle », destinées au prochain gouvernement et au Parlement. | — | Public Sénat, 27 nov. ; MoneyVox avec AFP, 27 nov. |
| 3 | 23 nov. | ralliement | 1 · course | Génération.s officialise son soutien à Jean-Luc Mélenchon après un vote de ses adhérents approuvé à 85 % et conclut avec La France insoumise un accord de majorité législative qui lui réserve douze circonscriptions. | melenchon | LCP, 23 nov. |
| 4 | 23 nov. | primaire | 1 · signal | La deuxième réunion des équipes de Gabriel Attal, Bruno Retailleau et David Lisnard sur une primaire de la droite et du centre, prévue le jeudi 26 novembre, est reportée ; Gérard Larcher cherche à réunir les candidats. | attal, retailleau, lisnard | La Libre, 24 nov. (d'après Le Figaro) |
| 5 | 23 nov. | sondage | 4 · signal | Toluna Harris Interactive publie pour M6, RTL et L'Express une enquête (terrain des 18 et 19 novembre) : Marine Le Pen à 30-31 %, Jean-Luc Mélenchon à 18-19 % et David Lisnard à 11-12 % selon les hypothèses. | le-pen, melenchon, lisnard | Commission des sondages, notice 10393 |

Choix éditoriaux :

- **Ordre de priorité du prompt respecté** : un ralliement et un processus de départage (candidatures), un programme, un sondage, un fait de société civile.
- **Fait 1** : citation exacte de la candidate ; mesures reprises de LCP. Aucun des huit débats suivis n'est concerné : rien n'est saisi en position.
- **Fait 2** : retenu au titre de la société civile, comme le proposait ChatGPT, sans effet sur les règles électorales. Nombre de citoyens corrigé (158 et non 150, section 7). La citation « en pleine campagne présidentielle » est de Public Sénat.
- **Fait 4** : daté du 23 novembre, jour où Le Figaro (adresse datée du 23, relevée par ChatGPT) et Europe 1 annoncent le report (articles non ouverts, accès refusé depuis cette veille). La Libre, lue, en rend compte le 24 au matin en citant Le Figaro. Aucune décision : portée « signal ».
- **Fait 5** : Toluna Harris Interactive plutôt qu'OpinionWay (26 novembre), retenu par ChatGPT. Le rapport et la notice d'OpinionWay n'ont pas pu être ouverts ici, et les relais secondaires divergent sur le nombre d'hypothèses (un scénario selon ChatGPT, six selon un agrégateur). L'enquête Toluna, publiée dans la semaine, est vérifiée sur la notice de la Commission des sondages.

## 3. Autres mises à jour, jusqu'au 3 décembre

| N° | Objet | En ligne aujourd'hui | Proposition | Source | Bloc de `validation.sql` |
| --- | --- | --- | --- | --- | --- |
| 3.1 | Karim Bouamrane | Déclaré | Statut « retiré », date de sortie 3 décembre : annonce sur BFMTV-RMC, soutien à Raphaël Glucksmann, « le meilleur candidat pour incarner la social-démocratie » ; fiche conservée pour l'historique, hors des listes | Entrevue, 3 déc. ; titres concordants de CNEWS, Ouest-France et franceinfo (non ouverts) | 1 |
| 3.2 | Lydie Massard | Déclarée | Statut « retiré », date de sortie 9 septembre 2026 | Toute l'Europe, mise à jour du 1er déc. (retrait le 9 septembre, lié à l'organisation de la primaire de la gauche) ; Quizz du berger (même date) ; absente de la liste LCP mise à jour le 1er déc. | 2 |
| 3.3 | Marine Tondelier | À confirmer ; note sur le vote du 13 décembre | Statut inchangé. Note : vote des adhérents du 10 au 13 décembre entre le maintien de sa candidature et l'accord de coalition avec La France insoumise, qu'elle appelle à approuver | Toute l'Europe, 1er déc. ; InfOccitanie, 1er déc. ; Parlons politique, 30 nov. | 3 |
| 3.4 | Sondage de référence | Toluna Harris Interactive (18-19 novembre) | Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, baromètre vague 8 (terrain du 27 au 30 novembre, publié le 1er décembre ; 1 694 inscrits extraits d'un échantillon de 1 820 personnes ; sept hypothèses ; 15 candidats de la base) | Ifop, rapport de résultats ; notice 10405 de la Commission des sondages (non ouverte, redirection) | saisie, puis 7 |
| 3.5 | Chiffre clé | Note du 3 décembre (Riner, Villepin, Ruffin) | Note mise à jour : Bouamrane et Massard retirés ; 29 candidatures dans la base | Toute l'Europe, 1er déc. | 4 |
| 3.6 | Calendrier | — | Dimanche 21 mars 2027 : conclusions de la convention citoyenne du CESE (société civile, axe 8, portée « signal », statut « annoncé ») | MoneyVox avec AFP, 27 nov. (séquence finale du 19 au 21 mars) ; Public Sénat, 27 nov. (« en mars ») | 5 |

### Enquête 3.4 : résultats par hypothèse

Résultats en pourcentage des suffrages exprimés, lus sur le rapport de l'Ifop. Le texte extrait du rapport ne conserve pas les cases vides : les valeurs des lignes incomplètes ont été attribuées aux hypothèses de façon que chaque colonne totalise 100, ce qui n'admet qu'une solution.

| Candidat | H1 offre élargie | H2 quatre droite et centre | H3 Philippe et Lisnard | H4 Attal seul | H5 Philippe seul | H6 Retailleau seul | H7 Lisnard seul | Fourchette saisie |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Marine Le Pen | 34 | 35 | 36 | 39 | 36 | 37 | 34 | 34-39 |
| Jean-Luc Mélenchon | 17 | 17,5 | 17,5 | 20 | 20 | 21 | 20 | 17-21 |
| David Lisnard | 15 | 15 | 16,5 | — | — | — | 22 | 15-22 |
| Édouard Philippe | 8 | 8 | 10 | — | 19 | — | — | 8-19 |
| Raphaël Glucksmann | 8 | 8 | 9,5 | 16 | 13 | 17 | 14 | 8-17 |
| Gabriel Attal | 3 | 3,5 | — | 13 | — | — | — | 3-13 |
| Bruno Retailleau | 3 | 3 | — | — | — | 13 | — | 3-13 |
| Éric Zemmour | 2 | 2 | 2 | 4 | 4,5 | 4 | 3,5 | 2-4,5 |
| Fabien Roussel | 1,5 | 2 | 2 | 3,5 | 3 | 3,5 | 3 | 1,5-3,5 |
| Nicolas Dupont-Aignan | 1,5 | 1,5 | 1,5 | 3 | 3,5 | 3,5 | 2,5 | 1,5-3,5 |
| Marine Tondelier | 2 | 2 | 2,5 | — | — | — | — | 2-2,5 |
| Dominique de Villepin | 2 | 2 | 2 | — | — | — | — | 2 |
| Teddy Riner | 1,5 | — | — | — | — | — | — | 1,5 |
| Natacha Polony | 1 | — | — | — | — | — | — | 1 |
| Nathalie Arthaud | 0,5 | 0,5 | 0,5 | 1,5 | 1 | 1 | 1 | 0,5-1,5 |
| Karim Bouamrane | « - » | — | — | — | — | — | — | non saisi (retiré) |

Les hypothèses de candidat unique de la droite et du centre élargissent les fourchettes (Philippe 8-19, Attal et Retailleau 3-13). C'est la règle appliquée aux enquêtes précédentes (Ifop d'octobre, Elabe) ; la note de l'enquête le signale. Aucune position dans les débats n'est saisie cette semaine.

## 4. Faits écartés

| Date | Fait | Raison |
| --- | --- | --- |
| 25 nov. | David Lisnard réélu président de l'Association des maires de France (72,06 %) | Élection associative, ni investiture ni parrainage ; contexte (concordant avec ChatGPT) |
| 26 nov. | Enquête OpinionWay pour CNEWS | Source primaire non ouverte ; relais divergents (section 2) |
| 26 nov. | Enquête Cluster17 (date relevée sur un agrégateur) | Une seule enquête au digest ; source primaire non consultée |
| 28 nov. | Gabriel Attal souhaite fixer les « modalités de départage » avant Noël | Souhait, rattaché au fait 4 (concordant avec ChatGPT) |
| 19-20 nov. | Départ de Yannick Jadot des Écologistes ; appel de Clémentine Autain à soutenir Jean-Luc Mélenchon | Semaine précédente, déjà publiée ; contexte du 3.3 |
| 2 déc. | Difficultés de la campagne de Teddy Riner (France 24) | Hors période, article non ouvert ; aucun changement de statut |

## 5. Points à vérifier

- **OpinionWay du 26 novembre** : relire le rapport de l'institut et la notice 10400 avant tout usage (nombre d'hypothèses, traitement de la valeur « <1 » de Karim Bouamrane).
- **Conseil fédéral des Écologistes du 26 novembre** : aucune décision publique retrouvée. Un conseil fédéral s'est réuni le 30 au soir pour examiner l'accord avec LFI et les modalités du vote (InfOccitanie).
- **Karim Bouamrane** : source principale Entrevue (presse magazine) ; titres concordants de CNEWS, Ouest-France (direct) et franceinfo (direct) relevés en recherche, pages non ouvertes depuis cette veille.
- **Lydie Massard** : l'article Wikipédia en anglais la présente toujours comme candidate à la primaire de la gauche unitaire, abandonnée depuis ; il n'est pas à jour.
- **Bernard Cazeneuve** : un agrégateur (Quizz du berger) le dit retiré le 12 octobre ; Toute l'Europe (1er décembre) et France-vote (30 novembre) le donnent candidat. Aucune modification.
- **À suivre** : Xavier Bertrand doit préciser sa position d'ici la fin de l'année (LCP, 1er décembre) ; François Hollande annoncerait sa décision en décembre (France-vote).
- **Enquête Ifop** : notice 10405 de la Commission des sondages non ouverte (redirection en boucle) ; résultats lus sur le rapport de l'institut.

## 6. Arbitrages suggérés

- **Lydie Massard** : bloc 2 isolé ; il peut être retiré si une déclaration directe de l'intéressée est exigée.
- **Marine Tondelier** : maintenir « à confirmer » jusqu'au vote du 13 décembre. Si l'accord est approuvé, statut « retiré » et ralliement au digest de la semaine concernée.
- **Rappels** : nuance de Dominique de Villepin (DIV, hors de l'axe) et tri à la lettre D ; candidatures confidentielles de la liste LCP (Jean Lassalle et autres) non ajoutées faute de déclaration datée ; ouverture du comparateur complet.

## 7. Analyse de la veille de ChatGPT (S48 clôturée au 30 novembre) et consolidation

ChatGPT a déposé sur la branche `veille/2026-11-28` un `rapport.md` seul, clôturé le 30 novembre, sans fichier SQL.

| Point | ChatGPT | Constat | Suite donnée |
| --- | --- | --- | --- |
| État de départ | Copie du dépôt du 4 novembre ; « production inaccessible » ; périodes du 1er au 21 novembre « absentes » | Faux : quatre veilles ont été publiées depuis le 10 novembre (traces `database/veille/*/publication.json`). Troisième occurrence de cette erreur | Corrigé ; recommandation réitérée (section 8) |
| Faits du digest | Le Pen outre-mer, CESE, OpinionWay, report de la primaire, Génération.s | Quatre sur cinq vérifiés et repris | Repris ; OpinionWay remplacé par Toluna (section 2) |
| CESE | 150 citoyens tirés au sort ; conclusions le 21 mars 2027 | 158 citoyens (Public Sénat ; MoneyVox avec AFP, 27 nov.) ; 150 était le chiffre annoncé par le CESE en septembre. Date du 21 mars confirmée | Corrigé ; échéance ajoutée au calendrier (3.6) |
| OpinionWay | Scénario unique ; Le Pen 33, Mélenchon 16, Lisnard 12 | Mêmes chiffres chez deux relais ; un agrégateur annonce six hypothèses ; primaire non ouverte ici | Écarté du digest, à vérifier (section 5) |
| Sondage de référence | Remplacer Ipsos bva (octobre) par OpinionWay | L'enquête en ligne est Toluna depuis le 3 décembre ; une enquête plus récente existe (Ifop, 1er décembre) | Ifop retenue (3.4) |
| Candidatures | « Aucun nouveau statut » | Exact pour la semaine ; à la date de la demande, Bouamrane se retire et le retrait de Massard est corroboré | 3.1 et 3.2 |
| Écologistes, 26 novembre | Aucune décision vérifiée | Concordant ; accord avec LFI annoncé le 30 | 3.3 ; digest suivant |
| Rencontre Larcher, 30 novembre | À traiter dans la prochaine édition | Tenue le 30 ; « les divergences demeurent » (Public Sénat, 1er déc.) | Section 9 |
| Faits écartés (AMF, Attal le 28, Arcom le 19) | Écartés | Concordant | — |
| Biographies (Labib, Markovic, Mikolajczak) | Toujours absentes | Concordant | Inchangé |

Apports de ChatGPT conservés : le projet de Marine Le Pen pour les outre-mer, la convention du CESE et l'idée de son échéance au calendrier, le report de la réunion du 26 novembre et le rôle de Gérard Larcher, le ralliement de Génération.s relevé dès le 24 novembre, les exclusions. Apports de cette veille : l'état réel de publication, la correction du CESE, le choix d'un sondage vérifié au digest, l'enquête Ifop du 1er décembre, les candidatures au 3 décembre (Bouamrane, Massard, Tondelier), les fichiers SQL testés.

## 8. Sources (consultées le 3 décembre 2026)

Retenues dans la base :

- LCP, « Pouvoir d'achat, sécurité, aller-retour dans l'Hexagone: Ce que promet Marine Le Pen aux outre-mer pour 2027 », 27 novembre 2026. https://lcp.fr/actualites/pouvoir-d-achat-securite-aller-retour-dans-l-hexagone-ce-que-promet-marine-le-pen-aux
- Public Sénat, « « Réconcilier des normes budgétaires et des aspirations populaires » : Ouverture d'une convention citoyenne sur les finances publiques », 27 novembre 2026. https://www.publicsenat.fr/actualites/politique/reconcilier-des-normes-budgetaires-et-des-aspirations-populaires-ouverture-dune-convention-citoyenne-sur-les-finances-publiques
- MoneyVox avec AFP, « 158 citoyens tirés au sort, 7 week-ends de réflexion... Ce qu'il faut savoir sur convention citoyenne sur les finances publiques », 27 novembre 2026. https://www.moneyvox.fr/impot/actualites/111463/158-citoyens-tires-au-sort-7-week-ends-de-reflexion-ce-quil-faut-savoir-sur-convention-citoyenne-sur-les-finances-publiques
- LCP, « Présidentielle: Génération.s officialise son soutien à Jean-Luc Mélenchon », 23 novembre 2026. https://lcp.fr/actualites/presidentielle-generations-officialise-son-soutien-a-jean-luc-melenchon-445502
- La Libre, « Présidentielle française : pourquoi l'organisation d'une primaire de la droite et du centre est au point mort ? », 24 novembre 2026. https://www.lalibre.be/international/europe/elections-france/2026/11/24/presidentielle-francaise-pourquoi-lorganisation-dune-primaire-de-la-droite-et-du-centre-est-au-point-mort-P5X4EPUEL5HWLJJSPSZNHS2R2U/
- Commission des sondages, notice Toluna Harris Interactive, vague 10, 23 novembre 2026 (déjà en base). https://www.commission-des-sondages.fr/notices/files/notices/2026/novembre/10393-pres-iv-vague-10-toluna-harris-interactive-23-novembre.pdf
- Ifop, « Baromètre de l'élection présidentielle - vague 8 », décembre 2026. https://www.ifopgroup.com/wp-content/uploads/2026/12/122961-resultats-ensemble.pdf

Consultées pour les mises à jour de fiches (non saisies comme sources) :

- Entrevue, « Présidentielle 2027 : Karim Bouamrane retire sa candidature et rallie Raphaël Glucksmann », 3 décembre 2026. https://entrevue.fr/presidentielle-2027/presidentielle-2027-karim-bouamrane-retire-sa-candidature-et-rallie-raphael/
- Toute l'Europe, « Présidentielle 2027 : qui sont les principaux candidats déjà déclarés ? », mise à jour du 1er décembre 2026. https://www.touteleurope.eu/vie-politique-des-etats-membres/presidentielle-2027-qui-sont-les-candidats-deja-declares/
- LCP, « Présidentielle 2027: la liste des candidats déclarés et potentiels », mise à jour du 1er décembre 2026. https://lcp.fr/actualites/presidentielle-2027-la-liste-des-candidats-declares-et-potentiels-444932
- Quizz du berger, « Qui est candidat à la présidentielle 2027 ? La liste à jour ». https://www.quizz-du-berger.com/qui-est-candidat-2027
- InfOccitanie, « Présidentielle : Marine Tondelier annonce un "accord de coalition" avec Jean-Luc Mélenchon », 1er décembre 2026. https://infoccitanie.fr/presidentielle-marine-tondelier-annonce-un-accord-de-coalition-avec-jean-luc-mel/
- Parlons politique, « Le vote des Écologistes peut-il peser sur la présidentielle sans effacer leurs désaccords avec LFI ? », 30 novembre 2026. https://www.parlons-politique.fr/elections/le-vote-des-ecologistes-peut-il-peser-sur-la-presidentielle-sans-effacer-leurs-desaccords-avec-lfi_32243/
- Public Sénat, « Primaire de la droite : « Les divergences demeurent », Gérard Larcher ne parvient pas à mettre d'accord Édouard Philippe et David Lisnard », 1er décembre 2026. https://www.publicsenat.fr/actualites/politique/primaire-de-la-droite-les-divergences-demeurent-gerard-larcher-ne-parvient-pas-a-mettre-daccord-edouard-philippe-et-david-lisnard

Consultées sans être retenues : France-vote (liste des candidats, vérifiée au 30 novembre) ; Votons 2027, Sondax et Sondages 2027 (agrégateurs) ; Politis, 23 novembre (scénarios des Écologistes) ; LCP, 20 novembre (Jadot, Autain) ; CESE, annonce du 9 septembre ; Wikipédia en anglais (Lydie Massard).

Recommandation de méthode, réitérée : le `public/data/site.json` du dépôt est une copie d'installation figée au 4 novembre. Pour l'état de départ, lire le site en ligne ou, à défaut, le dernier `database/veille/*/publication.json`.

## 9. À reprendre dans la veille du 29 novembre au 5 décembre

| Date | Sujet | Statut au 3 décembre |
| --- | --- | --- |
| 30 nov. | Dîner chez Gérard Larcher avec Gabriel Attal, David Lisnard, Édouard Philippe et Bruno Retailleau : « les divergences demeurent » sur le départage et les débats | Fait vérifié (Public Sénat, 1er déc.), candidat au digest |
| 30 nov. | Les Écologistes annoncent un accord de coalition avec LFI ; Marine Tondelier appelle à le voter | Fait vérifié (InfOccitanie ; Parlons politique), candidat au digest ; fiche déjà annotée (3.3) |
| 1er déc. | Enquête Ifop-Fiducial, baromètre vague 8 | Déjà enquête de référence (3.4) ; candidate au digest |
| 3 déc. | Retrait de Karim Bouamrane, soutien à Raphaël Glucksmann | Fiche déjà mise à jour (3.1) ; fait du digest à saisir |
| 6 déc. | Meeting de Raphaël Glucksmann à Paris, auquel Karim Bouamrane annonce sa présence | À relever après sa tenue |
| 10-15 déc. | Vote des Écologistes (au calendrier) ; Parlement de L'Après les 12 et 13 décembre, vote des adhérents jusqu'au 15 (LCP, 20 nov.) | À relever |

## Mode d'emploi

1. Relire ce rapport ; retirer de `validation.sql` les blocs refusés (chaque bloc renvoie à une ligne du rapport).
2. Fusionner la pull request `veille/2026-11-28` dans `main`.
3. GitHub → Actions → **Importer une veille** : semaine `2026-11-28`, étape `saisie` (contrôle : 6 sources, 5 faits, 15 résultats), puis étape `validation` (contrôle : Bouamrane et Massard « retire », Tondelier « a_confirmer », 29 candidatures, échéance du CESE, 5 faits validés, 15 résultats, sondage « valide »).
