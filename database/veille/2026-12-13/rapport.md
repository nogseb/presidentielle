# Repères 2027 — Veille S50 · du 7 au 13 décembre 2026

**Édition clôturée le 14 décembre 2026 — à valider humainement.** Semaine ISO lundi–dimanche. Couverture documentaire partielle ; aucun import ni SQL. L'édition d'ouverture est conservée intégralement en annexe pour préserver les ajouts existants.

## 1. Synthèse
- Le 13 décembre, les Écologistes ratifient l'accord avec LFI à 67 % des suffrages exprimés ; Marine Tondelier annonce son retrait.
- Le décret du 9 décembre, publié le 10, modifie les modalités des parrainages et des procurations.
- Elabe publie le 12 décembre cinq configurations de premier tour, avant le résultat du vote écologiste.
- Odoxa et OpinionWay publient également des intentions de vote pendant la semaine.
- Le grand oral de la presse présidentielle s'est tenu le 7 décembre.

## 2. Faits retenus (quatre)
| Date | Type | Axe | Portée | Fait | Candidats | Sources |
|---|---|---|---|---|---|---|
| 13/12 | ralliement | 1 | course | Les adhérents des Écologistes approuvent à 67 % des suffrages exprimés l'accord avec LFI ; Marine Tondelier annonce son retrait au profit de Jean-Luc Mélenchon. | tondelier, melenchon | C1–C3 |
| 12/12 | sondage | 4 | signal | Elabe mesure Marine Le Pen à 30–38,5 %, Jean-Luc Mélenchon à 17–20 % et David Lisnard à 14,5–21 % dans les configurations où chacun est testé. | le-pen, melenchon, lisnard | C6–C8 |
| 10/12 | institutions | 2 | course | Le décret du 9 décembre est publié : il autorise les parrainages électroniques à compter du 1er janvier 2027 et fixe une échéance pour les demandes de procuration. | — | C4–C5 |
| 07/12 | debat | 7 | signal | L'Association de la presse présidentielle réunit huit candidats pour des entretiens consacrés à la liberté d'informer, diffusés par les chaînes parlementaires. | philippe, villepin, attal, glucksmann, zemmour, retailleau, le-pen, melenchon | C9 |

Axe 7 pour le grand oral, consacré aux médias et non à un débat existant ; portée signal car aucun engagement collectif. Portée course pour le décret car il modifie les règles pratiques du scrutin. Le retrait et le ralliement sont regroupés pour éviter un doublon.

## 3. Mises à jour proposées
| Domaine | Situation / proposition | Sources |
|---|---|---|
| État du projet | Snapshot main du 4 novembre, phase declares, dernier digest 25–31 octobre, 30 fiches, huit débats, Ipsos terrain 21–22 octobre. Le JSON de production n'a pas pu être relu le 14/12 ; le relevé du 7/12 (export du 3/12, digest 22–28 novembre, 29 fiches, Ifop terrain 27–30 novembre) reste historique et non une confirmation actuelle. | dépôt, annexe |
| Candidatures | Proposer statut retire pour tondelier, date 13/12, et soutien à melenchon. Vérifier avant saisie si déjà intégré. Ne pas modifier les autres statuts par inférence. | C1–C3 |
| Calendrier | Marquer le vote écologiste comme fait ; ajouter la possibilité électronique au 01/01/2027 et documenter la date limite des procurations. Le décret ne convoque pas les électeurs. | C4–C5 |
| Règles | Envoi postal des parrainages toujours possible ; authentification FranceConnect+. Suppression de l'envoi à domicile des bulletins. Procurations au plus tard le vendredi précédent à minuit, applicable aux scrutins dont le premier tour est postérieur au 1er avril 2027. | C4–C5 |
| Programmes | Meeting Lisnard du 13/12 signalé par le replay du Figaro ; vérifier les mesures nouvelles dans le discours intégral avant de les saisir. Piste de plan Le Pen du 8/12 à vérifier sur source de campagne. | C12–C13 |
| Débats | Aucun nouveau cran suffisamment vérifié pour les huit débats existants. Le grand oral fournit une piste de débat sur l'audiovisuel public ; documenter les positions contradictoires avant création. | C9 |
| Shift Project | Aucun fait directement lié à la présidentielle établi dans la recherche effectuée ; couverture non exhaustive. | — |
| Biographies | Conserver les trois propositions labib, markovic, mikolajczak de l'ouverture (annexe), vérifier si elles sont encore manquantes. | annexe |

