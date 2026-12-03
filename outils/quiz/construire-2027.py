# Repères 2027 · construit public/data/quiz-2027.json (édition 2027 du quiz).
# Source unique des affirmations et des positions de l'édition 2027 : modifier ce fichier,
# relancer `python3 outils/quiz/construire-2027.py`, puis `node outils/quiz/verifier.mjs public/data/quiz-2027.json`.
import json, pathlib

S = {
 "ifrap": ("Fondation iFRAP", "Présidentielle 2027 - Comparateur de programmes", "2026-12", "https://www.ifrap.org/comparateurs/presidentielle-2027"),
 "ps-retraites": ("Public Sénat", "Reculer ou avancer l'âge légal, avec ou sans capitalisation : ce que proposent les principaux candidats à l'élection présidentielle sur les retraites", "2026-09-30", "https://www.publicsenat.fr/actualites/politique/reculer-ou-avancer-lage-legal-avec-ou-sans-capitalisation-ce-que-proposent-les-principaux-candidats-a-lelection-presidentielle-sur-les-retraites"),
 "lcp-retraites": ("LCP", "Présidentielle: que proposent les candidats à l'Élysée sur les retraites?", "2026-09-16", "https://lcp.fr/actualites/presidentielle-que-proposent-les-candidats-a-l-elysee-sur-les-retraites-441751"),
 "lcp-heritages": ("LCP", "Héritages et droits de succession: que proposent les candidats à l'élection présidentielle?", "2026-08-27", "https://lcp.fr/actualites/heritages-et-droits-de-succession-que-proposent-les-candidats-a-l-election"),
 "lcp-parcoursup": ("LCP", "Parcoursup: suppression, remplacement, réforme... Ce que proposent les candidats à la présidentielle", "2026-10-26", "https://lcp.fr/actualites/parcoursup-suppression-remplacement-reforme-ce-que-proposent-les-candidats-a-la"),
 "lcp-melenchon": ("LCP", "Présidentielle 2027: ce qui change dans le nouveau programme de Jean-Luc Mélenchon", "2026-11-06", "https://lcp.fr/actualites/presidentielle-2027-ce-qui-change-dans-le-nouveau-programme-de-jean-luc-melenchon-444841"),
 "ps-philippe": ("Public Sénat", "Capitalisation, suppression de 250.000 postes de fonctionnaires, autonomie des écoles, fin des 35 heures, aides pour les familles : Edouard Philippe présente son projet « massif et sérieux »", "2026-11-18", "https://www.publicsenat.fr/actualites/politique/capitalisation-suppression-de-250-000-postes-de-fonctionnaires-autonomie-des-ecoles-fin-des-35-heures-aides-pour-les-familles-edouard-philippe-presente-son-projet-massif-et"),
 "ps-retailleau": ("Public Sénat", "Présidentielle 2027 : « Bruno Retailleau propose une révolution copernicienne » dans laquelle « la Constitution ne serait plus le bouclier » qui protège les institutions, relèvent les juristes", "2026-09-03", "https://www.publicsenat.fr/actualites/politique/presidentielle-2027-bruno-retailleau-propose-une-revolution-copernicienne-dans-laquelle-la-constitution-ne-serait-plus-le-bouclier-qui-prote"),
 "capital-glucksmann": ("Capital", "Raphaël Glucksmann lâche la taxe Zucman ? Ce qu'il réserve à la place aux très grandes fortunes", "2026-11-19", "https://fr.finance.yahoo.com/actualites/rapha%C3%ABl-glucksmann-l%C3%A2che-taxe-zucman-111344845.html"),
 "swipe-zucman": ("Swipe Your President", "Instaurer la taxe Zucman : qui est pour, qui est contre en 2027 ?", "2026-11-23", "https://swipeyourpresident.com/sujets/taxe-zucman"),
 "egora-sante": ("Egora", "Déserts médicaux, hôpital, AME... Huit candidats à la présidentielle dévoilent leurs mesures pour la santé", "2026-11-12", "https://www.egora.fr/actus-pro/politiques/deserts-medicaux-hopital-ame-huit-candidats-la-presidentielle-devoilent-leurs"),
 "qdm-lfi": ("Le Quotidien du Médecin", "Exercice libéral, rémunérations, hôpital : ce que le programme santé de LFI prévoit pour les médecins", "2026-11-09", "https://www.lequotidiendumedecin.fr/liberal-soins-de-ville/exercice-liberal-remunerations-hopital-ce-que-le-programme-sante-de-lfi-prevoit-pour-les-medecins"),
 "wud-philippe": ("What's up doc", "Présidentielle 2027 : une semaine par an en désert médical, 14 000 médecins formés par an… Ce que propose Édouard Philippe pour la santé et les médecins", "2026-11-26", "https://www.whatsupdoc-lemag.fr/article/presidentielle-2027-une-semaine-par-en-desert-medical-14-000-medecins-formes-par-ce-que"),
 "tle-philippe": ("Toute l'Europe", "Programmes de la présidentielle 2027 : l'Europe combative d'Édouard Philippe", "2026-12-01", "https://www.touteleurope.eu/vie-politique-des-etats-membres/programmes-de-la-presidentielle-2027-l-europe-combative-d-edouard-philippe/"),
 "tle-melenchon": ("Toute l'Europe", "Programmes de la présidentielle 2027 : l'Europe en confrontation de Jean-Luc Mélenchon", "2026-12-02", "https://www.touteleurope.eu/vie-politique-des-etats-membres/programmes-de-la-presidentielle-2027-l-europe-en-confrontation-de-jean-luc-melenchon/"),
 "reussir-agri": ("Réussir", "Présidentielle 2027 : quelles propositions des candidats sur l'installation et la viabilité des exploitations agricoles ?", "2026-12-02", "https://www.reussir.fr/articles/presidentielle-2027-quelles-propositions-des-candidats-sur-linstallation-et-la-viabilite"),
 "ps-le-pen-proportionnelle": ("Public Sénat", "Législatives : Marine Le Pen prête à « défendre » le retour de la proportionnelle intégrale de 1986", "2025-04-30", "https://www.publicsenat.fr/actualites/politique/legislatives-marine-le-pen-prete-a-defendre-le-retour-la-proportionnelle-integrale-de-1986-0"),
 "ne-lisnard-peines": ("Nouvelle Énergie", "Quel candidat à la présidentielle 2027 veut que les peines soient réellement exécutées ?", "2026-11-27", "https://www.unenouvelleenergie.fr/questions/quel-candidat-veut-que-les-peines-soient-reellement-executees/"),
 "influencia-audiovisuel": ("INfluencia", "Avenir de l'audiovisuel : les propositions très contrastées des candidats à la présidentielle", "2026-11-26", "https://www.influencia.net/articles/avenir-de-laudiovisuel-les-propositions-tres-contrastees-des-candidats-a-la-presidentielles"),
 "satellifacts-rn": ("Satellifacts", "Présidentielle 2027 : le RN confirme sa volonté de privatiser l'audiovisuel public", "2026-10-07", "https://www.satellifacts.com/news/actualite/presidentielle-2027-le-rn-confirme-sa-volonte-de-privatiser-l-audiovisuel-public"),
}

