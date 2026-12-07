# Repères 2027 — Veille S50 · du 7 au 13 décembre 2026

**Statut : provisoire — ouverture le lundi 7 décembre 2026, collecte du matin (heure de Paris).**  
**Clôture prévue : dimanche 13 décembre à 23 h 59 ; actualisation en édition clôturée le lundi 14 décembre.**  
Convention : semaine ISO 8601, lundi–dimanche inclus. Le numéro S50 désigne la période couverte, non la date de diffusion. Aucun fait futur n'est considéré comme acquis. Rapport à relire ; aucun SQL, import ou déploiement.

La précédente édition a couvert le dimanche 29 novembre–samedi 5 décembre selon l'ancienne convention. Le dimanche 6 décembre est traité en annexe de transition, hors digest S50, sans réécriture des archives.

## 1. Synthèse provisoire

- Le 7 décembre au matin, les chaînes parlementaires retransmettent le grand oral de l'Association de la presse présidentielle consacré à la liberté d'informer.
- La question d'un débat de départage à droite et au centre demeure ouverte ; le 12 janvier est proposé, mais la participation de tous les intéressés n'est pas établie.
- Le vote des adhérents écologistes sur le projet d'accord avec LFI est annoncé du 10 au 13 décembre ; aucune ratification ni aucun retrait n'est présumé.
- Les enquêtes Ipsos et Toluna Harris Interactive rendues publiques le 6 décembre sont documentées séparément, avec leur méthodologie et l'absence de double comptage.
- Le JSON de production a été consulté : il est plus récent que le snapshot GitHub et permet de corriger les incertitudes sur les candidatures et le sondage de référence.

## 2. Faits proposés pour le digest S50

| Date | Type | Axe | Portée | Fait | Candidats concernés | Sources |
|---|---|---:|---|---|---|---|
| 07/12 | debat | 7 · Médias et numérique | signal | L'Association de la presse présidentielle organise à Paris un grand oral sur l'indépendance de l'information, retransmis sur LCP et Public Sénat ; huit candidats sont annoncés pour des entretiens individuels. | philippe, villepin, attal, glucksmann, zemmour, retailleau, le-pen, melenchon | S1, S2, S3 |

Choix de l'axe 7 : le sujet est le rapport de la présidence à la presse, et non l'un des huit débats thématiques actuellement référencés. Portée « signal » : l'événement est un forum de campagne, pas un engagement commun. Les premiers entretiens sont confirmés par le direct ; la présence de chacun et les déclarations exactes seront revérifiées à la clôture. **Un seul fait à ce stade**, sans compléter artificiellement jusqu'à cinq.

## 3. Autres mises à jour proposées

### 3.1 Contrôle de l'état réel du projet (7 décembre)

| Élément | Snapshot GitHub `main` | JSON effectivement servi |
|---|---|---|
| Généré le | 4 novembre 2026, 01:23:21 +01:00 | 3 décembre 2026, 10:33:49 +01:00 |
| Phase | `declares` | `declares` |
| Dernier digest publié | 25–31 octobre | 22–28 novembre |
| Fiches de candidatures | 30 | 29 : 28 `declare`, 1 `a_confirmer` (Tondelier) |
| Sondage de référence | Ipsos bva-CESI pour Le Parisien, terrain 21–22 octobre | Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, terrain 27–30 novembre, 1 694 inscrits |
| Biographies absentes | labib, markovic, mikolajczak | mêmes trois |
| Débats suivis | huit | mêmes huit ; aucune position publiée dans les huit matrices |

Le JSON de production confirme les slugs `riner` et `villepin` (déclarés). Les retraits de François Ruffin, Karim Bouamrane et Lydie Massard sont explicites dans `meta.chiffre_note` ; leurs fiches ne figurent plus dans la liste publique. N'ajouter ni ne retirer une seconde fois ces personnes. La fiche de Gabriel Attal conserve `prog: null` : revoir à la clôture les propositions du livret publié le 2 décembre, déjà documentées dans S49.

Le digest du 29 novembre au 5 décembre n'est pas encore affiché dans la production contrôlée ; le rapport existe dans la [PR #8](https://github.com/nogseb/presidentielle/pull/8), encore distinct de cette édition. Aucun rattrapage de semaines antérieures demandé. Le JSON n'exporte que le dernier digest : on ne peut pas déduire de son âge seul quelles éditions ont été saisies en base.

### 3.2 Candidatures, règles et calendrier

