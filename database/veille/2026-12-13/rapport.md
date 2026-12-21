# Veille Repères 2027 · S50, du lundi 7 au dimanche 13 décembre 2026

Préparée le lundi 21 décembre 2026 par Claude avec le prompt `docs/prompt-veille.md`, à la demande de Sébastien Noguès : reprise de la veille S50 déposée par ChatGPT sur cette branche (ouverture du 7 décembre, clôture du 14 décembre ; commit `4240c71`), veille propre de la période, puis consolidation (section 7). La version de ChatGPT reste consultable dans l'historique Git. Chaque élément retenu a été lu sur sa source le 21 décembre.

Période : semaine ISO, du lundi au dimanche, convention retenue par Sébastien Noguès en décembre 2026. La pull request `docs/semaines-iso` (n° 9), qui met les documents de méthode en accord, n'est pas fusionnée : à arbitrer (section 6). L'édition précédente couvrait l'ancienne semaine du dimanche 29 novembre au samedi 5 décembre ; le dimanche 6 décembre, couvert par aucune des deux, est documenté en section 3.4 sans entrer au digest.

État de départ : site en ligne généré le 7 décembre (`site.json`, relu le 21 décembre) : digest du 29 novembre au 5 décembre, Enquête électorale Ipsos bva-CESI (vague 4) en référence, 29 candidatures dont Marine Tondelier « à confirmer ». La base de test MySQL 8.0 reproduit cet état (migrations, données de référence, six veilles importées).

## 1. Synthèse

- **Candidatures : 28.** Les adhérents des Écologistes approuvent le 13 décembre l'accord de coalition avec La France insoumise ; Marine Tondelier se retire au profit de Jean-Luc Mélenchon.
- **Calendrier** : le 9 décembre, Emmanuel Macron demande de « nouvelles consultations » sur les dates du scrutin (18 avril et 2 mai, ou 11 et 25 avril).
- **Règles** : le décret n° 2026-1137, publié le 10 décembre, ouvre la transmission électronique des parrainages et fixe une date limite aux procurations.
- **Sondages** : Elabe (12 décembre) mesure Marine Le Pen entre 30 et 38,5 %, Jean-Luc Mélenchon entre 17 et 20 %, David Lisnard entre 14,5 et 21 %.
- **Médias** : huit candidats passent le 7 décembre le grand oral de l'Association de la presse présidentielle sur la liberté d'informer.

## 2. Faits retenus pour le digest (5)

| Ordre | Date | Type | Radar | Fait | Candidats liés | Sources |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 13 déc. | retrait | 1 · course | Les adhérents des Écologistes approuvent à 67 % des suffrages exprimés l'accord de coalition avec La France insoumise : Marine Tondelier renonce à sa candidature au profit de Jean-Luc Mélenchon. | tondelier, melenchon | LCP, 13 déc. ; Public Sénat, 13 déc. |
| 2 | 12 déc. | sondage | 4 · signal | Elabe publie pour BFMTV et La Tribune Dimanche une enquête (terrain des 10 et 11 décembre) : Marine Le Pen à 30-38,5 %, Jean-Luc Mélenchon à 17-20 % et David Lisnard à 14,5-21 % selon les cinq configurations. | le-pen, melenchon, lisnard | Commission des sondages, notice 10430 |
| 3 | 10 déc. | institutions | 2 · signal | Publié le 10 décembre, le décret n° 2026-1137 permet de transmettre les parrainages par voie électronique pour 2027 et fixe au vendredi précédant chaque tour, à minuit, la date limite des demandes de procuration. | — | Élysée, compte rendu du Conseil des ministres ; Maire info, 10 déc. |
| 4 | 9 déc. | calendrier | 2 · signal | Emmanuel Macron demande à Laurent Nuñez de « nouvelles consultations » sur les dates de l'élection, prévues les 18 avril et 2 mai ; la seule autre possibilité constitutionnelle est un scrutin les 11 et 25 avril. | — | Public Sénat, 9 déc. ; LCP, 10 déc. |
| 5 | 7 déc. | debat | 7 · signal | Huit candidats répondent aux questions de l'Association de la presse présidentielle sur leur rapport aux médias, l'audiovisuel public et la liberté d'informer, lors d'un grand oral diffusé par LCP et Public Sénat. | philippe, villepin, attal, glucksmann, zemmour, retailleau, le-pen, melenchon | LCP, 7 déc. |