C = [  # ordre alphabétique des noms
 ("arthaud", "Nathalie", "Arthaud", "Lutte ouvrière"),
 ("attal", "Gabriel", "Attal", "Renaissance"),
 ("dupont-aignan", "Nicolas", "Dupont-Aignan", "Debout la France"),
 ("glucksmann", "Raphaël", "Glucksmann", "Place publique"),
 ("le-pen", "Marine", "Le Pen", "Rassemblement national"),
 ("lisnard", "David", "Lisnard", "Nouvelle Énergie"),
 ("melenchon", "Jean-Luc", "Mélenchon", "La France insoumise"),
 ("philippe", "Édouard", "Philippe", "Horizons"),
 ("polony", "Natacha", "Polony", "Sans parti"),
 ("retailleau", "Bruno", "Retailleau", "Les Républicains"),
 ("riner", "Teddy", "Riner", "Sans parti"),
 ("roussel", "Fabien", "Roussel", "Parti communiste français"),
 ("tondelier", "Marine", "Tondelier", "Les Écologistes"),
 ("villepin", "Dominique", "de Villepin", "La France humaniste"),
 ("zemmour", "Éric", "Zemmour", "Reconquête !"),
]

def P(e, x, src):
    return {"na": True, "x": x, "src": src} if e is None else {"e": e, "x": x, "src": src}