| Domaine | Situation en ligne / proposition | Source |
|---|---|---|
| Candidatures | Tondelier reste `a_confirmer`. Le projet d'accord du 30/11 n'est pas une ratification. Pas de changement de statut à ce stade. | S4 |
| Vote écologiste | Échéance du 13/12 déjà présente ; préciser la fenêtre 10–13 décembre si la relecture la valide, sans doublon. | S4, production |
| Départage droite-centre | Le 7/12, Gabriel Attal confirme devant l'APP souhaiter un débat à quatre le 12 janvier ; participation de David Lisnard non établie. L'appel initial date du 05/12 et les trois accords rapportés du 06/12 ; ne pas transformer cette proposition en primaire ni en rendez-vous ferme. | S2, S11, S12 |
| Liberté de la presse | Grand oral du 7/12 : documenter les positions à partir des interventions intégrales après le direct ; ne pas attribuer à des candidats absents ou non encore entendus de positions par inférence. | S1–S3 |
| Grand Oral de la Jeunesse | **Ne se tient pas le 7 décembre au soir.** Le communiqué des chaînes parlementaires annonce son report au vendredi 15 janvier 2027. Proposer le 15/01 au calendrier en statut `annonce`, axe 8, portée `signal`, après confirmation de l'organisation ; aucun résultat de débat aujourd'hui. | S3 |
| Règles/institutions | Aucun changement de date des tours ou des modalités de candidature confirmé dans la collecte du matin. Les échéances calculées restent calculées. | production |

### 3.3 Programmes, débats et quiz

Le grand oral porte notamment sur le fonctionnement de la présidence et la presse. Les interventions reprises par Public Sénat comportent des prises de position explicites sur l'audiovisuel public et les conférences de presse, mais ces sujets ne correspondent pas directement aux huit débats du site. Ne pas déduire de cran pour le nucléaire, la mobilité thermique, les centres de données, l'encadrement de l'IA, le cloud souverain, le budget de la culture, les revenus des artistes ou l'agrément de l'enseignement supérieur privé. Revoir à la clôture les déclarations/programmes originaux, et envisager un débat supplémentaire seulement si les positions sont suffisamment documentées et équilibrées. Aucune modification du quiz.

### 3.4 Sondages

Les deux sondages du 6 décembre sont **hors période S50** ; voir l'annexe. Le rapport de Toluna daté du 7 décembre permet de vérifier l'enquête déjà publiée par le commanditaire le 6, et non de créer un nouveau sondage ou un second fait de digest. Aucune nouvelle enquête d'intentions de vote au premier tour dont la première publication est établie le 7 décembre n'a été retenue lors de cette collecte.

### 3.5 Biographies à compléter — propositions de rédaction

Les trois absences sont confirmées en production. Il s'agit de données de référence préexistantes, pas d'événements de S50. Rédactions proposées, à valider et à sourcer avec les pages d'origine ; aucune date de naissance complète n'est inventée.

| Slug | Biographie proposée | Source |
|---|---|---|
| labib | Conductrice de bus en région parisienne et militante du NPA-Révolutionnaires. Elle a conduit la liste de cette formation aux élections européennes de 2024 et représente le parti pour la présidentielle de 2027. | S15, S16 |
| markovic | Cofondatrice du Parti animaliste en 2016, ancienne psychologue. Elle a exercé des mandats municipaux dans le 18e arrondissement et au Conseil de Paris entre 2014 et 2020, avant sa désignation présidentielle en octobre 2026. | S17 |
| mikolajczak | Ingénieur formé à l'ICAM de Lille, il a travaillé sur des projets territoriaux d'énergies renouvelables. Engagé dans Équinoxe depuis 2024, il a notamment été responsable de son groupe local dans le 5e arrondissement de Paris. | S18 |

La page officielle Équinoxe n'indique pas sa date de publication : l'enregistrer comme fiche consultée le 07/12 (date de publication laissée inconnue), et non comme fait nouveau du 7 décembre.

### 3.6 The Shift Project

Aucune nouvelle publication spécifiquement reliée à la présidentielle et vérifiée pour cette première journée n'a été retenue ; couverture provisoire, à reprendre en fin de semaine. Les dispositifs et chantiers déjà affichés ne doivent pas être recréés.

## 4. Annexe de transition — dimanche 6 décembre 2026 (hors S50)

La date du fait ou de première publication prévaut sur une reprise le lundi. Ces événements ne doivent pas être intégrés au digest S50 comme s'ils s'étaient produits le 7 décembre. Ils sont documentés pour éviter une rupture d'information lors du changement de convention.

