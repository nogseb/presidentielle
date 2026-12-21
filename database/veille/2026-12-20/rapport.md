# Veille Repères 2027 · S51, du lundi 14 au dimanche 20 décembre 2026

Préparée le lundi 21 décembre 2026 par Claude avec le prompt `docs/prompt-veille.md`, à la demande de Sébastien Noguès : reprise de la veille S51 déposée par ChatGPT sur cette branche le 21 décembre (commit `4ca41e4`), veille propre de la période, puis consolidation (section 7). La version de ChatGPT reste consultable dans l'historique Git. Chaque élément retenu a été lu sur sa source le 21 décembre. Candidatures arrêtées au lundi 21 décembre.

Période : semaine ISO, du lundi au dimanche. Cette édition s'importe après la veille S50 (`database/veille/2026-12-13`), préparée le même jour.

État de départ : site en ligne généré le 7 décembre, complété par la veille S50 (28 candidatures, Marine Tondelier retirée le 13 décembre, Enquête électorale Ipsos bva-CESI en référence). La base de test MySQL 8.0 reproduit cet état (migrations, données de référence, sept veilles importées).

## 1. Synthèse

- **Candidatures : 28, dont 1 à confirmer.** Bernard Cazeneuve soutient Raphaël Glucksmann depuis le 18 décembre, sans annonce formelle de retrait ; François Hollande dit ne pas être candidat « aujourd'hui » et décidera fin janvier.
- **À droite et au centre**, Gabriel Attal prend acte le 14 décembre que la primaire n'aura pas lieu et maintient sa candidature.
- **Calendrier** : après la consultation du 15 décembre, Laurent Nuñez annonce une décision « dans les jours qui viennent » ; une majorité des formations demande les 11 et 25 avril.
- **Sondage de référence** : Ifop-Fiducial, vague 9 (terrain du 14 au 16 décembre) : Marine Le Pen de 31,5 à 35,5 %, Jean-Luc Mélenchon de 19 à 21,5 %, David Lisnard de 17 à 23 %.
- **Pas de programme nouveau** vérifié sur source de campagne cette semaine.

## 2. Faits retenus pour le digest (5)

Ordre d'affichage du site : date décroissante ; à date égale, le dernier fait inséré en premier.

| Ordre | Date | Type | Radar | Fait | Candidats liés | Sources |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 20 déc. | calendrier | 2 · signal | Après avoir reçu les formations politiques le 15 décembre, Laurent Nuñez annonce une décision sur les dates de l'élection « dans les jours qui viennent », une majorité demandant de les avancer aux 11 et 25 avril. | — | franceinfo, 20 déc. ; ICI, 20 déc. |
| 2 | 18 déc. | autre | 1 · signal | Bernard Cazeneuve officialise son soutien à la candidature de Raphaël Glucksmann lors d'une conférence de presse commune : « Je ne vais pas me rallier à une ligne que je défends depuis 2022 ». | cazeneuve, glucksmann | LCP, 18 déc. ; Public Sénat, 18 déc. |
| 3 | 16 déc. | autre | 1 · signal | François Hollande déclare ne pas être « aujourd'hui » candidat, annonce sa décision pour la fin janvier et se dit prêt à soutenir Raphaël Glucksmann s'il opère un « rassemblement large ». | glucksmann | LCP, 17 déc. |
| 4 | 16 déc. | sondage | 4 · signal | Ifop-Fiducial publie pour LCI, Le Figaro et Sud Radio une enquête (terrain du 14 au 16 décembre) : Marine Le Pen à 31,5-35,5 %, Jean-Luc Mélenchon à 19-21,5 % et David Lisnard à 17-23 % selon les quatre hypothèses. | le-pen, melenchon, lisnard | Ifop, rapport détaillé ; Commission des sondages, notice 10434 |
| 5 | 14 déc. | primaire | 1 · signal | Gabriel Attal prend acte que la primaire de la droite et du centre n'aura pas lieu (« Les egos ont tué la primaire ») et maintient sa candidature. | attal | LCP, 14 déc. |

Choix éditoriaux :