Q = []
def q(id, th, texte, pos, court=False):
    d = {"id": id, "th": th}
    if court: d["court"] = True
    d["q"] = texte
    d["pos"] = {k: P(*v) for k, v in pos.items()}
    Q.append(d)

# 1 · Pouvoir d'achat et logement
q("smic-1500", 1, "Porter le SMIC au-delà de 1 500 € net par mois.", {
 "arthaud": (2, "SMIC à 2 200 € net, indexé sur l'inflation", "ifrap"),
 "dupont-aignan": (2, "SMIC à 1 600 € net, financé par une baisse des cotisations salariales", "ifrap"),
 "glucksmann": (2, "SMIC à 1 700 € net", "ifrap"),
 "melenchon": (2, "SMIC à 1 700 € net, immédiatement", "lcp-melenchon"),
 "roussel": (2, "SMIC à 2 200 € brut", "ifrap"),
 "tondelier": (2, "SMIC à 2 000 € brut dès 2027", "ifrap"),
 "attal": (None, "Pas de hausse du SMIC parmi ses propositions ; suppression de la CSG sur les salaires, soit environ 250 € net de plus par mois", "ifrap"),
 "le-pen": (None, "Pas de hausse du SMIC parmi ses propositions ; défiscalisation des heures supplémentaires et exonération d'impôt pour les jeunes actifs", "ifrap"),
 "philippe": (None, "Pas de hausse du SMIC parmi ses propositions ; heures supplémentaires défiscalisées au-delà de 35 heures", "ifrap"),
 "retailleau": (None, "Pas de hausse du SMIC parmi ses propositions ; 500 € par an pour les salariés par une baisse des cotisations", "ifrap"),
 "zemmour": (None, "Pas de hausse du SMIC parmi ses propositions ; suppression de la CSG pour rapprocher le salaire net du brut", "ifrap"),
}, court=True)

# 2 · Finances publiques et fiscalité
q("heritages", 2, "Taxer davantage les très gros héritages.", {
 "melenchon": (2, "Hausse de la taxation des héritages au-delà de 12 millions d'euros", "lcp-heritages"),
 "glucksmann": (2, "Taxer les « méga-héritages » des 1 % les plus riches, pour 15 milliards d'euros", "lcp-heritages"),
 "tondelier": (2, "Contribution de 10 % sur les héritages au-delà de 4 millions d'euros, et 10 % de plus au-delà de 13 millions ; pacte Dutreil réduit", "lcp-heritages"),
 "attal": (-2, "Contre une hausse ; taxer moins les héritages pour aider les jeunes à acheter leur logement", "lcp-heritages"),
 "le-pen": (-2, "Supprimer les droits de succession en ligne directe pour les ménages modestes et les classes moyennes ; abattement sur les donations porté à 100 000 €", "lcp-heritages"),
 "philippe": (-2, "Contre une hausse ; relever fortement les plafonds de donation pendant trois ans", "lcp-heritages"),
 "retailleau": (-2, "Baisser les droits de succession", "lcp-heritages"),
})
q("taxe-zucman", 2, "Instaurer la taxe Zucman, un impôt minimal de 2 % sur les patrimoines de plus de 100 millions d'euros.", {
 "melenchon": (2, "Taxe Zucman maintenue au programme, avec le rétablissement d'un ISF à volet climatique", "lcp-melenchon"),
 "tondelier": (2, "Inscrite au programme des Écologistes, « Pour une prospérité écologique »", "swipe-zucman"),
 "glucksmann": (0, "Ne reprend pas la taxe Zucman ; propose à la place une contribution exceptionnelle de 5 % sur les patrimoines de plus de 100 millions d'euros", "capital-glucksmann"),
 "villepin": (-1, "Contre la taxe Zucman, pour le retour de l'impôt sur la fortune", "swipe-zucman"),
 "attal": (-2, "Contre, selon son vote à l'Assemblée nationale du 20 février 2025", "swipe-zucman"),
 "lisnard": (-2, "Contre : « Taxe Zucman ou les habits neufs du vieux collectivisme »", "swipe-zucman"),
 "zemmour": (-2, "« Ni taxe Zucman ni retour de l'ISF »", "swipe-zucman"),
}, court=True)
q("economies-140", 2, "Réduire la dépense publique d'au moins 140 milliards d'euros d'ici 2032.", {
 "attal": (2, "150 milliards d'euros d'économies sur le quinquennat, déficit sous 3 % avant 2032", "ifrap"),
 "dupont-aignan": (2, "Environ 140 milliards d'euros d'économies d'ici 2032", "ifrap"),
 "le-pen": (2, "140 milliards d'euros d'économies d'ici 2032, baisse du « train de vie » de l'État", "ifrap"),
 "lisnard": (2, "Au moins 200 milliards d'euros d'économies d'ici 2032, dont 80 la première année", "ifrap"),
 "philippe": (2, "150 milliards d'euros d'économies d'ici 2032", "ifrap"),
 "retailleau": (2, "197 milliards d'euros d'économies d'ici 2032, sans hausse d'impôts", "ifrap"),
 "zemmour": (2, "Baisse de 280 milliards d'euros de la dépense publique, avec des baisses d'impôts", "ifrap"),
 "melenchon": (-1, "Suspendre la limite européenne de 3 % de déficit public", "tle-melenchon"),
 "glucksmann": (None, "Pas de montant d'économies ; chaque euro supplémentaire justifié par un audit des gaspillages", "ifrap"),
})