### Sondage de référence proposé : Elabe pour BFMTV / La Tribune Dimanche
Publication 12/12, terrain en ligne 10–11/12, quotas, 1 506 adultes résidant en France hexagonale dont 1 420 inscrits ; intentions parmi les inscrits ayant l'intention de voter, marges annoncées ±1,1 à ±3,4 points. Rapport p. 7 : fourchettes sur cinq configurations, uniquement quand la personnalité est testée.

| Personnalité | Min–max (%) |
|---|---:|
| Nathalie Arthaud | 1–1,5 |
| Fabien Roussel | 1,5–3 |
| Jean-Luc Mélenchon | 17–20 |
| Marine Tondelier | 1,5 |
| Raphaël Glucksmann | 11,5–17 |
| François Hollande | 8 |
| Natacha Polony | 1,5 |
| Teddy Riner | 1,5 |
| Dominique de Villepin | 2 |
| Gabriel Attal | 3 |
| Édouard Philippe | 6,5–15,5 |
| Bruno Retailleau | 2,5 |
| David Lisnard | 14,5–21 |
| Nicolas Dupont-Aignan | 3–3,5 |
| Marine Le Pen | 30–38,5 |
| Éric Zemmour | 3–4 |

Ces fourchettes ne sont pas des marges d'erreur. Le terrain précède le résultat écologiste. Hollande est testé sans que cela établisse une candidature ; ne pas créer de fiche pour ce motif. Vérifier les slugs et la capacité du modèle à représenter les personnalités retirées ou non déclarées avant import. Aucun score absent assimilé à zéro.

Autres enquêtes : Odoxa (8/12, terrain 2–3/12, 1 202 inscrits, bases premier tour 881–929, marges annoncées ±1,4–3,3 points ; notice 10419) ; OpinionWay PrésiTrack (10/12, notice 10424, rapport institut identifié ; dépouillement complet restant). Ifop LCI (notice 10423) reste à vérifier avec la publication institut. Ne pas moyenner ces enquêtes ni en tirer un pronostic.

## 4. Faits écartés
- Odoxa et OpinionWay : conservés dans le suivi des sondages, préférence éditoriale pour une enquête récente dans le digest.
- Vote écologiste ouvert le 10 : regroupé avec le résultat du 13.
- Sondages du 6 décembre : hors S50, annexe de transition conservée.
- Baromètres de popularité et potentiel électoral : ne sont pas des intentions de vote au premier tour.
- Déclarations et meetings sans mesure nouvelle vérifiée : pas de fait programmatique ajouté.

## 5. Points à vérifier
- Production inaccessible lors de cette collecte : anti-doublon définitif impossible ; semaines manquantes du snapshot à signaler sans rattrapage. S49 et S50 ont des rapports distincts, pas de preuve de publication en base.
- Taux de participation écologiste : Public Sénat indique 80 %, LCP et TF1 75 % ; retenir seulement les 67 % concordants dans le digest. Retrouver le communiqué original du parti.
- Dates précises des départs et soutiens de Jadot et Iordanoff ; ne pas les dater à partir de la seule reprise du 13.
- Confirmer le débat droite-centre du 12 janvier et ses participants ; le Grand Oral jeunesse du 15 janvier reste annoncé.
- Vérifier les sources primaires des programmes, les positions des huit débats, les publications Shift, les autres institutions et les biographies ; recherche non exhaustive.
- Schéma SQL et migrations non intégralement relus ; aucun SQL demandé ni généré.

## 6. Arbitrages
Proposer Elabe comme référence sous réserve de contrôle de production et de représentation des candidats testés. Ne pas changer le comparateur sans vérifier trois enquêtes complètes et le critère parlementaire. Aucun nouveau débat ni erratum définitif. Le décret justifie une actualisation de la méthode et du calendrier, sans modifier les dates des tours annoncées. Ne pas importer avant validation humaine.

