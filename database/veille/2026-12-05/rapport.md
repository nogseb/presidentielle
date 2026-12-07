# Veille Repères 2027 · semaine du 29 novembre au 5 décembre 2026

Préparée le lundi 7 décembre 2026 par Claude avec le prompt `docs/prompt-veille.md`, à la demande de Sébastien Noguès : une veille indépendante, menée sans lire le rapport de ChatGPT, puis l'analyse et la consolidation de la veille S49 déposée par ChatGPT le 7 décembre sur cette même branche (section 7). La version de ChatGPT reste consultable dans l'historique Git (commit `31018ea`). Chaque élément retenu a été lu sur sa source le 7 décembre, sauf mention contraire.

Digest : du dimanche 29 novembre au samedi 5 décembre 2026, selon la convention en vigueur sur `main` (dimanche-samedi). Le passage aux semaines ISO proposé sur la branche `docs/semaines-iso` n'est pas fusionné ; la question du dimanche 6 décembre est traitée en section 6. Autres mises à jour : tout ce qui est paru depuis la veille précédente, jusqu'au lundi 7 décembre.

État de départ : site en ligne généré le 3 décembre (`site.json`) : digest du 22 au 28 novembre, enquête Ifop-Fiducial de référence (terrain du 27 au 30 novembre), 29 candidatures dont Marine Tondelier « à confirmer », 11 éléments à valider. La base de test MySQL 8.0 reproduit cet état (migrations, données de référence, cinq veilles importées).

## 1. Synthèse