# 3 · Travail, emploi et retraites
q("retraite-62", 3, "Ramener l'âge légal de départ à la retraite à 62 ans ou moins.", {
 "le-pen": (2, "Retour à 62 ans, 60 ans pour ceux qui ont commencé à travailler avant 20 ans", "ps-retraites"),
 "melenchon": (2, "Retraite à 60 ans à taux plein pour 40 annuités", "lcp-melenchon"),
 "tondelier": (2, "60 ans pour les carrières longues ou pénibles, 62 ans pour les autres", "lcp-retraites"),
 "roussel": (2, "Pas de programme actuel sur les retraites ; son programme de 2022 prévoyait la retraite à 60 ans à taux plein", "lcp-retraites"),
 "glucksmann": (1, "Abroger la réforme de 2023, sans fixer d'âge légal", "ps-retraites"),
 "attal": (-1, "Supprimer l'âge légal au profit de la durée de cotisation, avec décote et surcote", "ps-retraites"),
 "retailleau": (-2, "Départ possible dès 63 ans avec décote, taux plein à 65 ans", "ps-retraites"),
 "philippe": (-2, "Âge de départ porté à 65 ans en moins de dix ans, 45 ans de cotisation", "ps-retraites"),
}, court=True)
q("capitalisation", 3, "Introduire une part de capitalisation obligatoire dans les retraites.", {
 "philippe": (2, "Fonds collectif obligatoire en complément de la répartition", "ps-retraites"),
 "retailleau": (2, "25 à 30 % des pensions des nouveaux entrants financées par capitalisation", "ps-retraites"),
 "attal": (1, "Un « vrai pilier de capitalisation », modalités à préciser", "ps-retraites"),
 "melenchon": (-2, "Supprimer les avantages fiscaux de la retraite par capitalisation", "lcp-melenchon"),
})
q("fin-35h", 3, "Supprimer la durée légale du travail de 35 heures.", {
 "philippe": (2, "Revenir sur les 35 heures", "ps-philippe"),
 "retailleau": (2, "Supprimer les 35 heures, heures supplémentaires défiscalisées", "ifrap"),
 "le-pen": (-1, "Pas d'allongement de la durée hebdomadaire du travail", "ifrap"),
 "arthaud": (-2, "Réduire le temps de travail sans baisse de salaire", "ifrap"),
 "melenchon": (-2, "Rétablir effectivement les 35 heures, heures supplémentaires majorées de 25 et 50 %", "ifrap"),
 "tondelier": (-2, "Semaine de 32 heures sans baisse de salaire dans les métiers pénibles", "ifrap"),
})
q("chomage-duree", 3, "Réduire la durée d'indemnisation du chômage.", {
 "philippe": (2, "Indemnisation limitée à 12 mois, sauf pour les seniors", "ps-philippe"),
 "retailleau": (2, "Durée d'indemnisation ramenée de 18 à 15 mois", "ifrap"),
 "attal": (1, "Durcir les règles de l'assurance chômage", "ifrap"),
 "lisnard": (1, "Allocations chômage dégressives", "ifrap"),
 "glucksmann": (-2, "Abroger la réforme de l'assurance chômage des gouvernements d'Emmanuel Macron", "ifrap"),
})

