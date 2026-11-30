# Veille Repères 2027 · S48 · du 22 au 28 novembre 2026

**Édition clôturée au 30 novembre 2026 — à relire avant publication sur le site.** La période est complète ; la vérification anti-doublon en production reste bloquée. Le présent rapport remplace la synthèse provisoire du 24 novembre, conservée en annexe pour traçabilité. Aucun SQL ni import.

## 1. Synthèse

- Le 23 novembre, Génération.s officialise son soutien à Jean-Luc Mélenchon.
- Le même jour, le report de la réunion préparatoire de la primaire droite-centre prévue le 26 est annoncé.
- Deux enquêtes de premier tour sont publiées pendant la période : Toluna Harris Interactive le 23 et OpinionWay le 26.
- Le 27 novembre, Marine Le Pen présente son projet pour les outre-mer.
- Le CESE ouvre sa convention citoyenne sur les finances publiques le 27 novembre.

## 2. Faits retenus pour le digest

| Date | Type | Axe | Portée | Fait | Candidats | Sources |
|---|---|---|---|---|---|---|
| 27/11 | programme | 3 | engagement | Marine Le Pen présente son projet pour les outre-mer, comprenant une loi de programmation sur douze ans. | le-pen | S1, S2 |
| 27/11 | societe_civile | 8 | signal | Le CESE ouvre une convention citoyenne sur les finances publiques réunissant 150 citoyens tirés au sort, dont les conclusions sont attendues le 21 mars 2027. | — | S3, S4 |
| 26/11 | sondage | 4 | signal | Le sondage OpinionWay pour CNEWS donne Marine Le Pen à 33 %, Jean-Luc Mélenchon à 16 % et David Lisnard à 12 % dans son scénario de premier tour. | le-pen, melenchon, lisnard | S5, S6 |
| 23/11 | primaire | 1 | signal | Les équipes de Gabriel Attal, Bruno Retailleau et David Lisnard reportent leur réunion prévue le 26 novembre sur la primaire de la droite et du centre. | attal, retailleau, lisnard | S7, S8 |
| 23/11 | ralliement | 1 | course | Génération.s officialise son soutien à Jean-Luc Mélenchon après un vote favorable de 85 % de ses adhérents. | melenchon | S9 |

Le report est un signal, et non un changement acquis du champ des candidatures. Le sondage le plus récent est privilégié dans le digest ; l'autre reste documenté. Le CESE est retenu au titre de la société civile, sans modification des règles électorales.

## 3. Autres mises à jour proposées

### État initial et contrôle anti-doublon

Le fichier de main est toujours généré le 4 novembre à 01:23:21 (+01:00), phase `declares`, dernier digest du 25 au 31 octobre. Production https://nogues.app/presidentielle/data/site.json inaccessible lors de la consultation. Les périodes 1–7, 8–14 et 15–21 novembre sont absentes du dernier digest visible dans ce snapshot ; aucune reprise rétroactive. Les dates du scrutin affichées sont les 18 avril et 2 mai 2027 ; le vote écologiste du 13 décembre est déjà au calendrier.

| Domaine | Situation / proposition | Source |
|---|---|---|
| Candidatures | Riner et de Villepin absents du snapshot ; Ruffin encore déclaré ; changements antérieurs à S48, à contrôler séparément. Aucun nouveau statut proposé cette semaine. | Annexe provisoire |
| Primaire | Réunion du 26 reportée ; rencontre autour de Gérard Larcher annoncée pour le lundi 30 novembre. Ne pas préjuger de son résultat. | S7, S8, S10 |
| Calendrier | Proposer le 21 mars 2027 pour la restitution de la convention du CESE, axe 8, signal, sous réserve d'absence en production. | S3, S4 |
| Programme | Documenter la loi de programmation ultramarine sur douze ans ; attendre le texte complet avant de coder les mesures détaillées. Source de niveau 3 citant la candidate. | S1, S2 |
| Sondage | Remplacer éventuellement Ipsos bva des 21–22 octobre par OpinionWay du 26 novembre, après contrôle des slugs et du traitement de la valeur inférieure à 1 %. | S5, S6 |
| Débats | Aucun nouveau placement suffisamment documenté identifié : nucléaire, thermique 2035, centres de données, IA, hébergement souverain, budget culture, revenu artistes-auteurs, agrément enseignement supérieur privé. Ne pas convertir cette absence en « non abordé ». | Recherche limitée |
| Shift Project | Aucun fait directement lié à la présidentielle identifié dans la recherche ciblée ; couverture non exhaustive. | Recherche ciblée |
| Biographies | Labib, Markovic et Mikolajczak sans bio dans le snapshot ; pas de nouvelle bio vérifiée cette semaine. | site.json |