- **Ordre de priorité du prompt** : trois faits touchant la liste des candidatures ou leur départage (faits 2, 3, 5), une règle de calendrier, un sondage.
- **Fait 1** : la réunion du 15 décembre et l'annonce du 20 sont regroupées ; aucune date n'est encore modifiée.
- **Fait 2** : type « autre » plutôt que « ralliement », Bernard Cazeneuve récusant ce terme ; la conséquence sur sa fiche est traitée en section 3.1.
- **Fait 3** : François Hollande n'a pas de fiche (il ne s'est jamais déclaré) ; le fait éclaire l'espace de la gauche sociale-démocrate et la date de sa décision.
- **Fait 5** : absent de la veille de ChatGPT ; il clôt la question de la primaire suivie depuis novembre.

## 3. Autres mises à jour, jusqu'au 21 décembre

### 3.1 Candidatures et chiffre clé (bloc 1 et bloc 3 de `validation.sql`)

| Objet | En ligne (après S50) | Proposition | Source |
| --- | --- | --- | --- |
| Bernard Cazeneuve | « déclaré » ; note : candidature annoncée selon Toute l'Europe, jugée « pressentie » par Public Sénat le 14 octobre | « à confirmer » ; note sur son soutien à Raphaël Glucksmann sans annonce formelle de retrait | LCP et Public Sénat, 18 déc. |
| Note du chiffre clé | 28 candidatures | Mention du statut à confirmer de Bernard Cazeneuve ; texte resserré (limite de 500 caractères) | — |

Aucune déclaration ni aucun retrait formel relevé du 14 au 21 décembre. François Hollande, sans fiche, ne s'est pas déclaré.

### 3.2 Calendrier (bloc 2)

Les intitulés du premier tour (18 avril) et du second tour (2 mai) signalent le réexamen en cours : « un avancement au 11 avril (au 25 avril) est à l'étude depuis le 9 décembre 2026 ». Dates et statuts inchangés jusqu'à la décision ; si les dates changent, il faudra déplacer les deux tours, le gel des sondages et les échéances calculées (parrainages, liste officielle, campagne officielle).

### 3.3 Sondage de référence (saisie, puis bloc 4)

Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, baromètre vague 9, publié le 16 décembre : terrain du 14 au 16 décembre, 1 605 inscrits extraits d'un échantillon de 1 703 personnes, questionnaire en ligne, méthode des quotas. Résultats lus sur le rapport détaillé de l'institut (en pourcentage des suffrages exprimés).

| Candidat | H1 offre élargie | H2 Philippe et Lisnard | H3 Philippe seul | H4 Lisnard seul | Fourchette saisie |
| --- | --- | --- | --- | --- | --- |
| Marine Le Pen | 31,5 | 33 | 35,5 | 33 | 31,5-35,5 |
| Jean-Luc Mélenchon | 19 | 20 | 21,5 | 21,5 | 19-21,5 |
| David Lisnard | 17 | 18,5 | — | 23 | 17-23 |
| Raphaël Glucksmann | 11,5 | 12 | 15,5 | 15 | 11,5-15,5 |
| Édouard Philippe | 6 | 8 | 16,5 | — | 6-16,5 |
| Gabriel Attal | 3 | — | — | — | 3 |
| Bruno Retailleau | 2,5 | — | — | — | 2,5 |
| Éric Zemmour | 2,5 | 3 | 5 | 2,5 | 2,5-5 |
| Fabien Roussel | 2 | 2,5 | 3 | 3 | 2-3 |
| Dominique de Villepin | 1,5 | 2 | — | — | 1,5-2 |
| Nicolas Dupont-Aignan | 1 | 1 | 2,5 | 2 | 1-2,5 |
| Natacha Polony | 1 | — | — | — | 1 |
| Teddy Riner | 1 | — | — | — | 1 |
| Nathalie Arthaud | 0,5 | — | 0,5 | — | 0,5 |

Autres enquêtes d'intentions de vote de la semaine, non saisies : OpinionWay pour CNews (notice 10433, 15 décembre), YouGov pour Le HuffPost (notice 10436, 17 décembre, terrain du 9 au 15 décembre), Toluna Harris Interactive pour M6, RTL et L'Express (notice 10442, datée du 20 décembre, terrain du 15 au 17 décembre). Cette dernière clôt son terrain un jour après Ifop, mais ses résultats n'ont été lus que sur la notice (section 5).

