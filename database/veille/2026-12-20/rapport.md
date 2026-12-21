# Repères 2027 — S51 — du 14 au 20 décembre 2026

Édition clôturée le 21 décembre 2026, semaine ISO, Europe/Paris. Rapport préparatoire Markdown uniquement, soumis à validation humaine.

## 1. Synthèse
- Bernard Cazeneuve annonce son soutien à Raphaël Glucksmann.
- Le calendrier du scrutin reste soumis à arbitrage après la consultation du 15 décembre.
- La vague Ifop du 16 décembre mesure quatre configurations après le retrait de Marine Tondelier.
- Les autres enquêtes repérées nécessitent des contrôles complémentaires.
- Aucun changement de statut ni de date officielle n'est proposé sans preuve directe.

## 2. Faits retenus pour le digest

| Date | Type | Axe | Portée | Fait | Candidats | Sources |
|---|---|---|---|---|---|---|
| 20/12 | institutions | 2 | signal | Laurent Nuñez annonce une décision prochaine sur les dates du scrutin après la consultation du 15 décembre ; une majorité des formations consultées souhaite les 11 et 25 avril. | — | [1] |
| 18/12 | autre | 1 | signal | Bernard Cazeneuve annonce son soutien à Raphaël Glucksmann lors d'une conférence de presse commune et précise qu'il ne considère pas ce soutien comme un ralliement. | cazeneuve, glucksmann | [2], [3] |
| 16/12 | sondage | 4 | signal | Ifop-Fiducial mesure Marine Le Pen entre 31,5 et 35,5 %, Jean-Luc Mélenchon entre 19 et 21,5 %, David Lisnard entre 17 et 23 % selon les hypothèses où ils sont testés. | le-pen, melenchon, lisnard | [4], [5] |

Trois faits seulement : pas de remplissage artificiel. Le soutien est classé signal, sans retrait explicite vérifié. Le calendrier reste un signal, pas un changement de règle.

## 3. Autres mises à jour proposées

### État initial et dédoublonnage
Snapshot GitHub public/data/site.json : 4 novembre 2026, phase declares, digest du 25 au 31 octobre, 30 fiches, sondage Ipsos BVA-CESI pour Le Parisien (21–22 octobre, 1 500 inscrits). Production data/site.json inaccessible lors de la consultation du 21 décembre. Les digests intermédiaires ne sont pas visibles dans ce snapshot ; leur absence en production n'est pas établie. Ne pas les rattraper. Contrôle anti-doublon définitif requis.

| Domaine | Situation snapshot | Proposition | Source |
|---|---|---|---|
| Candidatures | Cazeneuve et Glucksmann declare | Documenter le soutien, sans modifier le statut de Cazeneuve par inférence | [2], [3] |
| Calendrier | 18 avril et 2 mai ; liste officielle 26 mars ; parrainages 5 février–12 mars | Signaler le caractère non définitif des dates ; attendre le décret de convocation avant toute modification des échéances | [1] |
| Sondage | Ipsos octobre | Ifop 16 décembre, référence vérifiée proposée sous réserve du contrôle de production | [4], [5] |
| Programmes | Couverture partielle | Pas de mesure nouvelle suffisamment vérifiée pour saisie | — |
| Débats | 8 débats | Pas de position nouvelle suffisamment vérifiée | — |
| Shift Project | Livre et assemblée citoyenne déjà référencés | Aucun fait nouveau confirmé dans la recherche effectuée | — |
| Biographies | labib, markovic, mikolajczak manquantes | Vérifier si les propositions S50 ont été intégrées ; ne pas dupliquer | — |

Débats contrôlés dans le référentiel : nouveaux réacteurs, thermiques 2035, moratoire centres de données, encadrement IA, hébergement souverain, budget culture 1 %, revenu artistes-auteurs, agrément enseignement supérieur privé. Recherche non exhaustive ; ne pas coder « non abordé ».