Choix éditoriaux :

- **Ordre de priorité du prompt** : un fait sur la liste des candidatures, deux sur les règles et le calendrier, un sondage, un autre fait.
- **Fait 1** : le type « retrait » (portée « course ») dit l'effet sur la liste ; le ralliement à Jean-Luc Mélenchon figure dans le texte. ChatGPT le classait « ralliement ». Participation : 75 % selon le communiqué du parti cité par LCP.
- **Fait 3** : portée « signal » (règle par défaut du type) ; le décret ne fixe pas les dates du scrutin, qui relèvent du décret de convocation.
- **Fait 4** : absent de la veille de ChatGPT ; c'est l'ouverture du réexamen des dates, qui se poursuit en S51.
- **Fait 5** : axe 7 (médias et numérique) et portée « signal », comme ChatGPT : le sujet ne correspond à aucun des huit débats suivis et il n'y a pas d'engagement commun.

## 3. Autres mises à jour

### 3.1 Candidatures et chiffre clé (bloc 1 et bloc 3 de `validation.sql`)

| Objet | En ligne | Proposition | Source |
| --- | --- | --- | --- |
| Marine Tondelier | « à confirmer » ; note sur le vote du 10 au 13 décembre | « retiré », sortie le 13 décembre ; note mise à jour | LCP et Public Sénat, 13 déc. |
| Note du chiffre clé | 29 candidatures | Ajout du retrait de Marine Tondelier (13 décembre) ; 28 candidatures | — |

Aucune autre déclaration ni aucun autre retrait relevé du 7 au 13 décembre. Les soutiens de Guillaume Kasbarian et Nicolas Metzdorf à David Lisnard (6 décembre) ne modifient pas de statut.

### 3.2 Calendrier (bloc 2)

L'échéance du 13 décembre (« Vote des adhérents écologistes ») passe au statut « fait » avec le résultat. Les dates des tours restent inchangées en S50 : le réexamen est seulement ouvert (fait 4) ; voir S51.

### 3.3 Sondages

Pas de nouvelle enquête de référence en S50. Elabe (12 décembre) teste François Hollande, absent de la base, dans l'une de ses cinq configurations ; l'enquête Ifop-Fiducial du 16 décembre (S51), dont les quatre hypothèses ne portent que sur des candidats de la base, devient la référence la semaine suivante. Autres enquêtes d'intentions de vote de la semaine, non saisies : Odoxa (notice 10419, 8 décembre, terrain des 2 et 3 décembre), Ifop pour LCI (notice 10423, 10 décembre), OpinionWay PrésiTrack, vague 5 (notice 10424, 10 décembre).

### 3.4 Dimanche 6 décembre (jour de transition, hors digest)

| Sujet | Traitement |
| --- | --- |
| Enquête électorale Ipsos bva-CESI, vague 4 (notice 10415) | Déjà en référence depuis le 7 décembre |
| Toluna Harris Interactive, vague 11 pour M6, RTL et L'Express (notice 10414, terrain des 2 et 3 décembre) | Non saisie : enquête Ipsos de même date de clôture retenue le 7 décembre |
| Soutiens de Guillaume Kasbarian et Nicolas Metzdorf à David Lisnard | Pas de changement de statut |
| Accord de principe d'Édouard Philippe, Gabriel Attal et Bruno Retailleau pour un débat en janvier | Sans suite établie ; Gabriel Attal constate le 14 décembre que la primaire n'aura pas lieu (S51) |
| Premiers grands meetings de Raphaël Glucksmann (Paris) et Fabien Roussel (Avion) | Pas de mesure nouvelle vérifiée |