### 3.4 Débats, programmes, quiz, The Shift Project, biographies

Aucune modification : pas de position datée et sourcée sur les huit débats, pas de programme nouveau, pas de publication du Shift Project liée aux candidats ; biographies toujours absentes pour trois fiches (voir S50).

## 4. Faits écartés

| Date | Fait | Raison |
| --- | --- | --- |
| 15 déc. | Consultation des formations politiques place Beauvau | Regroupée avec l'annonce du 20 décembre (fait 1) |
| 15 déc. | OpinionWay pour CNews | Une seule enquête au digest |
| 17 déc. | YouGov pour Le HuffPost | Une seule enquête au digest ; terrain antérieur à celui d'Ifop |
| 20 déc. | Toluna Harris Interactive, vague 12 | Résultats non relus sur le rapport de l'institut ; à reprendre en S52 |
| 13 déc. | Retrait de Marine Tondelier | Traité en S50 |

## 5. Points à vérifier

- **Toluna Harris Interactive** (notice 10442) : date de première publication (20 ou 21 décembre) et résultats par hypothèse à lire sur le rapport de l'institut ; relevé sur la notice : Marine Le Pen 31-32, David Lisnard 17-18, Jean-Luc Mélenchon 18-19, sur trois hypothèses.
- **Dates du scrutin** : décision annoncée « dans les jours qui viennent » ; mettre à jour le calendrier dès l'annonce officielle.
- **Bernard Cazeneuve** : surveiller une déclaration explicite (retrait ou maintien) pour sortir du statut « à confirmer ».
- **François Hollande** : décision annoncée pour la fin janvier.

## 6. Arbitrages suggérés

- **Bloc 1, statut de Bernard Cazeneuve** : « à confirmer » est retenu parce qu'il soutient un autre candidat sans avoir annoncé de retrait ; ChatGPT proposait de ne rien modifier. Les deux autres options : laisser « déclaré » (retirer le bloc) ou passer à « retiré » si une source le confirme.
- **Bloc 2, intitulés des tours** : à retirer si l'on préfère attendre la décision pour toucher au calendrier.
- **Documents de méthode** : fusionner la pull request n° 9 (`docs/semaines-iso`).

## 7. Analyse de la veille S51 de ChatGPT et consolidation

| Point | ChatGPT | Constat | Suite donnée |
| --- | --- | --- | --- |
| État de départ | Copie du dépôt du 4 novembre ; « production inaccessible » | Le site en ligne était lisible (export du 7 décembre) ; S50 n'était pas encore publiée | Corrigé |
| Faits communs | Dates du scrutin (20 déc.), soutien de Bernard Cazeneuve (18 déc.), Ifop (16 déc.) | Vérifiés et repris (faits 1, 2, 4) | Repris |
| Faits manquants | — | Abandon de la primaire constaté par Gabriel Attal (14 déc.), position de François Hollande (16 déc.) | Faits 5 et 3 |
| Nombre de faits | Trois, « pas de remplissage artificiel » | Deux faits vérifiés de rang prioritaire existaient | Cinq faits |
| Statut de Bernard Cazeneuve | Aucun changement « par inférence » | Prudence légitime ; la fiche « déclaré » devient trompeuse après un soutien public à un autre candidat | « à confirmer », arbitrage en section 6 |
| Source sur les dates | BFMTV | Article non retrouvé par la recherche ; même déclaration chez franceinfo et ICI | franceinfo et ICI |
| Source Ifop | Page de l'institut et notice 10434 | Rapport détaillé de l'institut lu (publié par Sud Radio, commanditaire) ; notice vérifiée | Rapport et notice |
| Sondage de référence | Ifop, sous réserve | Données complètes et vérifiées | Ifop retenu |

**Apport de la veille de ChatGPT.** Elle identifie les trois faits saillants de la fin de semaine (dates du scrutin, soutien de Bernard Cazeneuve, enquête Ifop) avec des sources de rang 3 et 4, propose Ifop comme référence et recense les autres enquêtes de la semaine. Sa prudence sur le statut de Bernard Cazeneuve est fondée. Ses limites : un état de départ erroné pour la quatrième semaine consécutive, trois faits seulement alors que deux faits prioritaires vérifiables manquaient, et une source introuvable par la recherche.