# 4 · Santé et autonomie
q("ame", 4, "Remplacer l'aide médicale d'État (AME) par une aide limitée aux soins urgents.", {
 "dupont-aignan": (2, "Supprimer l'AME", "ifrap"),
 "le-pen": (2, "Remplacer l'AME par une aide médicale d'urgence", "ifrap"),
 "lisnard": (2, "Remplacer l'AME par une aide d'urgence pour les soins vitaux", "ifrap"),
 "retailleau": (2, "Supprimer l'AME, remplacée par une aide médicale d'urgence au panier de soins réduit", "egora-sante"),
 "zemmour": (2, "Supprimer l'AME", "ifrap"),
 "melenchon": (-2, "Intégrer l'AME au régime général de la Sécurité sociale", "ifrap"),
 "tondelier": (-2, "Garantir l'accès à l'AME et à la protection universelle maladie", "ifrap"),
}, court=True)
q("installation-medecins", 4, "Encadrer la liberté d'installation des médecins pour orienter les installations vers les zones qui en manquent.", {
 "melenchon": (2, "Régulation de l'installation et développement du salariat des médecins", "qdm-lfi"),
 "tondelier": (2, "Installation libre en zone sous-dotée, conditionnée au départ d'un autre médecin en zone surdotée", "egora-sante"),
 "philippe": (1, "Une semaine par an d'exercice en désert médical pour chaque médecin ; six mois laissés aux médecins libéraux pour proposer une règle d'installation", "wud-philippe"),
 "retailleau": (None, "Pas de régulation de l'installation ; mise à contribution des médecins retraités et des docteurs juniors", "egora-sante"),
 "zemmour": (None, "Pas de régulation de l'installation ; fin du numerus clausus et mobilisation des médecins retraités", "egora-sante"),
})

# 5 · Éducation, jeunesse et enseignement supérieur
q("parcoursup", 5, "Supprimer Parcoursup.", {
 "melenchon": (2, "Abolir Parcoursup ; 150 000 places supplémentaires dans le supérieur", "lcp-parcoursup"),
 "roussel": (2, "Abroger Parcoursup pour « ouvrir les études à toutes et à tous »", "lcp-parcoursup"),
 "tondelier": (2, "Supprimer un « algorithme injuste, opaque »", "lcp-parcoursup"),
 "glucksmann": (1, "Le supprimer pour le remplacer, après des états généraux", "lcp-parcoursup"),
 "retailleau": (1, "Le remplacer par une nouvelle plateforme, avec une sélection au mérite assumée", "lcp-parcoursup"),
 "attal": (-1, "Le réformer pour en faire « un outil qui accompagne davantage »", "lcp-parcoursup"),
 "le-pen": (-1, "Le réformer, avec une « transparence totale » sur les critères", "lcp-parcoursup"),
 "philippe": (None, "Critique Parcoursup (« stressant ») sans proposer de le supprimer ni de le réformer", "lcp-parcoursup"),
}, court=True)