## 7. Sources de clôture (consultées le 14/12/2026)
- C1 — N3, 13/12, [Présidentielle 2027: les Écologistes approuvent leur accord de coalition avec La France insoumise à 67%](https://lcp.fr/actualites/presidentielle-2027-les-ecologistes-approuvent-leur-accord-de-coalition-avec-la-france), LCP.
- C2 — N3, 13/12, [Présidentielle 2027 : les Écologistes valident leur ralliement à la candidature de Jean-Luc Mélenchon, 67% des militants approuvent l'accord proposé par Marine Tondelier](https://www.rtl.fr/actu/politique/presidentielle-2027-les-ecologistes-valident-leur-ralliement-a-la-candidature-de-jean-luc-melenchon-67-des-militants-approuvent-l-accord-propose-par-marine-tondelier-7900706887), RTL.
- C3 — N3, 13/12, [Présidentielle 2027 : "Un moment puissant et un tournant dans la campagne", les Écologistes disent oui au ralliement avec LFI](https://www.tf1info.fr/politique/elections/presidentielle/video-presidentielle-2027-marine-tondelier-les-ecologistes-disent-oui-au-ralliement-avec-lfi-2481630.html), TF1.
- C4 — N1, 10/12, [Décret n° 2026-1137 du 9 décembre 2026 relatif à l'élection du Président de la République et au vote par procuration](https://www.legifrance.gouv.fr/eli/decret/2026/12/9/INTP2628197D/jo/texte).
- C5 — N1, 09/12, [Compte rendu du Conseil des ministres du 09 décembre 2026](https://www.info.gouv.fr/conseil-des-ministres/compte-rendu-du-conseil-des-ministres-du-09-12-2026).
- C6 — N4, 12/12, [Les Français et l’élection présidentielle 2027](https://elabe.fr/presidentielle-2027-decembre/).
- C7 — N4, [rapport Elabe du 12/12](https://elabe.fr/fichier-pdf/13479-20261212_elabe_bfmtv_la-tribune-dimanche_les-francais-et-lelection-presidentielle-2027/), pp. 2, 7.
- C8 — N1, [notice 10430](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10430-pres-les-francais-et-l-election-presidentielle-elabe-12-decembre.pdf).
- C9 — N3, 07/12, [Présidentielle 2027 : ce qu’il faut retenir du grand oral des candidats sur la liberté d’informer](https://www.publicsenat.fr/actualites/politique/en-direct-suivez-le-grand-oral-des-candidats-a-la-presidentielle-sur-la-liberte-dinformer).
- C10 — N4, 08/12, [Aujourd’hui, David Lisnard battrait Marine Le Pen au second tour](https://www.odoxa.fr/sondage/aujourdhui-david-lisnard-battrait-marine-le-pen-au-second-tour/), et [notice 10419](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10419-pres-iv-odoxa-8-decembre.pdf).
- C11 — N4, 10/12, [PrésiTrack, cinquième vague](https://www.opinion-way.com/wp-content/uploads/2026/12/OpinionWay-pour-Les-Echos-et-Radio-Classique-Barometre-Presitrack-2027-Vague-5-10-decembre-2026.pdf), [notice 10424](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10424-pres-presitrack-vague-5-opinionway-10-decembre.pdf), [catalogue des notices](https://www.commission-des-sondages.fr/notices/).
- C12 — N3, [Le Figaro, vidéos politiques](https://video.lefigaro.fr/figaro/politique), index du 13/12, piste à approfondir.
- C13 — [Jeu de données - Programmes présidentielle 2027 : qui a publié son programme, quand, et les mesures par thème (Swipe Your President)](https://www.data.gouv.fr/datasets/programmes-presidentielle-2027-qui-a-publie-son-programme-quand-et-les-mesures-par-theme-swipe-your-president), 11/12, piste secondaire, non utilisée pour attribuer une mesure.

---

## Annexe — archive intégrale de l'édition provisoire du 7 décembre (non normative)

Les statuts et échéances ci-dessous sont ceux de l'ouverture, remplacés par la clôture ci-dessus.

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