### 3.5 Débats, programmes, quiz, The Shift Project, biographies

Aucune modification. Le grand oral du 7 décembre ne fournit pas de position sur les huit débats suivis. Pas de programme nouveau vérifié sur source de campagne. Aucune publication du Shift Project liée aux candidats. Les biographies de Selma Labib, Mira Markovic et Antoine Mikolajczak restent absentes (propositions de ChatGPT en section 5).

## 4. Faits écartés

| Date | Fait | Raison |
| --- | --- | --- |
| 8 déc. | Odoxa : David Lisnard battrait Marine Le Pen au second tour | Une seule enquête au digest ; terrain antérieur à la semaine |
| 10 déc. | Ifop pour LCI ; OpinionWay PrésiTrack, vague 5 | Une seule enquête au digest |
| 10-13 déc. | Ouverture du vote écologiste | Regroupée avec le résultat (fait 1) |
| 7 déc. | Gabriel Attal confirme souhaiter un débat à quatre le 12 janvier | Proposition sans accord établi ; dépassée par le constat du 14 décembre (S51) |
| 13 déc. | Meeting de David Lisnard | Pas de mesure nouvelle relevée sur source vérifiable |
| 8 déc. | Plan de Marine Le Pen évoqué par ChatGPT | Non vérifié sur source de campagne |
| 15 janv. 2027 | Report du Grand Oral de la jeunesse | Échéance hors période, à confirmer |

## 5. Points à vérifier

- **Biographies proposées par ChatGPT** (ouverture du 7 décembre) pour Selma Labib, Mira Markovic et Antoine Mikolajczak : à sourcer sur les pages d'origine avant saisie.
- **Participation au vote écologiste** : 75 % selon le communiqué du parti cité par LCP ; ChatGPT relève 80 % dans une autre reprise, non vérifiée ici ; seul le taux de 67 % entre au digest.
- **Débat de la droite et du centre** évoqué pour le 12 janvier et **Grand Oral de la jeunesse** reporté au 15 janvier : à confirmer avant toute saisie au calendrier.
- **Ifop pour LCI** (notice 10423, 10 décembre) : nature exacte de l'enquête non relue.

## 6. Arbitrages suggérés

- **Documents de méthode** : fusionner la pull request n° 9 (`docs/semaines-iso`) pour que `docs/prompt-veille.md` et `docs/saisie.md` décrivent la semaine ISO désormais appliquée.
- **Biographies** : les saisir dans une veille ultérieure, une fois sourcées.

## 7. Analyse de la veille S50 de ChatGPT et consolidation

| Point | ChatGPT | Constat | Suite donnée |
| --- | --- | --- | --- |
| État de départ | Copie du dépôt du 4 novembre ; « JSON de production inaccessible » le 14 décembre | Le site en ligne était lisible (export du 7 décembre) ; l'édition du 29 novembre au 5 décembre était publiée | Corrigé |
| Faits communs | Accord écologiste et retrait de Marine Tondelier, Elabe, décret du 9 décembre, grand oral | Vérifiés et repris (faits 1, 2, 3, 5) | Repris, formulations resserrées |
| Réexamen des dates du scrutin (9 décembre) | Absent | Fait de règle de la semaine | Fait 4 |
| Type du fait 1 | ralliement, course | Le retrait est l'effet principal sur la liste | retrait, course |
| Portée du décret | course | La règle par défaut du type (« signal ») convient : le décret ne touche pas à la liste des candidats | signal |
| Sondage de référence | Elabe proposé | Teste François Hollande, absent de la base ; Ifop du 16 décembre ne pose pas ce problème | Pas de référence en S50 |
| Sources | Titres exacts et liens ; notices de la Commission des sondages citées dans un format d'adresse non vérifié | Notice 10430 lue sur l'espace des notices | Adresse vérifiée retenue |
| Journée du 6 décembre | Annexe de transition détaillée | Utile et exacte | Reprise en section 3.4 |