### Sondage OpinionWay pour CNEWS — vague 5

Publication le 26 novembre, terrain du 25 au 26 novembre, 912 inscrits issus de 1 020 adultes, questionnaire en ligne et quotas. Le rapport indique 14 % sans intention exprimée et une incertitude de 1,7 à 3,8 points pour le scénario de premier tour. La notice 10400 confirme la méthodologie. Un seul scénario de premier tour ; les valeurs ne sont pas des fourchettes de scénarios.

| Personnalité testée | % |
|---|---:|
| Nathalie Arthaud | 1 |
| Jean-Luc Mélenchon | 16 |
| Fabien Roussel | 2 |
| Marine Tondelier | 1 |
| Raphaël Glucksmann | 10 |
| Karim Bouamrane | <1 |
| Dominique de Villepin | 2 |
| Gabriel Attal | 4 |
| Édouard Philippe | 8 |
| Teddy Riner | 2 |
| Bruno Retailleau | 4 |
| David Lisnard | 12 |
| Nicolas Dupont-Aignan | 2 |
| Éric Zemmour | 3 |
| Marine Le Pen | 33 |

Ne pas transformer <1 en zéro ou en 0,5 sans règle explicite. Ne pas importer partiellement en omettant les personnalités absentes de la base. La présence dans un sondage ne constitue pas une déclaration de candidature.

### Toluna Harris Interactive — vague 10

Publication du 23 novembre, terrain 18–19 novembre. Publication de l'institut et notice 10393 retrouvées (S11–S12). Les détails de l'édition provisoire sont conservés en annexe ; les tableaux complets n'ont pas été intégralement revérifiés lors de cette clôture. Priorité au sondage OpinionWay plus récent. Le registre de la Commission (S13) distingue également les enquêtes de popularité, de confiance et de primaire, qui ne sont pas assimilées à des intentions de vote présidentiel.

## 4. Faits écartés

| Date | Fait | Motif |
|---|---|---|
| 25/11 | David Lisnard réélu président de l'AMF avec 72,06 % des voix (S14). | Élection associative, ni investiture ni parrainage officiel ; contexte de campagne. |
| 23/11 | Vague 10 Toluna Harris Interactive. | Sondage plus récent retenu au digest ; conservé en section 3. |
| 28/11 | Gabriel Attal souhaite fixer les modalités de départage avant Noël (S10). | Souhait, pas accord formel ; lié au fait primaire déjà retenu. |
| 19/11 | Règles de l'Arcom pour la présidentielle (S15). | Hors période ; à contrôler séparément. |
| 22–24/11 | Déclarations de campagne et baromètres de popularité. | Voir annexe ; pas de changement établi du statut ou du programme dans la fenêtre. |

## 5. Points à vérifier

- Production inaccessible : contrôler les doublons, les statuts et les identifiants avant toute saisie.
- Conseil fédéral écologiste du 26 novembre : aucune décision finale vérifiée dans les sources admissibles retrouvées ; ne pas déduire de retrait ou ralliement de Marine Tondelier.
- Rencontre Larcher du 30 novembre : hors période, à traiter dans la prochaine édition.
- Vérifier le texte intégral du projet ultramarin et les mesures précises auprès du RN.
- Couverture institutionnelle, débats et Shift Project non exhaustive ; aucun nouveau fait retenu ne signifie pas absence de fait.
- Vérifier la représentation des valeurs censurées (<1 %) dans le modèle de données avant import du sondage.

## 6. Arbitrages suggérés

Comparateur : aucun changement sans vérification des trois dernières enquêtes et des groupes parlementaires. Aucun nouveau débat proposé. Erratum de la version provisoire : la réunion du 26 novembre avait déjà été reportée le 23 ; corriger l'agenda, sans présenter la réunion comme tenue. Aucun SQL.