### Sondage de référence proposé
Ifop-Fiducial pour LCI, Le Figaro et Sud Radio, vague 9, publiée le 16 décembre. Terrain en ligne 14–16 décembre, 1 605 inscrits issus de 1 703 adultes, quotas. Quatre configurations ; résultats en suffrages exprimés. Notice 10434 consultée. Fourchettes publiées : Le Pen 31,5–35,5 ; Mélenchon 19–21,5 ; Lisnard 17–23 ; Glucksmann 11,5–15,5. Dans l'offre élargie : 31,5 ; 19 ; 17 ; 11,5 respectivement. Les fourchettes ne sont pas des marges d'erreur ; la notice donne les marges par score et scénario. Ne pas importer de tableau incomplet. [4], [5]

## 4. Faits écartés
- Réunion du 15 décembre : regroupée avec l'annonce du 20 décembre.
- Retrait Tondelier du 13 décembre : hors fenêtre S51.
- Analyses de campagne et commentaires sur les rapports de force : pas de nouvel engagement directement vérifié.

## 5. Points à vérifier
- Harris Interactive du 20 décembre, YouGov du 17 décembre et OpinionWay du 15 décembre : contrôles croisés institut/notice incomplets ; ne pas retenir leurs chiffres ni les substituer à Ifop avant vérification.
- Primaire droite-centre et éventuel débat du 12 janvier : confirmation directe nécessaire.
- Statut de Cazeneuve : le soutien ne suffit pas à dater un retrait.
- Programmes, positions des huit débats, Shift Project et biographies : couverture non exhaustive.
- Vérifier le JSON de production, les digests intermédiaires et les données déjà validées.
- Vérifier les marges et toutes les lignes de l'enquête Ifop avant import.

## 6. Arbitrages suggérés
Ne pas modifier le comparateur sans les trois enquêtes vérifiées et le contrôle des groupes parlementaires. Corriger si nécessaire la présentation des dates comme définitives, après relecture. Aucun nouveau candidat proposé. Aucun SQL, import, fusion ou déploiement demandé pour cette livraison Markdown.

## 7. Sources consultées le 21 décembre 2026
1. BFMTV avec AFP, niveau 3, 20/12 : [Laurent Nuñez annonce que la décision sur les dates de la présidentielle "sera prise dans les jours qui viennent"](https://www.bfmtv.com/politique/elections/presidentielle/laurent-nunez-annonce-que-la-decision-sur-les-dates-de-la-presidentielle-sera-prise-dans-les-jours-qui-viennent_AD-202612200226.html).
2. Public Sénat, niveau 3, 18/12 : [Présidentielle 2027 : « Je suis là pour vous aider », Bernard Cazeneuve pousse Raphaël Glucksmann au rassemblement au-delà de la gauche](https://www.publicsenat.fr/actualites/politique/presidentielle-2027-je-suis-la-pour-vous-aider-bernard-cazeneuve-pousse-raphael-glucksmann-au-rassemblement-au-dela-de-la-gauche).
3. RTL, niveau 3, 18/12 : ["Je suis là pour vous aider" : Bernard Cazeneuve apporte son soutien à Raphaël Glucksmann en vue de la présidentielle de 2027](https://www.rtl.fr/actu/politique/je-suis-la-pour-vous-aider-bernard-cazeneuve-apporte-son-soutien-a-raphael-glucksmann-en-vue-de-la-presidentielle-de-2027-7900708949).
4. Ifop, niveau 4, 16/12 : [L’intention de vote à l’élection présidentielle 2027](https://www.ifopgroup.com/article/lintention-de-vote-a-lelection-presidentielle-2027/).
5. Commission des sondages, niveau 1, notice 10434, 16/12 : [10434 Pres IV IFOP 16 decembre](https://www.commission-des-sondages.fr/files/notices/2026/decembre/10434-pres-iv-ifop-16-decembre.pdf).