# 6 · Environnement, climat et énergie
q("nouveaux-reacteurs", 6, "Construire de nouveaux réacteurs nucléaires.", {
 "attal": (2, "14 nouveaux réacteurs, un EPR par an", "ifrap"),
 "dupont-aignan": (2, "Accélérer les EPR2 et les petits réacteurs modulaires", "ifrap"),
 "lisnard": (2, "Six EPR et des petits réacteurs modulaires, réacteurs prolongés à 60 ans", "ifrap"),
 "philippe": (2, "Huit réacteurs de plus que les six annoncés, soit quatorze", "ps-philippe"),
 "retailleau": (2, "Huit EPR2 supplémentaires, réacteurs prolongés à 80 ans", "ifrap"),
 "roussel": (2, "Vingt EPR2 et douze petits réacteurs", "ifrap"),
 "zemmour": (2, "Six nouveaux réacteurs d'ici 2035, quatorze d'ici 2045", "ifrap"),
 "melenchon": (-2, "Arrêt du programme EPR2, pas de prolongation des réacteurs au-delà de 60 ans, 100 % renouvelables en 2060", "ifrap"),
 "tondelier": (-2, "Sortie du nucléaire, annulation des programmes EPR2 et petits réacteurs", "ifrap"),
 "glucksmann": (None, "Prolonger les réacteurs existants ; pas de nouveaux réacteurs parmi ses propositions", "ifrap"),
}, court=True)
q("soutien-renouvelables", 6, "Mettre fin au soutien public au développement des éoliennes et du solaire.", {
 "zemmour": (2, "Supprimer tout soutien public aux énergies renouvelables", "ifrap"),
 "lisnard": (1, "Priorité au nucléaire et à l'hydraulique, refus du nouvel appel d'offres d'éolien en mer", "ifrap"),
 "philippe": (-2, "Soutien renforcé aux énergies renouvelables", "ifrap"),
 "glucksmann": (-2, "Plan d'investissement dans les renouvelables, production doublée d'ici 2035", "ifrap"),
 "melenchon": (-2, "45 GW d'éolien en mer en 2050, 100 % renouvelables en 2060", "ifrap"),
 "tondelier": (-2, "44 % de renouvelables dans l'électricité en 2030", "ifrap"),
})

# 7 · Agriculture et alimentation
q("normes-agricoles", 7, "Alléger les normes environnementales imposées aux agriculteurs.", {
 "philippe": (2, "« Zéro surtransposition agricole » des règles européennes", "tle-philippe"),
 "retailleau": (1, "Réduire les charges réglementaires, selon son représentant Julien Dive", "reussir-agri"),
 "melenchon": (-2, "Contre les paquets de simplification « Omnibus », jugés dérégulateurs ; politique agricole commune réorientée vers l'agroécologie", "tle-melenchon"),
}, court=True)

# 8 · Sécurité et justice
q("peines-planchers", 8, "Rétablir les peines planchers pour les récidivistes.", {
 "lisnard": (2, "Rétablir les peines planchers pour les récidivistes ; 20 000 places de prison", "ne-lisnard-peines"),
 "philippe": (2, "Rétablir les peines planchers ; 30 000 places de prison", "ps-philippe"),
 "retailleau": (2, "Rendre obligatoires certaines peines minimales", "ps-retailleau"),
}, court=True)

# 9 · Immigration et intégration
q("droit-du-sol", 9, "Supprimer le droit du sol.", {
 "dupont-aignan": (2, "Fin du droit du sol par référendum", "ifrap"),
 "le-pen": (2, "Référendum constitutionnel sur l'immigration, dont la fin du droit du sol", "ifrap"),
 "retailleau": (2, "« Abolir le droit du sol »", "ps-retailleau"),
 "zemmour": (2, "Abolir le droit du sol", "ifrap"),
 "melenchon": (-2, "Droit du sol intégral", "ifrap"),
 "tondelier": (-2, "Droit du sol quel que soit le statut des parents", "ifrap"),
}, court=True)
q("regularisation", 9, "Régulariser les travailleurs sans papiers.", {
 "glucksmann": (2, "Régulariser les travailleurs sans papiers, abroger la loi immigration de 2024", "ifrap"),
 "melenchon": (2, "Régulariser travailleurs, étudiants et parents d'enfants scolarisés", "ifrap"),
 "roussel": (2, "Régulariser tous les travailleurs sans papiers", "ifrap"),
 "tondelier": (2, "Régulariser travailleurs, étudiants et parents", "ifrap"),
 "philippe": (-1, "« Verrou Schengen » contre les régularisations massives sans accord des partenaires européens ; immigration légale divisée par deux", "tle-philippe"),
 "dupont-aignan": (-2, "Supprimer les régularisations", "ifrap"),
 "le-pen": (-2, "Aucune régularisation", "ifrap"),
 "lisnard": (-2, "Aucune régularisation", "ifrap"),
 "retailleau": (-2, "Fin des régularisations par le travail", "ifrap"),
})