| Date du fait | Domaine | Fait / proposition de suivi | Sources |
|---|---|---|---|
| 06/12 | Opinion | Publication Ipsos bva-CESI de la vague 4 de l'enquête électorale française, pour CEVIPOF, Fondation Jean-Jaurès, Institut Montaigne et Le Monde. Notice 10415. | S5–S6 |
| 06/12 | Opinion | Première diffusion de la vague 11 Toluna Harris Interactive pour M6, RTL et L'Express ; rapport de l'institut daté du 07/12. Notice 10414. | S7–S9 |
| 06/12 | Candidatures / soutiens | Guillaume Kasbarian et Nicolas Metzdorf, députés du groupe EPR, annoncent soutenir David Lisnard. Aucun changement du statut de candidature de Lisnard, déjà déclaré. | S10–S13 |
| 06/12 | Départage | Philippe, Attal et Retailleau donnent leur accord de principe à un débat en janvier, selon AFP. David Lisnard reste à confirmer. L'appel initial de 187 parlementaires est paru le 05/12, sous l'ancienne convention. | S11–S12 |
| 06/12 | Campagne | Premiers grands meetings de Raphaël Glucksmann à Paris et Fabien Roussel à Avion (Pas-de-Calais). | S14, S19 |
| 06/12 | Campagne / Europe | Marine Le Pen intervient à Rome lors du festival Atreju de Fratelli d'Italia. Ne pas en déduire un accord électoral ou programmatique. | S20 |

### Deux enquêtes de premier tour, à comparer avant remplacement du sondage de référence

| Institut · commanditaires | Première diffusion / terrain | Base et méthode | Indications de premier tour (hypothèses distinctes) |
|---|---|---|---|
| Ipsos bva-CESI · CEVIPOF, Fondation Jean Jaurès, Institut Montaigne et Le Monde | 06/12 (notice : diffusion prévue à 18 h) ; terrain 26/11–03/12 | 12 490 inscrits ; 9 102 à 9 376 intentions exprimées selon hypothèse ; en ligne, quotas/redressement. Notice 10415, tableau de marges pour base 9 376 : ±0,3 à ±1 point pour les scores de 2–50 %. | Mélenchon : 17,5 % dans les cinq hypothèses ; Lisnard : 13,5–17 % dans les trois où il est testé. |
| Toluna Harris Interactive · M6, RTL et L'Express | 06/12 ; terrain 02–03/12 ; publication de l'institut 07/12 | 2 435 adultes dont 2 103 inscrits ; bases 1 393–1 415 exprimés au premier tour ; en ligne, quotas/redressement ; marges ±1,4 à ±2,9 points au premier tour. Notice 10414. | Le Pen : 31–33 % ; Mélenchon : 17–18 % ; Lisnard : 16–18 % ; Glucksmann : 9–11 %, selon six hypothèses. |

Dans l'hypothèse Toluna incluant Édouard Philippe et Marine Tondelier, sans Gabriel Attal, Lisnard et Mélenchon sont tous deux à 18 % ; cette égalité dans une configuration ne prouve pas une qualification et l'incertitude doit rester explicite. Les éventuelles fourchettes de scores correspondent à la variation des hypothèses, **pas** aux marges d'erreur. Les dates de terrain ne sont pas les dates de publication.

Le sondage Ifop-Fiducial déjà en production est plus ancien. Proposer une décision à la clôture sur le choix du sondage de référence (récence, échantillon, comparabilité, exhaustivité des résultats par candidat) et vérifier les tableaux complets avec les slugs de production. Pas d'import ni de moyennage des instituts. Pas de pronostic.

## 5. Faits écartés, points à vérifier et agenda

- Les reprises médiatiques du lundi concernant les soutiens déclarés et les meetings du dimanche ne sont pas de nouveaux faits S50.
- Les déclarations du 5 décembre de Marine Le Pen concernant une éventuelle candidature après 2027 sont antérieures à la période ; pas de retrait de sa candidature actuelle.
- Les baromètres d'opinion ne portant pas sur des intentions de vote au premier tour ne remplacent pas le sondage de référence.
- Les propos de candidats non encore interrogés au grand oral et les prises de position sans source complète restent à vérifier.
- Contrôle des sources institutionnelles, de la couverture de campagne et de The Shift Project non exhaustif à l'ouverture ; à compléter à la clôture.