- **Candidatures : 29, inchangées au 7 décembre.** Le retrait de Karim Bouamrane (3 décembre), déjà porté sur sa fiche, entre au digest. Marine Tondelier reste « à confirmer » jusqu'au vote des adhérents écologistes (10-13 décembre).
- **À gauche**, Les Écologistes et La France insoumise annoncent le 30 novembre un projet d'accord de coalition derrière Jean-Luc Mélenchon, soumis au vote des adhérents.
- **À droite et au centre**, le dîner organisé par Gérard Larcher le 30 novembre s'achève sans accord sur le départage ; Gabriel Attal se donne jusqu'à Noël pour en décider.
- **Programme** : Gabriel Attal présente le 2 décembre un livret de 74 engagements (lien de programme proposé à l'arbitrage, section 6).
- **Sondage de référence** : l'Enquête électorale française Ipsos bva-CESI, vague 4 (terrain du 26 novembre au 3 décembre, 12 490 inscrits, publiée le 6 décembre), remplace Ifop-Fiducial : Marine Le Pen de 29,5 à 34 %, Jean-Luc Mélenchon à 17,5 %, David Lisnard de 13,5 à 17 %.

## 2. Faits retenus pour le digest (5)

Ordre d'affichage du site : date décroissante ; à date égale, le dernier fait inséré en premier.

| Ordre | Date | Type | Radar | Fait | Candidats liés | Sources |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 3 déc. | retrait | 1 · course | Karim Bouamrane, maire PS de Saint-Ouen et candidat depuis juin, retire sa candidature et soutient Raphaël Glucksmann, selon lui « le meilleur candidat pour incarner la social-démocratie ». | bouamrane, glucksmann | LCP, 3 déc. |
| 2 | 2 déc. | programme | 3 · engagement | Sous la formule « Prenons un temps d'avance », Gabriel Attal présente un livret programmatique de 70 pages réunissant 74 engagements, sans proposition nouvelle ; il en annonce d'autres et se donne jusqu'à Noël pour « décider d'un mode de départage » à droite et au centre. | attal | LCP, 2 déc. |
| 3 | 1er déc. | sondage | 4 · signal | Ifop-Fiducial publie pour LCI, Le Figaro et Sud Radio une enquête (terrain du 27 au 30 novembre) : Marine Le Pen à 34-39 %, Jean-Luc Mélenchon à 17-21 % et David Lisnard à 15-22 % selon les sept hypothèses. | le-pen, melenchon, lisnard | Ifop, rapport de résultats (déjà en base) |
| 4 | 30 nov. | ralliement | 1 · signal | Marine Tondelier annonce un projet d'accord de « coalition gouvernementale, programmatique, législative » entre Les Écologistes et La France insoumise derrière Jean-Luc Mélenchon, soumis au vote des adhérents écologistes du 10 au 13 décembre. | tondelier, melenchon | LCP, 30 nov. ; LCP, 1er déc. |
| 5 | 30 nov. | primaire | 1 · signal | Le dîner réunissant Gabriel Attal, David Lisnard, Édouard Philippe et Bruno Retailleau autour de Gérard Larcher s'achève sans accord : les divergences « tant sur la méthode de départage que sur la faisabilité de débats préalables » demeurent. | attal, lisnard, philippe, retailleau | Public Sénat, 1er déc. ; LCP, 1er déc. |

Choix éditoriaux :

- **Ordre de priorité du prompt respecté** : trois faits touchant la liste des candidatures ou leur départage (retrait, projet de ralliement, départage à droite), un programme, un sondage. Les quatre faits annoncés en section 9 de la veille précédente sont tous repris.
- **Fait 1** : la fiche de Karim Bouamrane est déjà « retirée » depuis la validation du 3 décembre ; le fait manquait au digest. Citation reprise de LCP.
- **Fait 2** : LCP précise que le livret (tiré à 200 000 exemplaires, quatre parties) ne contient pas de proposition nouvelle et que d'autres suivront. L'échéance de Noël pour le départage, dite le même jour, est rattachée à ce fait plutôt qu'au fait 5.
- **Fait 3** : l'enquête Ifop, déjà enquête de référence depuis le 3 décembre, n'avait pas encore de fait au digest. Elle est préférée à OpinionWay pour RCF Notre Dame et La Vie (2 décembre ; une seule hypothèse, 578 exprimés) et à Cluster17 pour Politico (30 novembre), toutes deux vérifiées sur leur notice (section 4).
- **Fait 4** : type « ralliement » avec portée « signal » au lieu de la règle par défaut « course », car l'accord n'est pas ratifié ; ChatGPT le classait « autre ». Si l'accord est approuvé, la candidature de Marine Tondelier sortira de la liste (section 6).
- **Fait 5** : citation de Gérard Larcher identique chez Public Sénat et LCP. Aucune décision : portée « signal ».
- Aucun des huit débats suivis ne reçoit de position cette semaine.

## 3. Autres mises à jour, jusqu'au 7 décembre

| N° | Objet | En ligne aujourd'hui | Proposition | Source | Bloc de `validation.sql` |
| --- | --- | --- | --- | --- | --- |
| 3.1 | Candidatures | 29 ; Tondelier « à confirmer » ; note du chiffre clé du 3 décembre | Aucune modification : pas de déclaration ni de retrait relevé du 29 novembre au 7 décembre ; vote écologiste non encore tenu | LCP, liste des candidats ; recherches du 7 décembre | — (contrôle final : 29) |
| 3.2 | Sondage de référence | Ifop-Fiducial (27-30 novembre) | Enquête électorale française Ipsos bva-CESI pour le CEVIPOF, la Fondation Jean-Jaurès, l'Institut Montaigne et Le Monde, vague 4 (terrain du 26 novembre au 3 décembre, publiée le 6 décembre ; 12 490 inscrits, bases de 9 102 à 9 376 certains d'aller voter exprimant une intention ; cinq hypothèses ; 15 candidats de la base) | Ipsos, rapport complet ; notice 10415 de la Commission des sondages | saisie, puis 2 |
| 3.3 | Programme de Gabriel Attal | Aucun lien de programme | Lien vers la page « Mon programme » du site de campagne, daté du 2 décembre (présentation du livret). À arbitrer (section 6) | attalpresident.fr/programme (mise à jour du 27 novembre, 173 mesures) ; LCP, 2 déc. | 3 |
| 3.4 | Calendrier | Vote des adhérents écologistes le 13 décembre | Inchangé : l'intitulé couvre déjà l'alternative ; la fenêtre du 10 au 13 décembre figure sur la fiche de Marine Tondelier | LCP, 30 nov. | — |
| 3.5 | Débats, quiz, The Shift Project, biographies | — | Aucune modification : pas de position datée et sourcée sur les huit débats ; aucune nouveauté du Shift Project liée aux candidats ; biographies de Labib, Markovic et Mikolajczak toujours absentes | — | — |