# 10 · Europe, international et défense
q("ukraine-aide", 10, "Poursuivre l'aide militaire à l'Ukraine.", {
 "glucksmann": (2, "Augmenter fortement l'aide militaire, saisir les avoirs russes gelés", "ifrap"),
 "philippe": (2, "Rester aux côtés de l'Ukraine, avec un soutien financier et opérationnel", "tle-philippe"),
 "tondelier": (2, "Soutien militaire complet : frappes à longue portée, défense aérienne, renseignement", "ifrap"),
 "lisnard": (1, "Maintenir le soutien à l'Ukraine, puis préparer la reconstruction", "ifrap"),
 "retailleau": (1, "Maintenir l'aide à l'Ukraine à son niveau actuel", "ifrap"),
 "melenchon": (-1, "Cessez-le-feu et négociations ; opposé aux livraisons de missiles à longue portée", "tle-melenchon"),
 "roussel": (-2, "Ni armes ni soldats français, seulement la diplomatie sous l'égide de l'ONU", "ifrap"),
}, court=True)
q("otan", 10, "Quitter le commandement intégré de l'OTAN.", {
 "dupont-aignan": (2, "Quitter le commandement intégré de l'OTAN", "ifrap"),
 "melenchon": (2, "Sortie immédiate du commandement intégré, puis sortie progressive de l'Alliance", "tle-melenchon"),
 "roussel": (2, "Quitter l'OTAN", "ifrap"),
 "villepin": (-1, "Réformer l'OTAN autour d'un pilier européen", "ifrap"),
})
q("service-national", 10, "Rétablir un service national obligatoire.", {
 "dupont-aignan": (2, "Service national civique obligatoire de trois mois, option militaire d'un an", "ifrap"),
 "melenchon": (2, "« Conscription citoyenne écologique » obligatoire pour les moins de 25 ans, payée au SMIC", "lcp-melenchon"),
 "philippe": (2, "Service national obligatoire, militaire ou civique ; 250 000 réservistes", "ifrap"),
 "retailleau": (2, "Service militaire obligatoire sélectif", "ifrap"),
})

# 11 · Institutions et démocratie
q("ric", 11, "Permettre aux citoyens de déclencher eux-mêmes un référendum.", {
 "glucksmann": (2, "Droit d'initiative citoyenne pour des référendums locaux et nationaux", "ifrap"),
 "melenchon": (2, "Créer le référendum d'initiative citoyenne (RIC)", "ifrap"),
 "tondelier": (2, "RIC propositionnel ou abrogatif, après contrôle de constitutionnalité", "ifrap"),
 "retailleau": (1, "Abaisser à 2,5 millions de signatures le seuil du référendum d'initiative partagée", "ps-retailleau"),
}, court=True)
q("proportionnelle", 11, "Élire les députés à la proportionnelle.", {
 "melenchon": (2, "Proportionnelle à l'Assemblée nationale, dans une VIe République", "lcp-melenchon"),
 "tondelier": (2, "Proportionnelle intégrale, sans prime majoritaire", "ifrap"),
 "le-pen": (1, "Proportionnelle par département, avec une prime majoritaire pour la liste arrivée en tête", "ps-le-pen-proportionnelle"),
})