| Date | Échéance / point à contrôler | Statut |
|---|---|---|
| 07/12 | Fin du grand oral APP ; relever les déclarations dans les rediffusions intégrales | En cours lors de la collecte du matin |
| 10–13/12 | Vote des adhérents des Écologistes sur le projet d'accord avec LFI ; rechercher le communiqué de résultat et ses conséquences éventuelles | Annoncé (S4) |
| 12/01/2027 | Débat droite-centre évoqué le 7/12 | Proposition, non confirmé à quatre (S2, S12) |
| 15/01/2027 | Grand Oral de la Jeunesse reporté | Annoncé (S3) |

## 6. Arbitrages et statut de livraison

- Choisir à la clôture au maximum cinq faits S50, avec axe et portée, sur les seules dates du 7 au 13 décembre.
- Mises à jour hors digest à étudier : trois biographies ; choix du sondage de référence ; calendrier (vote déjà existant, grand oral de janvier) ; éventuelle documentation de nouvelles propositions, sans modification directe des contenus publiés.
- L'éventuel élargissement du comparateur exige le contrôle du critère des groupes parlementaires ou des trois enquêtes récentes ; aucune décision automatique.
- Le lundi 14 décembre, reprendre cette même branche et cette même PR, ajouter les faits vérifiés jusqu'au dimanche 13, puis remplacer le statut provisoire par « clôturé ». Conserver l'annexe de transition et préserver les ajouts humains.
- Aucun SQL, aucun changement du site, aucun import ni validation. L'export GitHub est ancien par rapport à la production ; le contrôle anti-doublon a été réalisé sur le JSON servi, mais ne permet pas de contrôler les éléments non publiés en base.

## 7. Sources et traçabilité

Toutes consultées le 7 décembre 2026 (sauf les dates de publication indiquées). Niveaux d'après le prompt de veille ; les communiqués des chaînes parlementaires sont des sources de l'organisateur pour les événements qu'elles retransmettent.