## 7. Sources consultées le 30 novembre 2026

- S1 — LCP, 27/11, niveau 3 : [Pouvoir d'achat, sécurité, aller-retour dans l'Hexagone: Ce que promet Marine Le Pen aux outre-mer pour 2027](https://lcp.fr/actualites/pouvoir-d-achat-securite-aller-retour-dans-l-hexagone-ce-que-promet-marine-le-pen-aux).
- S2 — Le Monde, 27/11, niveau 3 : [Présidentielle 2027 : Marine Le Pen prône une « autonomie économique » pour les territoires d’outre-mer et insiste sur leur importance stratégique](https://www.lemonde.fr/election-presidentielle-2027/article/2026/11/27/presidentielle-2027-marine-le-pen-prone-une-autonomie-economique-pour-les-territoires-d-outre-mer-et-insiste-sur-leur-importance-strategique_6815880_6205049.html).
- S3 — CESE, 26/11, niveau 1 : [Convention citoyenne sur les finances publiques : les citoyens ouvrent leurs travaux au CESE](https://www.lecese.fr/actualites/convention-citoyenne-sur-les-finances-publiques-les-citoyens-ouvrent-leurs-travaux-au-cese).
- S4 — CESE, calendrier institutionnel, niveau 1 : [Convention citoyenne sur les Finances publiques](https://www.lecese.fr/travaux-du-cese/saisines/convention-citoyenne-sur-les-finances-publiques).
- S5 — OpinionWay, 26/11, niveau 4 : [Les intentions de vote à l’élection présidentielle de 2027 — 26 novembre 2026 - Vague 5](https://www.opinion-way.com/wp-content/uploads/2026/11/OpinionWay-pour-CNEWS-Les-intentions-de-vote-a-lelection-presidentielle-2027-26-novembre-2026.pdf).
- S6 — Commission des sondages, 26/11, niveau 1 : [Les intentions de vote à l’élection présidentielle de 2027 — Notice à la commission des sondages](https://www.commission-des-sondages.fr/notices/files/notices/2026/novembre/10400-pres-iv-vague-5-opinionway-26-novembre.pdf).
- S7 — Le Figaro, 23/11, niveau 3 : [Présidentielle 2027 : la deuxième réunion en vue d’une primaire entre David Lisnard, Bruno Retailleau et Gabriel Attal reportée](https://www.lefigaro.fr/elections/presidentielles/presidentielle-2027-la-deuxieme-reunion-en-vue-d-une-primaire-entre-david-lisnard-bruno-retailleau-et-gabriel-attal-reportee-20261123).
- S8 — Europe 1, 23/11, niveau 3 : [Primaire de la droite et du centre : la seconde réunion préparatoire reportée, quels sont les points de blocage ?](https://www.europe1.fr/politique/primaire-de-la-droite-et-du-centre-la-seconde-reunion-preparatoire-reportee-quels-sont-les-points-de-blocage-1243192).
- S9 — LCP, 23/11, niveau 3 : [Présidentielle: Génération.s officialise son soutien à Jean-Luc Mélenchon](https://lcp.fr/actualites/presidentielle-generations-officialise-son-soutien-a-jean-luc-melenchon-445502).
- S10 — Europe 1 avec AFP, 28/11, niveau 3 : [Primaire : Gabriel Attal veut que les «modalités de départage» soient fixées avant Noël](https://www.europe1.fr/politique/primaire-gabriel-attal-veut-que-les-modalites-de-departage-soient-fixees-avant-noel-1246873).
- S11 — Toluna, 23/11, niveau 4 : [Intentions de vote à l’élection présidentielle 2027 - Vague 10](https://tolunacorporate.com/fr/intentions-de-vote-a-lelection-presidentielle-2027-vague-10/).
- S12 — Commission des sondages, 23/11, niveau 1 : [Notice 10393](https://www.commission-des-sondages.fr/notices/files/notices/2026/novembre/10393-pres-iv-vague-10-toluna-harris-interactive-23-novembre.pdf).
- S13 — Commission des sondages, niveau 1 : [espace de consultation des notices](https://commission-des-sondages.fr/notices/).
- S14 — AMF, 25/11, source directe : [David LISNARD réélu à la présidence de l’AMF avec 72,06 % des voix](https://www.amf.asso.fr/documents-application/43426).
- S15 — Arcom, niveau 1 : [Accueil](https://www.arcom.fr/), actualités présidentielles datées du 19/11.

## 8. Contrôle

Période clôturée, cinq faits maximum, sources datées, aucune anticipation, aucun import. Contrôle production et couverture exhaustive non acquis. La PR existante est conservée.

---

<details>
<summary>Archive de la version provisoire du 24 novembre (historique, non applicable au digest clôturé)</summary>

# Veille Repères 2027 · S48 · du 22 au 28 novembre 2026 · provisoire au 24 novembre

Préparée le mardi 24 novembre 2026 selon `docs/prompt-veille.md`.

**Important :** la semaine n'est pas terminée. Cette version S48 est volontairement provisoire : elle ne retient que les faits déjà survenus et vérifiés au 24 novembre. Aucun événement du 25 au 28 novembre n'est anticipé.

État de départ : le `site.json` public n'a pas pu être lu directement depuis l'environnement de veille. Le snapshot du dépôt `public/data/site.json` est généré le **4 novembre 2026**, en phase `declares`, et son dernier digest publié couvre **du 25 au 31 octobre 2026**. Les semaines antérieures manquantes ne sont pas rattrapées ici.

## 1. Synthèse

- Génération.s annonce le 23 novembre soutenir Jean-Luc Mélenchon ; ses adhérents ont approuvé ce choix à 85 %.
- Toluna Harris Interactive publie le 23 novembre une nouvelle vague d'intentions de vote : Marine Le Pen est à 30-31 %, Jean-Luc Mélenchon à 18-19 % et David Lisnard à 11-12 % selon les hypothèses.
- Aucun nouveau changement de candidature propre à S48 n'est retenu à ce stade ; les annonces de Teddy Riner, Dominique de Villepin et le retrait de François Ruffin sont antérieurs au 22 novembre.
- Une seconde réunion des équipes de Gabriel Attal, Bruno Retailleau et David Lisnard est annoncée pour le 26 novembre sur les modalités d'une éventuelle primaire ; elle reste un événement futur au moment de cette veille.
- Aucun fait institutionnel nouveau ni publication du Shift Project directement liée à la présidentielle n'est retenu au 24 novembre.

## 2. Faits retenus pour le digest

Ordre d'affichage proposé : date décroissante. Deux faits seulement sont retenus à ce stade : le plafond est de cinq, pas un objectif à atteindre.

| Ordre | Date | Type | Axe | Portée | Fait | Candidats liés | Sources |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 23 nov. | ralliement | 1 · Candidatures | course | Génération.s annonce soutenir Jean-Luc Mélenchon après un vote de ses adhérents approuvé à 85 %, et conclut un accord de majorité législative avec LFI. | melenchon | LCP, 23 nov. ; TF1 Info avec AFP, 23 nov. |
| 2 | 23 nov. | sondage | 4 · Opinion | signal | Toluna Harris Interactive publie une enquête de premier tour : Marine Le Pen 30-31 %, Jean-Luc Mélenchon 18-19 % et David Lisnard 11-12 % selon les trois hypothèses testées. | le-pen, melenchon, lisnard | Toluna Harris Interactive, 23 nov. ; Commission des sondages, notice 10393 |

### Justification du radar

- **Ralliement Génération.s** : classement par défaut `axe = 1`, `portee = 'course'`, car il modifie le champ des soutiens organisés autour d'une candidature.
- **Sondage Toluna Harris Interactive** : classement par défaut `axe = 4`, `portee = 'signal'`.

## 3. Autres mises à jour proposées

### 3.1 Candidatures : état du dépôt à ne pas confondre avec S48

Le snapshot du 4 novembre est antérieur à plusieurs changements déjà intervenus. Ils doivent être contrôlés dans la base de production, mais **ne doivent pas être rattrapés dans le digest S48** :

| Événement antérieur | Date réelle | Situation dans le snapshot du dépôt | Action |
| --- | --- | --- | --- |
| Teddy Riner annonce sa candidature | 9 nov. | absent | Vérifier s'il est déjà créé en production ; sinon à traiter dans la veille manquante correspondante, pas dans S48 |
| Dominique de Villepin officialise sa candidature | 20 nov. | absent | Même règle : vérifier la production, ne pas l'ajouter au digest S48 |
| François Ruffin retire sa candidature | 21 nov. | `declare` | Vérifier la production ; événement hors période S48, donc pas de rattrapage ici |

Sources de contrôle :
- TF1 Info, « Le judoka et champion olympique Teddy Riner est candidat à l'élection présidentielle 2027 », 9 novembre 2026.
- TF1 Info, « "Je suis candidat à l'élection présidentielle de 2027" : Dominique de Villepin se lance officiellement dans la course à l'Élysée », 20 novembre 2026.
- LCP, « François Ruffin se retire de la présidentielle 2027 sans soutenir aucun des candidats de gauche encore en lice », 21 novembre 2026.

### 3.2 Primaire droite-centre : échéance annoncée au 26 novembre

Une seconde réunion des directeurs de campagne de **Gabriel Attal**, **Bruno Retailleau** et **David Lisnard** est annoncée pour le **jeudi 26 novembre en fin d'après-midi**. Édouard Philippe refuse toujours le principe de la primaire.

**Proposition :** ne pas en faire un fait du digest avant sa tenue. Si la réunion débouche sur un accord formel (dates, périmètre, règles, engagement de retrait ou soutien au vainqueur), réévaluer en priorité 1 avant la clôture de S48.

Source : Le Figaro, direct du 22 novembre 2026, « Présidentielle 2027 : David Lisnard assure qu’il ne gouvernera pas avec le RN et qu’il n’a pas "voulu devenir ministre macroniste" ».

### 3.3 Sondage de référence : Toluna Harris Interactive, vague 10

Le sondage actuellement visible dans le snapshot du dépôt est l'enquête Ipsos bva-CESI pour Le Parisien des 21-22 octobre 2026.

La vague 10 Toluna Harris Interactive publiée le 23 novembre est plus récente.

**Méthodologie vérifiée sur la notice de la Commission des sondages :**
- commanditaires : M6, RTL et L'Express ;
- terrain : **18-19 novembre 2026** ;
- échantillon : **2 088 personnes inscrites sur les listes électorales**, issu d'un échantillon de 2 378 personnes représentatif de la population française âgée de 18 ans et plus ;
- enquête en ligne, méthode des quotas et redressement ;
- marge d'erreur annoncée : environ ±1,4 à ±3,0 points selon le score ;
- trois hypothèses de premier tour.

**Fourchettes publiées sur les trois hypothèses :**

| Candidat | Fourchette |
| --- | ---: |
| Nathalie Arthaud | 1 % |
| Jean-Luc Mélenchon | 18-19 % |
| Fabien Roussel | 1 % |
| Marine Tondelier | 1-2 % |
| Raphaël Glucksmann | 11 % |
| Gabriel Attal | 4-7 % |
| Édouard Philippe | 9-10 % |
| Dominique de Villepin | 1-2 % |
| David Lisnard | 11-12 % |
| Bruno Retailleau | 4-5 % |
| Nicolas Dupont-Aignan | 1 % |
| Marine Le Pen | 30-31 % |
| Éric Zemmour | 3-4 % |
| Teddy Riner | 4-5 % |

**Point bloquant avant toute saisie SQL :** le snapshot du dépôt ne contient ni `riner` ni `villepin`. Vérifier d'abord le `site.json` de production. Si ces candidatures n'existent pas encore dans la base, le sondage ne doit pas être importé partiellement en inventant des slugs ou en supprimant leurs résultats.

### 3.4 Programmes

Aucune publication de programme entièrement nouvelle et datée du 22 au 24 novembre n'est retenue à ce stade.

La presse du 22 novembre rapporte des ajustements du « pacte pour la jeunesse » de Gabriel Attal après une convention tenue le **21 novembre**. L'événement source étant hors période S48, il n'est pas retenu comme fait du digest. Les éventuelles modifications précises du programme pourront être intégrées lorsqu'une source de campagne datée et stabilisée les publiera.

### 3.5 Positions dans les débats suivis

Aucune nouvelle déclaration vérifiée du 22 au 24 novembre ne permet, sans interprétation, de placer un candidat sur l'un des huit débats présents dans le snapshot du dépôt.

### 3.6 The Shift Project

Aucune publication, consultation ou interpellation de candidat datée du 22 au 24 novembre et explicitement rattachée à la présidentielle n'a été identifiée.

### 3.7 Biographies

Aucune biographie nouvelle n'est préparée dans cette veille provisoire. Les candidatures de Teddy Riner et Dominique de Villepin sont antérieures à S48 et doivent d'abord être contrôlées dans la base de production.

## 4. Faits écartés

| Date | Fait | Raison |
| --- | --- | --- |
| 22 nov. | David Lisnard présente la primaire comme un « pré-premier tour » et réaffirme vouloir y associer Édouard Philippe ; il juge Reconquête admissible sous conditions. | Position déjà exprimée les jours précédents ; pas de décision nouvelle sur l'organisation de la primaire. |
| 22 nov. | Marine Le Pen indique ne pas prévoir de déplacement à l'étranger pendant la campagne, y compris à Kiev. | Choix d'organisation de campagne, sans effet sur la liste des candidatures, les règles, le programme ou un débat suivi. |
| 22 nov. | Gabriel Attal fait évoluer certains éléments de son « pacte pour la jeunesse » après une convention avec 150 jeunes. | La convention a eu lieu le 21 novembre, hors S48 ; attendre une publication primaire stabilisée des mesures modifiées. |
| 24 nov. | Ouverture du 108e Congrès des maires, où plusieurs candidats sont attendus pour rechercher des promesses de parrainage. | Événement de contexte ; aucun nouveau nombre de parrainages officiel ou changement de règle constaté à ce stade. |
| 24 nov. | Baromètre Odoxa-Mascaret : David Lisnard dépasse Édouard Philippe en popularité. | Baromètre de popularité, pas une intention de vote au premier tour ; hors catégorie « sondages » du digest. |

## 5. Points à vérifier avant clôture de S48

1. **État réel de production.** Relire `https://nogues.app/presidentielle/data/site.json` et contrôler `meta.genere_le`, `semaine.periode`, les candidatures Riner / de Villepin / Ruffin et le sondage courant.
2. **Réunion du 26 novembre.** Vérifier après sa tenue s'il existe un accord formel sur la primaire droite-centre. Ne rien anticiper.
3. **Conseil fédéral des Écologistes du 26 novembre.** Une réunion interne est annoncée pour fixer les scénarios soumis au vote du 13 décembre. Vérifier si elle modifie le statut de Marine Tondelier ou formalise une option de ralliement.
4. **Sondage Toluna.** Ne pas importer tant que les slugs des candidats testés ne sont pas tous confirmés dans la base.
5. **Parrainages au Congrès des maires.** Une promesse de soutien politique ne doit pas être confondue avec un parrainage officiel transmis au Conseil constitutionnel.
6. **Fin de semaine.** Refaire la recherche du 25 au 28 novembre avant de considérer cette veille comme consolidée.

Rien de cette section ne doit entrer dans un SQL tant que le point n'est pas vérifié.

## 6. Arbitrages suggérés

### Comparateur

Aucun changement automatique n'est proposé dans cette version provisoire. Le critère « groupe parlementaire ou 2 % de moyenne dans les trois dernières enquêtes » nécessite l'état de production et les trois enquêtes réellement retenues par le site.

### Sondage de référence

La vague 10 Toluna Harris Interactive est un bon candidat pour remplacer l'enquête Ipsos d'octobre, car elle est plus récente et sa notice Commission des sondages est disponible. Décision à prendre après contrôle des candidatures manquantes dans le snapshot.

### Nouveau débat

Aucun nouveau débat n'est proposé au 24 novembre.

### Erratum

Aucun erratum nouveau n'est identifié dans S48 à ce stade.

## 7. Sources consultées

Consultation : **24 novembre 2026**.

### Niveau 1 — officielle

- Commission des sondages, **« 10393 Pres IV Vague 10 TOLUNA HARRIS INTERACTIVE 23 novembre »**, novembre 2026.  
  https://www.commission-des-sondages.fr/notices/medias/fichiers/add/2417

### Niveau 3 — médias de référence

- LCP, **« Présidentielle: Génération.s officialise son soutien à Jean-Luc Mélenchon »**, 23 novembre 2026.  
  https://lcp.fr/actualites/presidentielle-generations-officialise-son-soutien-a-jean-luc-melenchon-445502
- TF1 Info avec AFP, **« Un ralliement de plus à la candidature de Jean-Luc Mélenchon : Génération.s conclut un accord législatif avec LFI »**, 23 novembre 2026.  
  https://www.tf1info.fr/politique/elections/presidentielle/un-ralliement-de-plus-a-la-candidature-de-jean-luc-melenchon-generation-s-conclut-un-accord-legislatif-avec-lfi-2477637.html
- TF1 Info, **« Le judoka et champion olympique Teddy Riner est candidat à l'élection présidentielle 2027 »**, 9 novembre 2026.  
  https://www.tf1info.fr/politique/elections/presidentielle/le-judoka-et-champion-olympique-teddy-riner-est-candidat-a-l-election-presidentielle-2027-2474763.html
- TF1 Info, **« "Je suis candidat à l'élection présidentielle de 2027" : Dominique de Villepin se lance officiellement dans la course à l'Élysée »**, 20 novembre 2026.  
  https://www.tf1info.fr/politique/elections/presidentielle/je-suis-candidat-a-l-election-presidentielle-de-2027-dominique-de-villepin-se-lance-officiellement-dans-la-course-a-l-elysee-2477099.html
- LCP, **« François Ruffin se retire de la présidentielle 2027 sans soutenir aucun des candidats de gauche encore en lice »**, 21 novembre 2026.  
  https://lcp.fr/actualites/francois-ruffin-se-retire-de-la-presidentielle-2027-sans-soutenir-aucun-des-candidats-de
- Le Parisien avec AFP, **« Présidentielle 2027 : David Lisnard voit une primaire comme "le pré-premier tour" et "un moyen d'exclure les macronistes" »**, 22 novembre 2026.  
  https://www.leparisien.fr/elections/presidentielle/presidentielle-2027-david-lisnard-voit-une-primaire-comme-le-pre-premier-tour-et-un-moyen-dexclure-les-macronistes-22-11-2026-NV73BW4JAJAO5IYVOPOYOCXCUI.php
- Le Parisien avec AFP, **« Présidentielle 2027 : contrôle continu, horaires… Gabriel Attal veut modifier son "pacte jeunesse" pour mieux refléter les préoccupations »**, 22 novembre 2026.  
  https://www.leparisien.fr/elections/presidentielle/presidentielle-2027-controle-continu-horaires-gabriel-attal-veut-modifier-son-pacte-jeunesse-pour-mieux-refleter-les-preoccupations-22-11-2026-37NQJ22MMRGXVHJSVNHGV4T2SY.php
- TF1 Info, dossier présidentielle, **« Présidentielle 2027 : le congrès des maires, passage obligé pour candidats en quête de parrainages ? »**, 24 novembre 2026.  
  https://www.tf1info.fr/politique/elections/presidentielle/

### Niveau 4 — institut

- Toluna Harris Interactive, **« Intentions de vote à l’élection présidentielle 2027 – Vague 10 »**, 23 novembre 2026.  
  https://tolunacorporate.com/fr/intentions-de-vote-a-lelection-presidentielle-2027-vague-10/

### Projet Repères 2027

- `public/data/site.json`, généré le 4 novembre 2026.
- `docs/prompt-veille.md`.
- `docs/saisie.md`.
- `docs/modele-de-donnees.md`.

## 8. Contrôle avant remise

- [x] Période S48 selon la convention du site : dimanche 22 au samedi 28 novembre 2026.
- [x] Version explicitement provisoire au 24 novembre ; aucun fait futur inventé.
- [x] Deux faits retenus seulement, chacun daté et sourcé.
- [x] Axe et portée renseignés.
- [x] Sondage vérifié sur la publication de l'institut et la notice de la Commission des sondages.
- [x] Fourchettes reprises sans extrapolation.
- [x] Semaines antérieures non rattrapées.
- [x] Faits incertains ou futurs exclus du digest.
- [ ] Anti-doublon définitif avec le `site.json` de production à refaire avant import.
- [ ] Recherche complémentaire du 25 au 28 novembre nécessaire pour une version consolidée.
- [ ] Aucun `saisie.sql` ni `validation.sql` généré dans cette version, l'utilisateur ayant demandé la publication du **.MD** seulement.



</details>
