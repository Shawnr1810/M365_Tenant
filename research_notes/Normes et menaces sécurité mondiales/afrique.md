# Normes, cadres et réglementations de sécurité de l'information et de protection des données — Continent AFRICAIN (état fin 2026)

> Notes de recherche destinées à alimenter la base de connaissances d'un outil d'audit de sécurité (pentest sous autorisation). Angle strictement défensif / conformité. Aucun mode opératoire d'attaque. Toutes les affirmations sont sourcées (URL inline). Les textes adoptés mais non pleinement appliqués sont signalés explicitement.

---

## Q1 — Union africaine : Convention de Malabo (cybersécurité et protection des données)

### Takeaway
La Convention de Malabo (adoptée le 27 juin 2014) est **entrée en vigueur le 8 juin 2023**, 9 ans après son adoption, après la 15e ratification. C'est le cadre continental de référence couvrant transactions électroniques, protection des données, cybersécurité et cybercriminalité ; son adoption reste lente (environ 20 ratifications début 2026) et elle lie les États, pas directement les entreprises.

### Cited Findings
- Entrée en vigueur le **8 juin 2023**, 30 jours après la 15e ratification (règle de l'Article 36) ; adoptée le 27 juin 2014 — [Carnegie Endowment](https://carnegieendowment.org/europe/events/2023/07/continental-cyber-security-policymaking-implications-of-the-entry-into-force-of-the-malabo-convention-for-digital-financial-systems-in-africa) ; [EJIL:Talk!](https://www.ejiltalk.org/the-african-unions-malabo-convention-on-cyber-security-and-personal-data-protection-enters-into-force-nearly-after-a-decade-what-does-it-mean-for-data-privacy-in-africa-or-beyond/)
- La ratification de la **Mauritanie le 9 mai 2023** fut la 15e, déclenchant l'entrée en vigueur — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide)
- **Statut d'adhésion (liste AU au 2 février 2026) : 21 signataires, 20 ratifications/adhésions déposées** ; dernier dépôt = Madagascar le 15 septembre 2025 — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide). Un PDF AU non daté donne encore 21 signataires / 16 ratifications (probablement antérieur) — [AU treaty PDF](https://au.int/sites/default/files/treaties/29560-sl-AFRICAN_UNION_CONVENTION_ON_CYBER_SECURITY_AND_PERSONAL_DATA_PROTECTION.pdf)
- Chatham House (2024) notait 16/55 États parties — adoption lente — [Chatham House](https://www.chathamhouse.org/2024/02/au-took-important-action-cybersecurity-its-2024-summit-more-needed)
- **Nigeria, Kenya, Afrique du Sud et Égypte ne figurent PAS sur la liste des dépôts** (grandes économies non parties) — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide)
- **Structure (4 chapitres)** : Ch. I transactions électroniques (e-commerce, pub en ligne, contrats et signatures électroniques) ; Ch. II protection des données personnelles (principes, données sensibles, droits, obligations des responsables) ; Ch. III cybersécurité et cybercriminalité (stratégie nationale, institutions de réponse aux incidents, infractions, sanctions) ; Ch. IV dispositions finales — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide)
- **Obligations clés imposées aux États** : cadre légal protégeant vie privée + libre circulation des données (Art. 8) ; **autorité nationale indépendante de protection des données** avec pouvoirs de plainte, audit, autorisation de transferts, avertissement et sanction (Arts. 11-12) ; **politique/stratégie nationale de cybersécurité** couvrant les infrastructures d'information critiques (Art. 24) ; criminaliser les atteintes aux systèmes TIC et **désigner des institutions de réponse aux incidents** (Art. 25) ; culture de sécurité, PPP, formation (Art. 26) ; organes de gouvernance/surveillance (Art. 27) ; **harmonisation des lois sur la cybercriminalité, entraide judiciaire, soutien aux CERT/CSIRT** (Art. 28) ; infractions (accès non autorisé, fraude informatique, traitement sans formalités — Art. 29) ; responsabilité des personnes morales, conservation des données jusqu'à 2 ans (Arts. 30-31) — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide)
- Portée : « binds states, not companies » — les entreprises sont affectées via les lois nationales de transposition — [NHIMG Malabo guide](https://nhimg.org/african-union-malabo-convention-guide)

### Inferences
- Pour un auditeur, Malabo est un **référentiel de « bonne pratique étatique »** et un cadre d'harmonisation, mais il ne fonde pas d'obligation directement opposable à une entreprise : il faut toujours citer la loi nationale de transposition. L'absence des 4 plus grandes économies numériques (NG, KE, ZA, EG) limite son poids pratique en pentest/conformité.
- Les Arts. 24-25 (stratégie nationale + infrastructures critiques + institutions de réponse) sont le fondement conventionnel que les CERT nationaux et lois sur les infrastructures critiques viennent concrétiser.

### Gaps
- Pas de liste officielle AU vérifiée postérieure au 2 février 2026 ; le compte exact de ratifications fin 2026 (20 vs chiffres plus récents) n'a pas pu être confirmé sur une source primaire AU accessible.

---

## Q2 — Afrique du Sud : POPIA, ECT Act, Information Regulator

### Takeaway
La **POPIA (Act 4 of 2013, pleinement applicable depuis le 1er juillet 2021)** est le régime principal, supervisé par l'**Information Regulator** (qui applique aussi la PAIA). Amendes administratives plafonnées à **R10 millions**, peines pénales jusqu'à **10 ans** d'emprisonnement. L'**ECT Act (Act 25 of 2002)** encadre e-commerce, signatures, cryptographie et spam ; la **Cybercrimes Act 19 of 2020** (signée le 1er juin 2021, en partie en vigueur) crée les infractions cyber.

### Cited Findings
- **POPIA** : amende administrative plafonnée à **R10 millions** via infringement notice de l'Information Regulator ; peines pénales = amende et/ou emprisonnement jusqu'à **10 ans** (infractions les plus graves, art. 103/107) — [CMS Expert Guide](https://cms.law/en/int/expert-guides/cms-expert-guide-to-data-protection-and-cyber-security-laws/south-africa) ; [Recording Law](https://www.recordinglaw.com/world-laws/world-data-privacy-laws/south-africa-data-privacy-laws/) ; [Baker McKenzie](https://resourcehub.bakermckenzie.com/en/resources/global-data-and-cyber-handbook/emea/south-africa/topics/regulators-enforcement-priorities-and-penalties)
- **Portée POPIA** : s'applique à un responsable (« responsible party ») domicilié en Afrique du Sud, OU non domicilié mais qui utilise des moyens situés en Afrique du Sud pour traiter des données — [Linklaters Data Protected](https://www.linklaters.com/Insights/Data-Protected/Data-Protected---South-Africa)
- **Première amende = R5 millions** contre le Department of Justice and Constitutional Development (juillet 2023, suite à une cyberattaque de 2021 — défaut de mesures de sécurité adéquates) — [Werksmans](https://werksmans.com/powers-of-the-information-regulator-and-how-the-department-of-justice-could-have-avoided-a-r5-million-fine/) ; [Brit Insurance](https://www.britinsurance.com/cyber-hub/cyber-privacy-and-cyber-security-legislation/south-africa-privacy-regulations)
- Deux amendes de **R5 millions** chacune (Dept of Justice ; Dept of Basic Education) = les plus élevées à ce jour — [BusinessTech](https://businesstech.co.za/news/business/872960/two-departments-nailed-with-r5-million-fines-in-south-africa/)
- Un acteur privé a écopé d'une amende de **R1 million** (leçon POPIA) — [Eversheds Sutherland](https://www.eversheds-sutherland.com/en/belgium/insights/practise-what-you-policy-the-r1-million-popia-lesson-for-south-african-businesses)
- **Escalade de l'application (briefing 31 août 2026)** : plus de **8 000 notifications de compromission de sécurité** depuis l'entrée en vigueur des dispositions d'application ; le Régulateur envisage un amendement vers des **amendes immédiates** (suppression de la fenêtre de mise en conformité) — [Acts.co.za](https://acts.co.za/news/blog/2026/09/information-regulator-escalates-formal-enforcement-under-popia-and-paia)
- **PAIA** vs POPIA : la PAIA ne prévoit pas d'amendes administratives pour non-respect des enforcement notices ; le Régulateur doit déposer une plainte pénale contre l'information officer — [Baker McKenzie](https://resourcehub.bakermckenzie.com/en/resources/global-data-and-cyber-handbook/emea/south-africa/topics/regulators-enforcement-priorities-and-penalties)
- **ECT Act (Act 25 of 2002)**, en vigueur le **30 août 2002** : Chapitre V = fournisseurs de **cryptographie** doivent s'enregistrer auprès du Director General avant d'offrir produits/services en Afrique du Sud ; régule le **spam** (communications non sollicitées) conjointement avec la Consumer Protection Act 68 of 2008 ; Chapitre XIII = cybercrimes — [Michalsons ECT guide](https://www.michalsons.com/blog/guide-to-the-ect-act/81) ; texte : [SAFLII](https://www.saflii.org/za/legis/num_act/ecata2002427.pdf)
- Les dispositions anti-spam de l'ECT Act doivent à terme être remplacées par celles de la POPIA — [Michalsons ECT guide](https://www.michalsons.com/blog/guide-to-the-ect-act/81)
- **Cybercrimes Act 19 of 2020** signée le **1er juin 2021** ; crée des infractions (vol et interférence avec des données) ; application partielle — le devoir de signalement à la police sous **72 h** n'était pas encore en vigueur selon un aperçu d'octobre 2026 — [Michalsons/Lexing infographie 2026](https://www.michalsons.com/wp-content/uploads/2026/10/Lexing-Webinar-Infographics-South-Africa.pdf) ; [Covington](https://cov.com/-/media/files/corporate/publications/2023/05/data-protection-privacy--south-africa.pdf)

### Inferences
- Pour un auditeur en Afrique du Sud, le socle de conformité combine **POPIA (sécurité des traitements, art. 19 — « reasonable technical and organisational measures ») + Cybercrimes Act (infractions, signalement incidents) + ECT Act (cryptographie, signatures, spam)**. La sécurité est un facteur direct d'amendes : la première grande amende POPIA sanctionnait précisément un défaut de mesures de sécurité.
- La tendance 2026 (amendes plus rapides, 8 000+ notifications de brèches) rend les notifications de compromission et les tests de sécurité particulièrement pertinents comme preuves de diligence.

### Gaps
- Le détail du statut de proclamation article-par-article de la Cybercrimes Act fin 2026 (quelles sections en vigueur) n'a pas été vérifié sur la Government Gazette.
- Les amendements à l'ECT Act (projet de 2012) : statut d'adoption non confirmé.

---

## Q3 — Nigeria : NDPA 2023, ancien NDPR, NITDA, NDPC

### Takeaway
La **Nigeria Data Protection Act 2023 (NDPA)** est la loi primaire, signée en juin 2023 ; elle crée la **Nigeria Data Protection Commission (NDPC)** (remplaçant le Nigeria Data Protection Bureau et reprenant le rôle antérieur de la **NITDA**). Le **GAID 2025** (en vigueur le 19 septembre 2025) a remplacé l'ancien **NDPR 2019** et son cadre de 2020. Amendes jusqu'à **2 % du chiffre d'affaires brut** ou ₦10 M (le plus élevé) pour les acteurs « d'importance majeure » (DCPMI).

### Cited Findings
- **NDPA signée** le 12 juin 2023 (KPMG/IAPP indiquent le 14 juin — conflit de sources) ; crée la **NDPC**, corps indépendant (art. 7), remplaçant le NDP Bureau créé sous le NDPR — [KPMG review](https://assets.kpmg.com/content/dam/kpmg/ng/pdf/nigeria-data-protection-act2023_kpmg-review.pdf) ; [FPF](https://fpf.org/blog/nigerias-new-data-protection-act-explained/) ; [NDPC about](https://ndpc.gov.ng/about-us)
- **Transition NITDA/NDPB** : les actes antérieurs de la NITDA ou du NDPB sont réputés être ceux de la Commission — [KPMG review](https://assets.kpmg.com/content/dam/kpmg/ng/pdf/nigeria-data-protection-act2023_kpmg-review.pdf) (historiquement, la NITDA — National Information Technology Development Agency — avait émis le NDPR 2019, premier cadre détaillé)
- **Pénalités (NDPA)** : pour un **Data Controller/Processor of Major Importance (DCPMI)** = le plus élevé de **₦10 millions ou 2 % du chiffre d'affaires brut annuel** de l'année précédente ; pour un acteur **non d'importance majeure** = le plus élevé de **₦2 millions ou 2 %** — [Mondaq GAID guide](https://www.mondaq.com/nigeria/data-protection/1666780/nigeria-data-privacy-law-2025-ndpa-gaid-guide) ; [DLA Piper](https://www.dlapiperdataprotection.com/index.html?c=NG&t=law)
- **GAID 2025** (General Application and Implementation Directive) **en vigueur le 19 septembre 2025** ; avec son émission, le **NDPR 2019 et son Implementation Framework 2020 cessent de s'appliquer** (date d'émission indiquée : 20 mars 2025) — [KPMG GAID review](https://assets.kpmg.com/content/dam/kpmg/ng/pdf/2025/05/Review%20of%20the%20NDPA%20General%20Application%20and%20Implementation%20Directive%20GAID%202025.pdf) ; [Mondaq « Unlocking GAID 2025 »](https://www.mondaq.com/nigeria/data-protection/1684204/unlocking-gaid-2025-answers-to-all-your-burning-questions) ; texte : [NDPC GAID PDF](https://ndpc.gov.ng/wp-content/uploads/2025/07/NDP-ACT-GAID-2025-MARCH-20TH.pdf)
- **Exemple d'application** : amende de **₦555,8 millions contre Fidelity Bank Plc** (≈ 0,1 % de son CA 2023) pour traitement sans consentement — [Mondaq](https://www.mondaq.com/nigeria/data-protection/1666780/nigeria-data-privacy-law-2025-ndpa-gaid-guide)
- La NDPC a publié un **Rapport annuel 2025** et de nouveaux régimes (compliance audit, compliance notice) renforçant la redevabilité — [NDPC Annual Report 2025](https://ndpc.gov.ng/wp-content/uploads/2026/06/NDPC-Annual-Report-2025-1-1.pdf)

### Inferences
- Pour un auditeur au Nigeria fin 2026, le référentiel opposable est **NDPA 2023 + GAID 2025** ; citer le NDPR 2019 est désormais obsolète (sauf historique). La notion de **DCPMI** (seuils fondés sur le volume/sensibilité des données) détermine le niveau d'obligations (DPO, audit annuel, enregistrement) et le plafond d'amende.
- L'amende Fidelity Bank montre que la NDPC applique un calcul proportionnel au CA, bien en-deçà du plafond de 2 % — utile pour calibrer l'argumentaire de risque.

### Gaps
- Conflit mineur sur la date de signature (12 vs 14 juin 2023) et d'émission du GAID (12 vs 20 mars 2025) ; une source secondaire évoque une fourchette 1-2 % non corroborée par le texte.

---

## Q4 — Kenya : Data Protection Act 2019, ODPC

### Takeaway
Le **Data Protection Act No. 24 of 2019** crée l'**Office of the Data Protection Commissioner (ODPC)**. L'application repose sur enquêtes de plaintes → enforcement notices → penalty notices. L'ODPC est devenu l'un des régulateurs les plus actifs d'Afrique (357 déterminations, 134 enforcement notices, 20 penalty notices, 184 ordres d'indemnisation rapportés en janvier 2026).

### Cited Findings
- **DPA 2019** établit l'ODPC, mandat principal = faire appliquer les lois de protection des données ; chaîne d'escalade : enforcement notice (en cas de non-conformité) → penalty notice (si l'enforcement notice est ignoré) — [CMS](https://cms.law/en/ken/news-information/enforcement-of-the-data-protection-laws-the-rising-role-of-the-odpc) ; texte : [ODPC — DPA No. 24 of 2019](https://www.odpc.go.ke/wp-content/uploads/2024/02/TheDataProtectionAct__No24of2019.pdf)
- **Première amende (déc. 2022)** : penalty notice contre **Oppo Kenya, KES 5 millions**, précédé d'un enforcement notice — [Mondaq](https://www.mondaq.com/data-protection/1269470/office-of-the-data-protection-commissioner-imposes-its-first-fine-under-the-kenya-data-protection-act)
- Amendes de **KES 1,85 M à 4,55 M** sur trois entités (dont une école) — [Clyde & Co](https://www.clydeco.com/en/insights/2023/10/data-protection-compliance-in-kenya-odpc)
- **Whitepath/Regus Kenya : KES 10 millions** pour une brèche de données — [Mondaq](https://www.mondaq.com/data-protection/1309800/odpc-fines-whitepath-regus-kenya-kes-10-million-for-data-breach)
- **Liquid Telecom** condamné à payer **Sh700 000** (2025) + enforcement notice — [AllAfrica](https://allafrica.com/stories/202511100110.html)
- **Bilan janvier 2026** : 357 déterminations, 134 enforcement notices, 20 penalty notices, **184 ordres d'indemnisation** aux plaignants — [AllAfrica](https://allafrica.com/stories/202601260168.html) ; [Capital Business](https://www.capitalfm.co.ke/business/2026/01/odpc-issues-184-compensation-orders-to-data-protection-complainants)
- Cadre complété par les **Data Protection (Complaints Handling and Enforcement) Regulations** — [ODPC](https://www.odpc.go.ke/wp-content/uploads/2024/03/THE-DATA-PROTECTION-COMPLAINTS-HANDLING-AND-ENFORCEMENT.pdf)

### Inferences
- Le Kenya fonctionne sur un modèle « enforcement notice d'abord, amende ensuite » : la **remédiation après notification** est donc centrale dans la stratégie de conformité et explique l'intérêt des audits de sécurité préventifs.
- Plusieurs amendes sanctionnent directement des **brèches de données / défaut de sécurité** (Regus, Liquid Telecom), ce qui ancre le DPA 2019 comme référentiel pertinent pour un pentest.

### Gaps
- Le plafond statutaire exact des amendes du DPA 2019 (la loi prévoit jusqu'à KES 5 M ou 1 % du CA annuel selon le texte) et la procédure d'appel n'ont pas été reconfirmés sur la source primaire dans cette recherche.

---

## Q5 — Autres pays clés (Ghana, Égypte, Maroc, Tunisie, Sénégal, Côte d'Ivoire, Rwanda)

### Takeaway
Tous disposent d'une loi de protection des données et d'une autorité nationale. Pionniers : Tunisie (2004) et Sénégal (2008), Maroc (2009), Ghana (2012). Vagues plus récentes et alignées GDPR : Égypte (2020, régulateur encore à opérationnaliser), Rwanda (2021, localisation des données). La Côte d'Ivoire (2013) sépare protection des données (ARTCI) et cybercriminalité.

### Cited Findings

**Ghana — Data Protection Act, 2012 (Act 843)**
- En vigueur le **16 octobre 2012** ; administré par la **Data Protection Commission** ; enregistrement obligatoire des data controllers ; amende maximale ≈ **US$10 500 ou jusqu'à 10 ans d'emprisonnement** (source 2021, à vérifier) — [Wikipedia — DPA 2012](https://en.wikipedia.org/wiki/Data_Protection_Act,_2012) ; [Al Tamimi](https://www.tamimi.com/law-update/march-2021/articles/african-nations-apply-the-gold-standard-of-data-protection-a-round-up/) ; [DLA Piper Ghana](https://www.dlapiperdataprotection.com/index.html?c=GH&t=law)

**Égypte — Personal Data Protection Law No. 151 of 2020**
- Entrée en vigueur **14-15 octobre 2020** (sources divergentes) ; inspirée du GDPR ; exclut les données traitées par la Banque centrale d'Égypte et entités sous sa supervision ; période de grâce (une source : 21 mois ; autre : 1 an après les règlements d'application) — [trade.gov](https://trade.gov/market-intelligence/egypt-data-protection) ; [Latham & Watkins](https://www.lw.com/en/offices/admin/upload/SiteAttachments/Egypts-Personal-Data-Protection-Regime-vs-the-GDPR-A-Comparison.pdf) ; [MoFo Egypt](https://mofo.com/privacy-library/egypt)
- Prévoit la création d'un **Personal Data Protection Center** (autorité) — opérationnalisation lente (voir Gaps)

**Maroc — Loi 09-08 et CNDP**
- Loi **09-08 promulguée le 18 février 2009**, calquée sur la directive 95/46/CE ; décret d'application n° 2-09-165 du 21 mai 2009 ; régulateur = **CNDP** (indépendant) ; amendes jusqu'à **MAD 300 000** pour certaines violations + sanctions pénales (ex. transfert illicite à l'étranger) ; réforme vers alignement GDPR à l'étude — [CMS Morocco](https://cms.law/en/int/expert-guides/cms-expert-guide-to-data-protection-and-cyber-security-laws/morocco) ; [Chambers 2026](https://chambers.com/practice-guides/guides/data-protection-privacy-2026/morocco/law-and-practice) ; [DLA Piper Morocco](https://www.dlapiperdataprotection.com/index.html?c=MA&t=law)

**Tunisie — Loi organique n° 2004-63 du 27 juillet 2004, INPDP**
- Régulateur = **INPDP** (Instance nationale de protection des données personnelles) ; la Tunisie est pionnière de la région dès 2002 ; définition large des données (identification directe/indirecte) — [Loi 2004-63 (texte FR)](https://legislation-securite.tn/wp-content/uploads/sites/5/2023/11/Loi-n°-2004-63-du-27-Juillet-2004-Fr.pdf) ; [DLA Piper Tunisia](https://www.dlapiperdataprotection.com/?t=law&c=TN)

**Sénégal — Loi n° 2008-12 du 25 janvier 2008, CDP**
- Protège la vie privée contre le traitement des données ; régulateur = **Commission de Protection des Données personnelles (CDP)** ; décret d'application 2008-721 (juin 2008) ; fortement inspirée de la loi française de 1978 ; projet de réforme 2019 (remplacer la CDP par une APDP) — statut non confirmé — [WIPO Lex loi 2008-12](https://www.wipo.int/wipolex/edocs/lexdocs/laws/fr/sn/sn009fr.pdf) ; [ITU — CDP Sénégal](https://itu.int/en/ITU-D/Regulatory-Market/Documents/Events2017/Benin/Presentations/Day%202/Session%2010.2_%20FALL_%20CDP-Sénégal.pdf) ; [Osiris — réforme](https://www.osiris.sn/le-senegal-va-reviser-la-loi-sur-la-protection-des-donnees-personnelles.html)

**Côte d'Ivoire — Loi n° 2013-450 (protection des données) et Loi n° 2013-451 (cybercriminalité)**
- **Loi 2013-450 du 19 juin 2013** (une source CNUCED indique 13 juin) : traitement des données soumis à **déclaration préalable** (art. 5) auprès de l'autorité = **ARTCI** (désignée autorité de protection des données par le décret 2012-293) ; la **cybercriminalité** relève de la loi distincte **2013-451** ; stratégie nationale de cybersécurité en projet — [Conseil de l'Europe — Côte d'Ivoire](https://www.coe.int/en/web/octopus/-/cote-ivoire) ; [DLA Piper Côte d'Ivoire](https://www.dlapiperdataprotection.com/index.html?c=CI&t=law) ; [Village de la Justice](https://www.village-justice.com/articles/adresse-une-donnee-caractere-personnel-sens-loi-ivoirienne-2013,37747.html)

**Rwanda — Law No. 058/2021 (protection des données), NCSA**
- Promulguée **13 octobre 2021**, en vigueur **15 octobre 2021** ; autorité de supervision = **NCSA (National Cyber Security Authority)** ; **portée extraterritoriale** ; **enregistrement obligatoire** + certificat de protection des données ; **localisation des données** (stockage au Rwanda sauf entités enregistrées avec certificat NCSA pour stockage à l'étranger) ; transferts soumis à autorisation NCSA / consentement / autre base ; **période de transition de 2 ans** pour les opérateurs existants — [MINICT Rwanda](https://minict.gov.rw/news-detail/rwanda-passes-new-law-protecting-personal-data) ; [Hogan Lovells](https://www.hoganlovells.com/en/publications/key-features-of-the-new-rwandan-data-protection-law) ; [PwC Rwanda](https://www.pwc.com/rw/en/assets/pdf/data-protection-in-rwand.pdf) ; [DLA Piper Rwanda](https://www.dlapiperdataprotection.com/index.html?c=RW&t=law)
- Critique d'Article 19 : la NCSA manquerait d'indépendance — [Article 19](https://www.article19.org/resources/rwanda-data-protection-bill-must-incorporate-free-speech-safeguards)

### Inferences
- **Deux familles** : (1) pays francophones/arabophones du droit civil (TN, SN, MA, CI) avec modèle « déclaration préalable + autorité type CNIL » hérité de la loi française/directive 95/46 ; (2) vague récente alignée GDPR (EG, RW, + NG/KE/ZA) avec droits des personnes, DPO, notification de brèches. Un auditeur doit adapter la terminologie (déclaration vs accountability) au régime applicable.
- Le Rwanda est notable pour ses exigences de **localisation des données** et de **certification/enregistrement** auprès d'une autorité qui est aussi l'agence nationale de cybersécurité (NCSA) — point d'attention direct pour l'architecture et l'hébergement.

### Gaps
- Statut d'opérationnalisation et pouvoir de sanction effectif du **Egypt Personal Data Protection Center** fin 2026 non confirmé (les règlements d'application / décrets exécutifs ont tardé).
- Chiffres d'amendes actualisés et jurisprudence récente pour TN, SN, CI, GH non trouvés.
- Statut d'adoption de la réforme sénégalaise (APDP) et des éventuels amendements tunisiens non confirmé.
- Montant exact de la pénalité ghanéenne à revérifier sur le texte d'Act 843.

---

## Q6 — Initiatives régionales : Smart Africa, CERT africains, ISO 27001

### Takeaway
Smart Africa a structuré en 2025 un **African Network of Cybersecurity Authorities (ANCA)** (constitution + stratégie 5 ans) et pilote un **ANCA-CERT régional hébergé au Maroc** (en cours de mise en place). Un **Continental Cybersecurity Blueprint** (2023, sous l'égide de la Côte d'Ivoire) existe. La maturité CERT nationale reste inégale ; ISO/IEC 27001 est présent surtout via des prestataires certifiés, pas comme obligation continentale.

### Cited Findings
- **ANCA** : Smart Africa a adopté **la constitution et une stratégie 5 ans** de l'ANCA en février 2025 pour les défis transfrontaliers — [Smart Africa — ANCA constitution](https://smartafrica.org/smart-africa-adopts-its-constitution-and-5-year-strategy-for-the-african-network-of-cybersecurity-authorities-anca-to-tackle-cross-border-cybersecurity-challenges-across-the-continent/)
- **ANCA-CERT** : CERT régional **hébergé au Maroc**, au service des membres ANCA, encore en cours d'établissement — [Smart Africa — ANCA](https://smartafrica.org/more-countries-express-interest-in-joining-as-the-african-network-of-cybersecurity-authorities-anca-continues-to-strengthen-collaboration-and-cyber-capacity-building-in-africa/)
- **Continental Cybersecurity Blueprint** développé en 2023 sous la direction de la Côte d'Ivoire — [Smart Africa — ANCA](https://smartafrica.org/more-countries-express-interest-in-joining-as-the-african-network-of-cybersecurity-authorities-anca-continues-to-strengthen-collaboration-and-cyber-capacity-building-in-africa/)
- Partenariat **e-Crime Bureau (cabinet certifié ISO/IEC 27001) × Smart Africa Secretariat** pour renforcer les capacités cyber — [New Times Rwanda](https://www.newtimes.co.rw/article/41288/news/featured/stronger-cyber-defences-central-to-new-e-crime-bureau-smart-africa-partnership)
- Un sommet régional ITU a mis l'accent sur l'adoption de standards internationaux, notamment **ITU-T X.1060** (gestion d'un centre de cyberdéfense) — distinct d'ISO 27001 — [ITU Regional Cybersecurity Summit](https://www.itu.int/en/ITU-T/Workshops-and-Seminars/2023/1120/Documents/Summary-Regional%20Cybersecurity%20Summit%20for%20Africa.pdf)
- **Paysage CERT** : une slide ITU (2018) dénombrait **18 pays africains avec des CIRT nationaux** (dont KE, NG, EG, MA) — chiffre possiblement obsolète — [ITU slide](https://www.itu.int/en/ITU-D/Capacity-Building/Documents/IG_workshop_August2018/Presentations/Session5_SergeZongorev.pdf)
- **Égypte : EG-CERT** (centre de confiance pour les services cyber ; CERT national établi en 2009) — [Wikipedia CSIRT](https://www.wikipedia.org/wiki/CSIRT)
- **Maroc : maCERT** (équipe nationale) — [ITU/OIC-CERT slide](https://www.itu.int/en/ITU-T/Workshops-and-Seminars/cybersecurity/Documents/PPT/S7P1_Esam_ABK_.pdf)
- **Kenya : KE-CIRT/cc** (CERT national), membre de FIRST — [Osiris](https://www.osiris.sn/pourquoi-le-senegal-n-est-il-pas-un-pays-leader-en-matiere-de-cybersecurite-en.html)
- Études 2024 : l'Afrique **manque de préparation CERT** et de cadres transfrontaliers — [ITWeb Africa](https://itweb.africa/article/africa-lacks-computer-emergency-response-team-readiness/KzQenMjVJkrMZd2r) ; [Dark Reading](https://www.darkreading.com/cybersecurity-analytics/study-africa-cybersecurity-improves-but-lacks-cross-border-frameworks)
- **AfricaCERT** = organisation de coordination continentale des CSIRT (projet historique AFRINIC) — [AfricaCERT project PDF](https://lists.afrinic.net/pipermail/africann/attachments/20110805/1231554c/africacert_project-public-0001.pdf)

### Inferences
- Pour un auditeur, **ISO/IEC 27001 (SMSI)** reste la norme internationale de facto que les organisations africaines matures visent (via certification ou alignement), mais il n'existe **pas de mandat continental** l'imposant ; elle apparaît surtout comme exigence contractuelle/sectorielle et via des prestataires certifiés. **ITU-T X.1060** est le cadre promu régionalement pour structurer un centre de cyberdéfense.
- La coordination régionale (ANCA / ANCA-CERT / Blueprint / AfricaCERT) est utile pour contextualiser la capacité de réponse aux incidents d'un pays, mais la maturité réelle est hétérogène et plusieurs structures sont encore « en cours de mise en place ».

### Gaps
- Statut opérationnel fin 2026 de l'**ANCA-CERT** (Maroc) non confirmé (annoncé « en cours »).
- Noms/identifiants et statut actuel exacts des CERT nationaux (NC4 Kenya, ngCERT Nigeria sous NCC, DGSSI/maCERT Maroc, CSIRT national ZA) non entièrement reconfirmés sur sources primaires 2026 ; sources partiellement datées/contradictoires (ex. une source affirme à tort que le Kenya serait le seul à avoir un CERT national, contredite par la liste ITU).
- Taux de certification ISO 27001 chiffré par pays africain : non trouvé.

---

## Note transversale — « Comment un auditeur référence chaque cadre »

| Cadre | Portée pratique pour un pentest/audit sous autorisation |
|---|---|
| **Malabo (AU)** | Référentiel d'harmonisation ; citer comme contexte, mais s'appuyer sur la loi nationale de transposition (lie les États, pas les entreprises). |
| **POPIA (ZA)** | Art. 19 = mesures techniques/organisationnelles raisonnables → base directe d'un audit sécurité ; brèche = amende jusqu'à R10 M + pénal 10 ans. |
| **ECT Act / Cybercrimes Act (ZA)** | Cryptographie, signatures, spam, infractions cyber et (à terme) signalement d'incident. |
| **NDPA 2023 + GAID 2025 (NG)** | Enregistrement DCPMI, DPO, audit de conformité annuel ; amende jusqu'à 2 % du CA ; NDPR 2019 obsolète. |
| **DPA 2019 (KE)** | Enforcement notice → penalty notice ; nombreuses amendes liées à des brèches → audits préventifs valorisés. |
| **Lois nationales (GH, EG, MA, TN, SN, CI, RW)** | Vérifier : enregistrement/déclaration préalable, DPO, notification de brèche, localisation (RW), transferts internationaux, autorité compétente. |
| **ISO/IEC 27001 + ITU-T X.1060** | Normes de référence pour SMSI et centre de cyberdéfense ; non obligatoires au niveau continental mais attendues contractuellement. |

**Rappel méthodologique** : toutes les lois ci-dessus imposent des obligations de **sécurité des traitements** et, pour les plus récentes, de **notification des violations** — ce sont les points d'ancrage défensifs/conformité qu'un rapport d'audit doit cartographier par juridiction.