- S1 — N3, 07/12, LCP, [Évènements - Présidentielle 2027, les candidats face aux journalistes de la presse présidentielle](https://lcp.fr/programmes/evenements/presidentielle-2027-les-candidats-face-aux-journalistes-de-la-presse).
- S2 — N3, 07/12, Public Sénat, [EN DIRECT- Grand oral des candidats : « Son projet n’est pas abouti », affirme Bruno Retailleau à propos de David Lisnard](https://www.publicsenat.fr/actualites/politique/en-direct-suivez-le-grand-oral-des-candidats-a-la-presidentielle-sur-la-liberte-dinformer) (titre évolutif du direct, relevés de la matinée).
- S3 — N3, 04/12, Public Sénat (communiqué), [Evénement : Les candidats face à la presse présidentielle - Lundi 7 décembre en direct sur les chaînes parlementaires](https://pro.publicsenat.fr/actualites/presidentielle-2027-une-matinee-de-debats-avec-les-candidats-et-l-app-lundi-7-decembre-en-direct-sur-les-chaines-parlementaires).
- S4 — N2, 30/11, LFI, [Communiqué - Un projet d’accord historique entre la France insoumise et les Écologistes](https://lafranceinsoumise.fr/2026/11/30/communique-un-projet-daccord-historique-entre-la-france-insoumise-et-les-ecologistes/).
- S5 — N4, 06/12, Ipsos, [Présidentielle 2027 : Marine Le Pen en tête des intentions de vote, Mélenchon et Lisnard progressent](https://www.ipsos.com/fr-fr/presidentielle-2027-intentions-de-vote-enquete-electorale-decembre-2026).
- S6 — N1, 06/12, Commission des sondages, [10415 Pres Enquete électorale V4 IPSOS BVA 6 décembre](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10415-pres-enquete-electorale-v4-ipsos-bva-6-decembre.pdf), pp. 2–4 et résultats du rapport.
- S7 — N4, 07/12, Toluna Harris Interactive, [Intentions de vote à l’élection présidentielle 2027 – Vague 11](https://tolunacorporate.com/fr/intentions-de-vote-a-lelection-presidentielle-2027-vague-11/).
- S8 — N1, 06/12, Commission des sondages, [10414 Pres IV TOLUNA HARRIS INTERACTIVE RTL 6 decembre](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10414-pres-iv-toluna-harris-interactive-rtl-6-decembre.pdf), méthodologie p. 3 et hypothèses premier tour pp. 40–55.
- S9 — N3, 06/12, RTL (commanditaire), [SONDAGE RTL - Présidentielle 2027 : Lisnard au coude-à-coude avec Mélenchon au premier tour, à jeu égal avec Le Pen au second en cas de qualification](https://www.rtl.fr/actu/politique/sondage-rtl-presidentielle-2027-lisnard-au-coude-a-coude-avec-melenchon-au-premier-tour-a-jeu-egal-avec-le-pen-au-second-en-cas-de-qualification-7900704275).
- S10 — N3, 07/12, LCP, [Présidentielle: le député et ancien ministre macroniste Guillaume Kasbarian rejoint les rangs de David Lisnard](https://lcp.fr/actualites/presidentielle-le-depute-et-ancien-ministre-macroniste-guillaume-kasbarian-rejoint-les).
- S11 — N3, 06/12, Le Parisien/AFP, [Présidentielle 2027 : 187 parlementaires appellent à un débat entre les candidats de la droite et du centre](https://www.leparisien.fr/elections/presidentielle/presidentielle-2027-187-parlementaires-appellent-a-un-debat-entre-les-candidats-de-la-droite-et-du-centre-06-12-2026-HUCYUMPBDJDWHE4OP55KZVNBJY.php).
- S12 — N3, 06/12, Le Figaro/AFP, [Présidentielle 2027 : après l’appel de 200 parlementaires, Philippe, Attal et Retailleau donnent leur accord pour un débat](https://www.lefigaro.fr/elections/presidentielles/presidentielle-philippe-attal-et-retailleau-d-accord-pour-debattre-20261206).
- S13 — N3, 07/12, Les Nouvelles Calédoniennes/Outremers360, [Présidentielle 2027 : Nicolas Metzdorf annonce son soutien à David Lisnard](https://www.lnc.nc/article/presidentielle-2027-nicolas-metzdorf-annonce-son-soutien-a-david-lisnard).
- S14 — N3, 06–07/12, Le Monde, [EN DIRECT, présidentielle 2027](https://www.lemonde.fr/politique/live/2026/12/06/en-direct-presidentielle-2027-suivez-la-campagne-du-decryptage-de-notre-enquete-electorale-au-premier-meeting-de-raphael-glucksmann_6818550_823448.html) (direct évolutif ; contexte des meetings du 6/12 et première diffusion Ipsos confirmée).
- S15 — N2, 14/07/2026, NPA-Révolutionnaires, [Dans le Lyon Bondy Blog — Selma Labib : « C’est nous qui produisons tout, donc c’est à nous de décider de tout dans cette société »](https://npa-revolutionnaires.org/articles/dans-le-lyon-bondy-blog-selma-labib-cest-nous-qui-produisons-tout-donc-cest-a-nous-de-decider-de-tout-dans-cette-societe).
- S16 — N2, fiche européennes 2024, NPA-Révolutionnaires, [1. Selma Labib](https://npa-revolutionnaires.org/europeennes2024/nos-candidats/1-selma-labib/).
- S17 — N2, 02/10, Parti animaliste, [Mira Markovic représentera le Parti animaliste à la présidentielle](https://parti-animaliste.fr/news/communique-de-presse/mira-markovic-representera-le-parti-animaliste-a-la-presidentielle).
- S18 — N2, page de présentation non datée, Parti Équinoxe, [Qui est Antoine Mikolajczak ?](https://parti-equinoxe.fr/qui-est-antoine-mikolajczak/).
- S19 — N2, événement daté du 06/12, site de campagne, [Grand meeting national de Fabien Roussel](https://www.fabienroussel2027.fr/events/495hCFEOBDycHMrhe5cSw0/grand-meeting-national-de-fabien-roussel).
- S20 — N3, 06/12, Euronews, [Invitée de Giorgia Meloni, Marine Le Pen étrille l'UE "technocratique" et défend une "Renaissance" de l'Europe](https://fr.euronews.com/2026/12/06/invitee-de-giorgia-meloni-marine-le-pen-etrille-lue-technocratique-et-defend-une-renaissan).
- Données du projet : [site.json en production](https://nogues.app/presidentielle/data/site.json) (lu directement le 07/12, empreinte `d559800aca82bc9fb06eb0e31011277a8c77518bd463aae51fd0c1fc2dd9d3af`) ; [snapshot GitHub](https://github.com/nogseb/presidentielle/blob/main/public/data/site.json) ; docs de veille et de saisie ; [PR #9, convention ISO](https://github.com/nogseb/presidentielle/pull/9).

**Contrôle de remise :** période ISO et statut provisoire explicites, un fait proposé (plafond de cinq), axes/portées et dates renseignés, dates de première diffusion distinguées, données de production contrôlées. Couverture partielle et futur séparé. Aucun SQL produit, conformément au périmètre Markdown de l'automatisation.