**Apport de cette veille.** Elle part de l'état réel du site complété par S50, ajoute l'abandon de la primaire et la position de François Hollande, met à jour la fiche de Bernard Cazeneuve, le calendrier et le chiffre clé, lit l'enquête Ifop hypothèse par hypothèse sur le rapport de l'institut et livre les fichiers SQL, testés sur MySQL 8.0 avec l'export complet du site.

## 8. Sources (consultées le 21 décembre 2026)

Retenues dans la base :

- franceinfo, « La décision sur les dates de l'élection présidentielle "sera prise dans les jours qui viennent", selon Laurent Nuñez », 20 décembre 2026. https://www.franceinfo.fr/elections/la-decision-de-changer-les-dates-de-la-presidentielle-sera-prise-dans-les-jours-qui-viennent-selon-laurent-nunez_8337624.html
- ICI, « Dates de la présidentielle : "La décision sera prise dans les jours qui viennent", selon Laurent Nuñez », 20 décembre 2026. https://www.ici.fr/infos/politique/dates-de-la-presidentielle-la-decision-sera-prise-dans-les-jours-qui-viennent-selon-laurent-nunez-1637931
- LCP, « Présidentielle 2027: Bernard Cazeneuve officialise son soutien à la candidature de Raphaël Glucksmann », 18 décembre 2026. https://lcp.fr/actualites/presidentielle-2027-bernard-cazeneuve-officialise-son-soutien-a-la-candidature-de
- Public Sénat, « Présidentielle 2027 : « Je suis là pour vous aider », Bernard Cazeneuve pousse Raphaël Glucksmann au rassemblement au-delà de la gauche », 18 décembre 2026. https://www.publicsenat.fr/actualites/politique/presidentielle-2027-je-suis-la-pour-vous-aider-bernard-cazeneuve-pousse-raphael-glucksmann-au-rassemblement-au-dela-de-la-gauche
- LCP, « "Il faut qu'il y ait un rassemblement large": François Hollande fixe ses conditions pour soutenir Raphaël Glucksmann », 17 décembre 2026. https://lcp.fr/actualites/il-faut-qu-il-y-ait-un-rassemblement-large-francois-hollande-fixe-ses-conditions-pour
- Ifop, « Le baromètre des intentions de vote à l'élection présidentielle 2027 – vague 9 », 16 décembre 2026 (rapport détaillé publié par Sud Radio). https://www.sudradio.fr/wp-content/uploads/2026/12/123025-Resultats-detailles-sondage-presidentielle-16-dec-2026.pdf
- Commission des sondages, notice 10434 (Ifop), 16 décembre 2026. https://www.commission-des-sondages.fr/files/notices/2026/decembre/10434-pres-iv-ifop-16-decembre.pdf
- LCP, « Présidentielle: Gabriel Attal prend acte que la primaire n'aura pas lieu et maintient sa candidature », 14 décembre 2026. https://lcp.fr/actualites/presidentielle-gabriel-attal-prend-acte-que-la-primaire-n-aura-pas-lieu-et-maintient-sa

Consultées (non saisies) :

- Commission des sondages, espace des notices et notices 10433 (OpinionWay), 10436 (YouGov) et 10442 (Toluna Harris Interactive). https://www.commission-des-sondages.fr/notices/
- Euronews, « Présidentielle 2027 : Nunez reçoit les partis pour discuter des dates du scrutin », 15 décembre 2026. https://fr.euronews.com/2026/12/15/presidentielle-2027-pourquoi-les-dates-de-lelection-pourraient-etre-avancees
- La Libre Belgique, dossier « Élections en France » (contrôle des candidatures). https://www.lalibre.be/international/europe/elections-france/
- Toute l'Europe, « Présidentielle 2027 : qui sont les principaux candidats déjà déclarés ? » (contrôle des candidatures). https://touteleurope.eu/vie-politique-des-etats-membres/presidentielle-2027-qui-sont-les-candidats-deja-declares