### Enquête 3.2 : résultats par hypothèse

Résultats en pourcentage des suffrages exprimés, lus sur le rapport complet d'Ipsos. Chaque colonne totalise 100.

| Candidat | H1 Attal, Philippe, Retailleau, Lisnard | H2 Philippe, Lisnard | H3 Attal, Lisnard | H4 Philippe, Retailleau | H5 Attal, Retailleau | Fourchette saisie |
| --- | --- | --- | --- | --- | --- | --- |
| Marine Le Pen | 29,5 | 30 | 30,5 | 33,5 | 34 | 29,5-34 |
| Jean-Luc Mélenchon | 17,5 | 17,5 | 17,5 | 17,5 | 17,5 | 17,5 |
| David Lisnard | 13,5 | 15,5 | 17 | — | — | 13,5-17 |
| Raphaël Glucksmann | 11 | 12 | 13 | 13 | 14 | 11-14 |
| Édouard Philippe | 7,5 | 9,5 | — | 12 | — | 7,5-12 |
| Gabriel Attal | 3 | — | 6 | — | 7,5 | 3-7,5 |
| Bruno Retailleau | 3 | — | — | 7 | 9 | 3-9 |
| Éric Zemmour | 3 | 3 | 3 | 3,5 | 3,5 | 3-3,5 |
| Marine Tondelier | 2,5 | 3 | 3 | 3 | 3 | 2,5-3 |
| Dominique de Villepin | 2,5 | 3 | 3,5 | 3,5 | 4 | 2,5-4 |
| Fabien Roussel | 2 | 2 | 2 | 2 | 2 | 2 |
| Nicolas Dupont-Aignan | 2 | 2 | 2 | 2 | 2 | 2 |
| Teddy Riner | 1,5 | 2 | 2 | 2,5 | 3 | 1,5-3 |
| Natacha Polony | 1 | — | — | — | — | 1 |
| Nathalie Arthaud | 0,5 | 0,5 | 0,5 | 0,5 | 0,5 | 0,5 |

Le terrain (clos le 3 décembre) est postérieur à celui d'Ifop (30 novembre) : l'enquête devient la référence selon la règle de l'export (terrain le plus récent). Toluna Harris Interactive a publié le même 6 décembre une enquête dont le terrain se clôt aussi le 3 décembre (2 et 3 décembre, 2 103 inscrits) ; Ipsos est préférée pour la taille de son échantillon et parce que ses résultats ont été lus hypothèse par hypothèse sur le rapport de l'institut (section 5).

## 4. Faits écartés

| Date | Fait | Raison |
| --- | --- | --- |
| 4 déc. | Débat télévisé sur l'intelligence artificielle (BFMTV, sommet Adopt AI) avec Marine Le Pen, Édouard Philippe, Raphaël Glucksmann, Gabriel Attal et Bruno Retailleau ; Jean-Luc Mélenchon et David Lisnard absents | Vérifié (LCP, 4 déc.), mais rang inférieur aux sondages dans l'ordre du prompt ; alternative au fait 3 (section 6) |
| 2 déc. | OpinionWay pour RCF Notre Dame et La Vie, baromètre vague 1 (terrain des 25 et 26 novembre) : Le Pen 33, Mélenchon 16, Lisnard 11, Glucksmann 10 | Retenu par ChatGPT ; chiffres confirmés sur la notice 10406. Une hypothèse, 578 exprimés : une seule enquête au digest (fait 3) |
| 30 nov. | Cluster17 pour Politico (terrain du 24 au 26 novembre, 1 534 inscrits) : Le Pen 28,5, Mélenchon 20, Lisnard 10 en hypothèse 1 | Vérifié sur la notice 10404 ; une seule enquête au digest |
| 2 déc. | Gérard Larcher propose des débats entre les candidats de la droite et du centre | Rattaché au fait 5 (concordant avec ChatGPT) |
| 1er-2 déc. | Difficultés de la campagne de Teddy Riner (parrainage retiré par un maire, démenti d'un retrait) | Aucun changement de statut ; sources secondaires |
| 1er-4 déc. | Série de Toute l'Europe sur l'Europe dans les programmes (Philippe, Mélenchon, Attal, Retailleau) | Analyse de presse, pas un fait de campagne ; Toute l'Europe juge le programme de Bruno Retailleau « encore en cours d'élaboration » |
| 5 déc. | Marine Le Pen dirait que 2027 serait sa dernière candidature | Une seule source, site d'information mineur ; date incertaine (le déplacement à Rome est daté du 6 par d'autres médias). Section 5 |
| 6 déc. | Ipsos (vague 4) et Toluna Harris Interactive (vague 11) publiées | Hors période : référence au 3.2 ; candidates au prochain digest |