**Apport de la veille de ChatGPT.** Elle couvre bien la semaine : retrait de Marine Tondelier, décret du 9 décembre avec ses effets pratiques, enquête Elabe lue sur son rapport, grand oral du 7 décembre, recensement des autres enquêtes et une annexe soignée sur le dimanche 6 décembre. Elle propose aussi des biographies pour trois fiches incomplètes. Ses limites : un état de départ erroné (copie du 4 novembre, production réputée inaccessible), l'absence du réexamen des dates du scrutin, une référence de sondage proposée sur une enquête qui teste une personnalité absente de la base.

**Apport de cette veille.** Elle part de l'état réel du site, ajoute le réexamen des dates (fait 4), vérifie chaque source sur la page de l'éditeur, classe les faits selon les règles par défaut sauf justification, met à jour la fiche de Marine Tondelier, le calendrier et le chiffre clé, et livre les fichiers SQL, testés sur MySQL 8.0 avec l'export complet du site.

## 8. Sources (consultées le 21 décembre 2026)

Retenues dans la base :

- LCP, « Présidentielle 2027: les Écologistes approuvent leur accord de coalition avec La France insoumise à 67% », 13 décembre 2026. https://lcp.fr/actualites/presidentielle-2027-les-ecologistes-approuvent-leur-accord-de-coalition-avec-la-france
- Public Sénat, « Présidentielle : 67% des adhérents écologistes approuvent la coalition avec LFI et Jean-Luc Mélenchon », 13 décembre 2026. https://publicsenat.fr/actualites/politique/presidentielle-67-des-adherents-ecologistes-approuvent-la-coalition-avec-lfi-et-jean-luc-melenchon
- Commission des sondages, notice 10430, Elabe pour BFMTV et La Tribune Dimanche, 12 décembre 2026. https://www.commission-des-sondages.fr/medias/fichiers/add/2459
- Présidence de la République, « Compte rendu du Conseil des ministres du 9 décembre 2026 ». https://www.elysee.fr/emmanuel-macron/2026/12/09/compte-rendu-du-conseil-des-ministres-du-9-decembre-2026
- Maire info, « Parrainages, date butoir pour demander une procuration : en 2027, les règles changent », 10 décembre 2026. https://www.maire-info.com/article.php?id=31383
- Public Sénat, « Emmanuel Macron a demandé à Laurent Nuñez d'organiser de « nouvelles consultations » sur les dates de la présidentielle », 9 décembre 2026. https://www.publicsenat.fr/actualites/politique/emmanuel-macron-a-demande-a-laurent-nunez-dorganiser-de-nouvelles-consultations-sur-les-dates-de-la-presidentielle
- LCP, « Présidentielle 2027: jusqu'à quand les dates de l'élection peuvent-elles être modifiées? », 10 décembre 2026. https://lcp.fr/actualites/presidentielle-2027-jusqu-a-quand-les-dates-de-l-election-peuvent-elles-etre-modifiees
- LCP, « Presse présidentielle: ce qu'il faut retenir du grand oral des candidats à l'Elysée », 7 décembre 2026. https://lcp.fr/actualites/presse-presidentielle-ce-qu-il-faut-retenir-du-grand-oral-des-candidats-a-l-elysee

Consultées (non saisies) :

- Banque des Territoires, « Élections : un décret met fin à la possibilité d'établir une procuration au dernier moment », décembre 2026. https://www.banquedesterritoires.fr/elections-un-decret-met-fin-la-possibilite-detablir-une-procuration-au-dernier-moment
- Commission des sondages, espace des notices (décembre 2026). https://www.commission-des-sondages.fr/notices/
- LCP, communiqué « Les candidats face à la presse présidentielle lundi 7 décembre en direct sur les chaînes parlementaires ». https://lcp.fr/presse/communiques-de-presse/les-candidats-face-a-la-presse-presidentielle-lundi-7-decembre-en
- Site en ligne de Repères 2027, `data/site.json` (export du 7 décembre), relu le 21 décembre.