# 12 · Économie et industrie
q("protection-commerciale", 12, "Protéger le marché européen des importations jugées déloyales, notamment chinoises, par des droits de douane ou des quotas.", {
 "attal": (2, "Droits de douane ciblés sur les produits chinois vendus sous leur coût, contrôle strict des investissements chinois", "ifrap"),
 "melenchon": (2, "« Protectionnisme écologique et solidaire », taxe kilométrique aux frontières de l'Union", "tle-melenchon"),
 "philippe": (2, "Transferts de technologie, quotas de production et coentreprises imposés face à la concurrence chinoise", "tle-philippe"),
}, court=True)

# 13 · Transports et mobilités
q("carburants", 13, "Baisser le prix des carburants, par une baisse des taxes ou un plafonnement.", {
 "dupont-aignan": (2, "Baisser de 40 centimes le prix des carburants", "ifrap"),
 "le-pen": (2, "TVA sur l'énergie et les carburants ramenée de 20 % à 5,5 %", "ifrap"),
 "villepin": (2, "Prix des carburants plafonné à 2,50 € le litre, objectif 1,75 €", "ifrap"),
}, court=True)

# 14 · Numérique, innovation technologique et IA
q("encadrement-ia", 14, "Encadrer l'intelligence artificielle plus strictement que ne le prévoient les règles européennes actuelles.", {
 "melenchon": (2, "Autorité nationale d'autorisation des IA « à haut risque », interdiction des IA simulant une relation affective", "lcp-melenchon"),
 "villepin": (1, "Traité de l'ONU sur la sécurité de l'IA, interdiction des armes létales autonomes", "ifrap"),
 "philippe": (-1, "Simplifier le cadre juridique européen de l'IA, en gardant ses règles éthiques", "tle-philippe"),
}, court=True)

# 15 · Culture et soutien aux artistes
q("audiovisuel-public", 15, "Privatiser l'audiovisuel public.", {
 "le-pen": (2, "Financement de l'audiovisuel public réduit « dans la perspective de sa privatisation »", "satellifacts-rn"),
 "zemmour": (2, "Privatiser l'audiovisuel public", "ifrap"),
 "philippe": (-2, "Contre la privatisation, selon son représentant Jérémy Patrier-Leitus ; rapprochement des sociétés publiques envisagé", "influencia-audiovisuel"),
}, court=True)

D = {
 "version": 1,
 "edition": "2027",
 "titre": "Édition 2027",
 "maj": "2026-12-03",
 "presentation": "Les quinze candidatures testées dans les sondages et les positions relevées au 3 décembre 2026 dans leurs programmes, leurs premières propositions ou leurs déclarations publiques, chacune avec sa source. Aucune candidature n'est officielle avant la liste du Conseil constitutionnel, au plus tard le 26 mars 2027. Beaucoup de programmes restent à paraître : une position absente n'est pas comptée, et Natacha Polony comme Teddy Riner n'ont encore aucune position relevée sur ces affirmations.",
 "avertissement": "Ce résultat n'est pas une consigne de vote. Il dépend des affirmations retenues, de leur formulation et des positions documentées au 3 décembre 2026, alors que la plupart des programmes ne sont pas encore publiés ; il évoluera avec la campagne.",
 "echelle": [
  {"v": -2, "rep": "Pas du tout d'accord", "pos": "Contre"},
  {"v": -1, "rep": "Plutôt pas d'accord", "pos": "Plutôt contre"},
  {"v": 0, "rep": "Partagé", "pos": "Nuancé"},
  {"v": 1, "rep": "Plutôt d'accord", "pos": "Plutôt pour"},
  {"v": 2, "rep": "Tout à fait d'accord", "pos": "Pour"},
 ],
 "importance": [{"k": "peu", "l": "Secondaire", "w": 0.5}, {"k": "normal", "l": "Normale", "w": 1}, {"k": "fort", "l": "Essentielle", "w": 2}],
 "candidats": [{"id": i, "p": p, "n": n, "parti": pa} for i, p, n, pa in C],
 "sources": {k: {"e": e, "t": t, "d": d, "u": u} for k, (e, t, d, u) in S.items()},
 "questions": Q,
}
out = pathlib.Path(__file__).resolve().parents[2] / "public" / "data" / "quiz-2027.json"
out.write_text(json.dumps(D, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
print(f"{out} : {len(Q)} affirmations, {len(C)} candidats, {len(S)} sources.")