## 5. Points à vérifier

- **Toluna Harris Interactive, vague 11** (M6, RTL, L'Express ; terrain des 2 et 3 décembre ; notice 10414 du 6 décembre) : fourchettes relevées sur la notice seulement (Le Pen 31-33, Mélenchon 17-18, Lisnard 16-18). À lire sur le rapport de l'institut avant tout usage.
- **Marine Le Pen et sa « dernière » candidature** : à confirmer par un média de rang 3 et à dater (5 ou 6 décembre).
- **Recommandation de l'Arcom n° 2026-02** (publiée au Journal officiel le 20 novembre, hors période) : ses périodes (à partir du 4 janvier 2027, puis du 16 mars 2027) pourraient entrer au calendrier ; la date du 16 mars est à rapprocher de la liste officielle calculée « au plus tard le 26 mars ». Texte à relire avant toute saisie.
- **Débat sur l'IA du 4 décembre** : source possible de positions datées pour le débat « encadrement-ia » ; à extraire seulement avec citation exacte et source par candidat.
- **Sources de ChatGPT non ouvertes ici** : communiqué de La France insoumise du 30 novembre (son existence est confirmée par LCP), TF1 Info du 1er décembre, RTL du 1er décembre, Le Monde des 1er et 2 décembre (accès payant, exclu par la charte). Aucune n'est nécessaire aux faits retenus.

## 6. Arbitrages suggérés

- **Bloc 3, programme de Gabriel Attal** : la campagne publie une page « Mon programme » (173 mesures) et un livret programmatique de 74 engagements ; LCP note qu'il ne contient pas de proposition nouvelle et que d'autres suivront. Recommandation : lier le programme, comme pour Édouard Philippe (18 novembre) et Jean-Luc Mélenchon (6 novembre), dont les programmes évoluent aussi. Retirer le bloc 3 si l'on attend un programme déclaré complet.
- **Fait 3 ou débat sur l'IA** : la règle de priorité place le sondage Ifop avant le débat du 4 décembre. Si le digest doit éviter un sondage déjà affiché en référence la semaine précédente, remplacer le fait 3 par le débat (type « debat », axe 5, portée « engagement »).
- **Marine Tondelier** : maintenir « à confirmer » jusqu'au résultat du vote. Si l'accord est approuvé, statut « retiré » et fait de ralliement au digest de la semaine concernée ; sinon, statut « déclaré ».
- **Transition vers les semaines ISO** (branche `docs/semaines-iso`, non fusionnée) : si S50 commence le lundi 7 décembre, le dimanche 6 décembre n'est couvert par aucune édition, alors qu'il porte la publication des enquêtes Ipsos et Toluna Harris Interactive et le premier grand meeting de Raphaël Glucksmann. Proposition : une première édition ISO de transition, du dimanche 6 au dimanche 13 décembre (huit jours, dossier `2026-12-13`), signalée comme telle dans son rapport ; les éditions suivantes suivent strictement le lundi-dimanche. Cette édition-ci reste sur l'ancienne convention.

## 7. Analyse de la veille de ChatGPT (S49 déposée le 7 décembre) et consolidation

ChatGPT a déposé sur la branche `veille/2026-12-05` un `rapport.md` seul (quatre faits proposés), sans fichier SQL. Ses sources ont été vérifiées une à une (section 8).

| Point | ChatGPT | Constat | Suite donnée |
| --- | --- | --- | --- |
| Numérotation | « Veille S49, du 29 novembre au 5 décembre » | La semaine ISO 49 va du lundi 30 novembre au dimanche 6 décembre : le libellé mêle les deux conventions | Titre sans numéro ISO ; convention de `main` appliquée |
| État de départ | Copie du dépôt du 4 novembre ; « JSON de production inaccessible » ; Riner et Villepin absents, Ruffin déclaré, sondage Ipsos d'octobre | Faux : le site en ligne (généré le 3 décembre) est lisible ; Riner et Villepin sont en base, Ruffin et Bouamrane retirés, Ifop en référence. Quatrième occurrence | Corrigé ; recommandation réitérée ci-dessous |
| Faits communs | Accord Écologistes-LFI, dîner Larcher, livret d'Attal | Vérifiés et repris (faits 2, 4, 5) | Repris ; formulations resserrées et sourcées |
| Fait sondage | OpinionWay pour RCF Notre Dame et La Vie | Chiffres exacts (notice 10406), mais une hypothèse et une base de 578 exprimés | Remplacé par Ifop (fait 3) |
| Type du fait sur l'accord | « autre », axe 1, signal | Défendable ; « ralliement » en portée « signal » dit mieux l'effet attendu sur la liste | Ralliement, signal |
| Retrait de Karim Bouamrane | Absent | Fait de la période, prioritaire (liste des candidatures) | Fait 1 |
| Débat sur l'IA du 4 décembre | Absent | Vérifié | Écarté pour priorité, alternative au fait 3 |
| Ipsos vague 4 | « Date exacte de première publication à confirmer » | Notice 10415 datée du 6 décembre ; rapport complet lu | Nouvelle référence (3.2) |
| Toluna Harris Interactive vague 11 | Notice du 6 décembre, hors fenêtre | Exact ; terrain clos le 3 décembre comme Ipsos | Point à vérifier (section 5) |
| Notices Cluster17 (10404) et Ifop (10405) | Repérées, non contrôlées | Cluster17 vérifiée (terrain du 24 au 26 novembre) ; Ifop déjà lue sur le rapport de l'institut | Faits écartés (section 4) |
| Titre de la source LCP du 2 décembre | « Gabriel Attal veut un rassemblement 'des sociaux-démocrates jusqu'à la droite républicaine' » | C'est le titre de l'onglet ; le titre de l'article est « "Jusqu'à Noël pour décider": Gabriel Attal fixe une échéance pour la primaire et donne rendez-vous en janvier » | Titre de l'article saisi |
| Sources Le Monde (S8, S9) | Niveau 3 | Accès payant, exclu par la charte ; Public Sénat et LCP couvrent les mêmes faits | Non retenues |
| Larcher et les débats (2 décembre) | Rattachés au dîner du 30 novembre | Concordant | Concordant |

**Apport de la veille de ChatGPT.** Elle a identifié dès le 7 décembre les trois faits structurants de la semaine (accord Écologistes-LFI, dîner chez Gérard Larcher, livret de Gabriel Attal) avec les bonnes dates et une classification prudente de l'accord, non encore ratifié. Elle apporte aussi le recensement des notices de la Commission des sondages de la semaine (Cluster17, Ifop, OpinionWay), les chiffres exacts de l'enquête OpinionWay pour RCF Notre Dame et La Vie, l'adresse du site de campagne de Gabriel Attal et l'idée, juste, de ne pas créer de seconde échéance au calendrier pour le vote écologiste. Ses limites tiennent à un état de départ erroné (copie du 4 novembre), à l'absence du retrait de Karim Bouamrane et du débat sur l'IA, et à des sources payantes ou non citées par leur titre exact.

**Apport de cette veille.** Elle part de l'état réel du site, ajoute le retrait de Karim Bouamrane (seul fait de la semaine touchant directement la liste), vérifie chaque source sur la page de l'éditeur, établit la nouvelle enquête de référence (Ipsos, vague 4) hypothèse par hypothèse, documente le débat sur l'IA et l'enquête Toluna Harris Interactive comme alternatives, contrôle les candidatures jusqu'au 7 décembre et livre les fichiers SQL, testés sur MySQL 8.0 avec l'export complet du site.

Recommandation de méthode, réitérée : le `public/data/site.json` du dépôt est une copie d'installation figée au 4 novembre. Pour l'état de départ, lire le site en ligne (https://nogues.app/presidentielle/data/site.json) ou, à défaut, le dernier `database/veille/*/publication.json`.

## 8. Sources (consultées le 7 décembre 2026)

Retenues dans la base :

- LCP, « Présidentielle 2027: Karim Bouamrane, le maire PS de Saint-Ouen, retire sa candidature et soutient Raphaël Glucksmann », 3 décembre 2026. https://lcp.fr/actualites/presidentielle-2027-karim-bouamrane-le-maire-ps-de-saint-ouen-retire-sa-candidature-et
- LCP, « "Jusqu'à Noël pour décider": Gabriel Attal fixe une échéance pour la primaire et donne rendez-vous en janvier », 2 décembre 2026. https://lcp.fr/actualites/jusqu-a-noel-pour-decider-gabriel-attal-fixe-une-echeance-pour-la-primaire-et-donne
- Ifop, « Baromètre de l'élection présidentielle - vague 8 », décembre 2026 (déjà en base). https://www.ifopgroup.com/wp-content/uploads/2026/12/122961-resultats-ensemble.pdf
- LCP, « Présidentielle 2027: Marine Tondelier annonce un accord avec LFI pour faire gagner Jean-Luc Mélenchon », 30 novembre 2026. https://lcp.fr/actualites/presidentielle-2027-marine-tondelier-annonce-un-accord-avec-lfi-pour-faire-gagner-jean
- LCP, « Présidentielle, législatives, Ukraine, 6e République: ce que contient l'accord entre les insoumis et les écologistes », 1er décembre 2026. https://lcp.fr/actualites/presidentielle-legislatives-ukraine-6e-republique-ce-que-contient-l-accord-entre-les
- Public Sénat, « Primaire de la droite : « Les divergences demeurent », Gérard Larcher ne parvient pas à mettre d'accord Édouard Philippe et David Lisnard », 1er décembre 2026. https://www.publicsenat.fr/actualites/politique/primaire-de-la-droite-les-divergences-demeurent-gerard-larcher-ne-parvient-pas-a-mettre-daccord-edouard-philippe-et-david-lisnard
- LCP, « Présidentielle: pourquoi rien n'a avancé sur le mode de sélection d'un candidat de la droite et du centre, lors du dîner autour de Gérard Larcher », 1er décembre 2026. https://lcp.fr/actualites/presidentielle-pourquoi-rien-n-a-avance-sur-le-mode-de-selection-d-un-candidat-de-la
- Ipsos bva, « Enquête électorale française - Décembre 2026 - Vague 4 », rapport complet. https://www.ipsos.com/sites/default/files/ct/news/documents/2026-12/enquete-electorale-francaise-2026-vague-4-rapport-complet-web.pdf (notice 10415 : https://www.commission-des-sondages.fr/medias/fichiers/open/2444)

Consultées pour les mises à jour et les arbitrages (non saisies comme sources) :

- Campagne de Gabriel Attal, « Mon programme pour la France » (mise à jour du 27 novembre). https://attalpresident.fr/programme
- Public Sénat, « Présidentielle 2027 : Karim Bouamrane retire sa candidature et rallie Raphaël Glucksmann », 3 décembre 2026. https://www.publicsenat.fr/actualites/politique/presidentielle-2027-karim-bouamrane-retire-sa-candidature-et-rallie-raphael-glucksmann
- Public Sénat, « Présidentielle 2027 : que contient l'accord « historique » conclu entre les Écologistes et LFI ? », 1er décembre 2026. https://www.publicsenat.fr/actualites/politique/presidentielle-2027-que-contient-laccord-historique-conclu-entre-les-ecologistes-et-lfi
- Commission des sondages, espace des notices (novembre et décembre 2026) et notices 10404 (Cluster17), 10406 (OpinionWay) et 10414 (Toluna Harris Interactive). https://www.commission-des-sondages.fr/notices/
- OpinionWay, « Baromètre élection Présidentielle 2027 », décembre 2026. https://www.opinion-way.com/fr/publications/barometre-election-presidentielle-2027-2026-24933/
- Toute l'Europe, « Programmes de la présidentielle 2027 : l'Europe des États de Bruno Retailleau », 4 décembre 2026. https://www.touteleurope.eu/?p=329199
- LCP, « Présidentielle 2027: la liste des candidats déclarés et potentiels » (contrôle des candidatures). https://lcp.fr/actualites/presidentielle-2027-la-liste-des-candidats-declares-et-potentiels-444932
- LCP, « Intelligence artificielle: fonction publique, modèle social, Europe... Ce qu'il faut retenir du débat présidentiel sur l'IA », 4 décembre 2026 (fait écarté).

Vérification des sources citées par ChatGPT :

| Réf. | Source | Résultat |
| --- | --- | --- |
| S1 | Communiqué de La France insoumise, 30 nov. | Page non ouverte ; communiqué confirmé par LCP (« se réjouit du projet d'accord historique ») ; texte du protocole publié sur melenchon2027.fr |
| S2 | TF1 Info, 1er déc. | Non ouverte ; contenu concordant avec Public Sénat (Ukraine, OTAN) |
| S3 | attalpresident.fr, actualité du 2 déc. | Existence confirmée par le site de campagne |
| S4 | LCP, 2 déc. | Vérifiée ; titre d'onglet cité au lieu du titre de l'article |
| S5 | OpinionWay, page du baromètre | Vérifiée ; aucune intention de vote sur la page (renvoi au rapport) |
| S6 | Notice 10406 | Vérifiée sur l'espace des notices ; chiffres exacts ; adresse citée non ouverte (format différent de celui du site) |
| S7 | RTL, 1er déc. | Non ouverte ; même citation chez Public Sénat et LCP |
| S8, S9 | Le Monde, 1er et 2 déc. | Accès payant, exclues par la charte |
| S10 | Notice 10404 (Cluster17) | Vérifiée (terrain du 24 au 26 novembre, 1 534 inscrits) |
| S11 | Notice 10405 (Ifop) | Listée au 1er décembre ; résultats lus sur le rapport Ifop |
| S12 | Cluster17, page des sondages | Non nécessaire |

## 9. À reprendre dans l'édition suivante

| Date | Sujet | Statut au 7 décembre |
| --- | --- | --- |
| 6 déc. | Publication de l'Enquête électorale Ipsos (vague 4) et de Toluna Harris Interactive (vague 11) | Ipsos en référence (3.2) ; candidates au digest |
| 6 déc. | Premier grand meeting de Raphaël Glucksmann à Paris | À relever |
| 6 déc. | Natacha Polony dit approcher 300 parrainages (franceinfo) | À vérifier ; pas de décompte officiel avant l'ouverture des parrainages |
| 6 déc. | Marine Le Pen à Rome (Atreju) | À relever si une déclaration de campagne en ressort |
| 10-13 déc. | Vote des adhérents écologistes sur l'accord avec LFI | Au calendrier ; statut de Marine Tondelier à mettre à jour |
| Avant Noël | Mode de départage de la droite et du centre (échéance de Gabriel Attal) | À suivre |

## Mode d'emploi

1. Relire ce rapport ; retirer de `validation.sql` les blocs refusés (chaque bloc renvoie à une ligne du rapport).
2. Fusionner la pull request `veille/2026-12-05` dans `main`.
3. GitHub → Actions → **Importer une veille** : semaine `2026-12-05`, étape `saisie` (contrôle : 7 sources, 5 faits, 15 résultats), puis étape `validation` (contrôle : 29 candidatures, Tondelier « a_confirmer », digest publié, 5 faits validés, 15 résultats, sondage « valide », 4 programmes liés, ou 3 sans le bloc 3).
