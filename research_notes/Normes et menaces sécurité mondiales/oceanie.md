# Normes, cadres et réglementations de sécurité de l'information et de protection des données en Océanie (état fin 2026)

> Périmètre : Australie, Nouvelle-Zélande, îles du Pacifique. Angle strictement défensif / conformité, destiné à alimenter la base de connaissances d'un outil d'audit (pentest sous autorisation). Aucun mode opératoire offensif.
>
> **Note de fiabilité** : les sites officiels australiens `cyber.gov.au` et `oaic.gov.au` renvoient HTTP 403 à la récupération automatisée ; les constats ci-dessous s'appuient sur les extraits de recherche de ces domaines et sur des sources secondaires fiables (cabinets juridiques, ANAO, législation consolidée). Les URL officielles sont citées pour vérification manuelle.

---

## Australie — Privacy Act 1988 et réforme récente ; Notifiable Data Breaches (NDB)

### Takeaway
Le Privacy Act 1988 (Cth) reste la loi-cadre de protection des données ; une première « tranche » de réforme (Privacy and Other Legislation Amendment Act 2024) est entrée en vigueur fin 2024–2025, introduisant un tort statutaire pour atteinte grave à la vie privée, un régime de sanctions à paliers (jusqu'à 50 M AUD), et des obligations sur les décisions automatisées. Une seconde tranche (Privacy Amendment (Personal Data Protection) Bill 2026) est au stade projet/consultation. Le schéma NDB impose la notification des violations « susceptibles de causer un préjudice grave » dans un délai d'évaluation de 30 jours.

### Cited Findings
- Le **Privacy and Other Legislation Amendment Act 2024 (Cth)** (« tranche 1 ») a été adopté en novembre 2024 et a reçu la sanction royale le **10 décembre 2024** ; il couvre la vie privée des enfants, les violations de données, les sanctions, les décisions automatisées, les politiques de confidentialité et une infraction de doxxing — [Norton Rose Fulbright](https://www.nortonrosefulbright.com/en/insights/publications/2024/12/australian-privacy-alert-parliament-passes-major-and-meaningful-privacy-law-reform) ; [MinterEllison](https://www.minterellison.com/insights/2025/01/privacy-and-other-legislation-amendment-act-2024-now-in-effect)
- Un **nouveau tort statutaire pour atteinte grave à la vie privée** (serious invasions of privacy) est entré en vigueur le **10 juin 2025**, comme cause d'action autonome — [FTI Consulting](https://www.fticonsulting.com/uk/insights/articles/australian-privacy-law-reforms-take-effect)
- Les dispositions sur les **décisions automatisées** (transparence dans les politiques de confidentialité) bénéficiaient d'un **délai de grâce de 2 ans se terminant le 10 décembre 2026** (donc désormais applicables) — [Attorney-General's Dept consultation](https://www.ag.gov.au/rights-and-protections/privacy)
- Le Privacy Act est complété par les **Privacy Regulations 2025** et le **Privacy (Credit Reporting) Code 2025** (remplacent le Privacy Regulation 2013 qui devait expirer le 1er avril 2026) — [Attorney-General's Dept](https://www.ag.gov.au/rights-and-protections/privacy)
- Une **seconde tranche** est en préparation : **Privacy Amendment (Personal Data Protection) Bill 2026** (~40 propositions issues du Privacy Act Review Report de février 2023) — statut projet/consultation, non confirmé adopté — [Allens, sept. 2026](https://www.allens.com.au/insights-news/insights/2026/09/a-new-era-for-privacy-what-the-proposed-privacy-act-reforms-mean-in-practice/) ; [Corrs, juin 2025](https://www.corrs.com.au/insights/australias-ongoing-privacy-reforms-bolstering-australias-privacy-regulatory-framework)
- **Régime de sanctions civiles (s. 13G)** pour personne morale : le maximum est le **plus élevé** de trois montants — **50 M AUD**, **3× le bénéfice** tiré de la violation, ou **30 % du chiffre d'affaires ajusté** (adjusted turnover) si le bénéfice ne peut être déterminé — [OAIC, guide chap. 6](https://oaic.gov.au/about-us/our-regulatory-approach/guide-to-privacy-regulatory-action/chapter-6-civil-penalties/) ; [Ashurst](https://www.ashurst.com/en/insights/australias-massive-new-privacy-penalties-become-law-but-will-be-clarified/)
- Ce plafond relevé provient de l'amendement de 2022 (en vigueur déc. 2022) ; auparavant le plafond était ~2,2 M AUD — [Hall & Wilcox](https://hallandwilcox.com.au/de/news/privacy-penalties-the-beginning-of-a-new-era/)
- Le POLA Act 2024 a ajouté une **sanction civile distincte s. 13H** (contraventions de gravité moindre, régime à paliers) — [OAIC news](https://www.oaic.gov.au/news) ; [Clyde & Co](https://www.clydeco.com/es/insights/2024/11/key-privacy-reforms-a-three-tiered-civil-penalty-r)
- **Premier précédent judiciaire** : Australian Clinical Labs (brèche Medlab Pathology) — pénalité de **5,8 M AUD** sous l'ancien plafond ; procédure aussi engagée contre Medibank — [Hall & Wilcox](https://hallandwilcox.com.au/fr/news/privacy-penalties-the-beginning-of-a-new-era/) ; [OAIC NDB report Jan–Jun 2024](https://oaic.gov.au/__data/assets/pdf_file/0013/242050/Notifiable-data-breaches-report-January-to-June-2024.pdf)
- **Schéma NDB** : une entité doit prendre toutes les mesures raisonnables pour **évaluer dans les 30 jours calendaires** (à compter du moment où elle soupçonne une eligible data breach) si la violation est **susceptible de causer un préjudice grave** (serious harm) ; si confirmé, notification à l'OAIC et aux individus concernés — [OAIC, Part 4 NDB scheme](https://www.oaic.gov.au/privacy/privacy-guidance-for-organisations-and-government-agencies/preventing-preparing-for-and-responding-to-data-breaches/data-breach-preparation-and-response/part-4-notifiable-data-breach-ndb-scheme)
- Le **préjudice grave** peut être physique, psychologique, émotionnel, financier ou réputationnel ; « likely » = plus probable qu'improbable — [OAIC, Part 4](https://www.oaic.gov.au/privacy/data-breaches/what-is-a-notifiable-data-breach/)

### Inferences
- Pour un auditeur/pentester : au 26 décembre 2026, l'ensemble de la tranche 1 (y compris décisions automatisées) est applicable ; le tort statutaire crée un risque contentieux direct au-delà de l'action régulatoire de l'OAIC.
- Le plafond à paliers (50 M / 3× bénéfice / 30 % CA) doit être présenté dans un rapport comme « exposition maximale » et non comme une amende automatique — c'est la Federal Court qui fixe le montant.

### Gaps
- Statut d'adoption exact du Privacy Amendment (Personal Data Protection) Bill 2026 non confirmé (vérifier le Federal Register of Legislation).
- Formulation consolidée actuelle de la s. 13G (une réforme vise à retirer la mention « serious or repeated ») non vérifiée sur le texte en vigueur.

---

## Australie — Essential Eight (ACSC/ASD), Information Security Manual (ISM), PSPF

### Takeaway
L'Essential Eight (E8) est le socle de 8 stratégies de mitigation de l'ASD, évalué via un **modèle de maturité à 4 niveaux (0 à 3)**. L'ISM est le cadre technique de référence de l'ASD (principes + guidelines), volontaire sauf obligation légale. Pour les entités fédérales non-corporate, le **PSPF rend l'E8 obligatoire au niveau de maturité 2**. La dernière refonte substantielle du modèle date de **novembre 2023** (pas de refonte « novembre 2025 » — clarification importante) ; l'ASD fait évoluer l'E8 vers une approche « Essentials » plus large et fondée sur des principes.

### Cited Findings
**Les huit stratégies de mitigation (E8)** — [ASD Essential Eight explained](https://www.cyber.gov.au/business-government/asds-cyber-security-frameworks/essential-eight/essential-eight-explained) ; [E8 maturity model / ISM mapping](https://www.cyber.gov.au/resources-business-and-government/essential-cybersecurity/essential-eight/essential-eight-maturity-model-ism-mapping) :
1. **Application control** — restreindre l'exécution (exécutables, bibliothèques, scripts, installeurs…) à un ensemble approuvé par l'organisation
2. **Patch applications** — correctifs des applications
3. **Patch operating systems** — correctifs des systèmes d'exploitation
4. **Multi-factor authentication (MFA)**
5. **Restrict administrative privileges** — limiter les privilèges admin
6. **Configure Microsoft Office macro settings** — restreindre les macros Office
7. **User application hardening** — durcissement des applications utilisateur
8. **Regular backups** — sauvegardes régulières (retenues selon la criticité métier ; les comptes non privilégiés ne peuvent ni modifier ni supprimer les sauvegardes ; restauration testée lors des exercices de reprise)

- **Modèle de maturité** : 4 niveaux définis, **Maturity Level Zero à Maturity Level Three** ; les cibles opérationnelles vont de ML1 à ML3 — [ASD maturity model](https://www.cyber.gov.au/acsc/view-all-content/publications/essential-eight-maturity-model)
- **Mise à jour de novembre 2023** (et non 2025) : clarifications du modèle, **réintroduction du niveau Zéro**, exigence de **réponse sous 48 h aux vulnérabilités des services en ligne** (dès ML1), nouveau standard minimal de MFA, et exigence de **mise à jour d'un niveau sur l'ensemble des 8 contrôles avant de viser un niveau supérieur** ; au ML3 ajout d'**automatisation de la gestion des correctifs** — [ASD E8 maturity model changes (27 nov. 2023)](https://www.cyber.gov.au/resources-business-and-government/essential-cyber-security/essential-eight/essential-eight-maturity-model-changes) ; [iTnews](https://www.itnews.com.au/news/acsc-reinstates-level-zero-maturity-rating-in-essential-eight-567356) ; [BeyondTrust](https://beyondtrust.com/blog/entry/essential-eight-maturity-model-updates)
- **Pas de refonte formelle annoncée pour 2026** à fin 2025 ; l'ASD fait évoluer l'E8 vers une **approche plus large, fondée sur des principes** (« ASD's Essentials series », mitigations priorisées et informées par la menace, avec contenu spécifique par technologie), destinée à terme à remplacer l'ensemble figé de contrôles — [TechRepublic, déc. 2025](https://www.techrepublic.com/article/news-apac-essential-eight-changes-for-australian-orgs/) ; [ASD Essentials series](https://www.cyber.gov.au/publication/annual-cyber-threat-report-2025-26/resilience/asds-essentials-series)

**ISM** :
- Produit par l'**Australian Signals Directorate (ASD)** ; cadre de cybersécurité applicable via le propre cadre de gestion des risques de l'organisation, pour protéger IT et OT — [ISM latest](https://www.cyber.gov.au/ism/latest/using-the-cyber-security-framework)
- **Statut juridique** : le respect de l'ISM est **généralement volontaire** ; obligatoire seulement si une loi ou une directive l'impose ; en cas de conflit, la loi prime (contrôles ISM 3-1, 3-2, 1-6) — [ISM, Using the framework (déc. 2026)](https://www.cyber.gov.au/ism/latest/using-the-cyber-security-framework)
- **Structure** : *principes* (orientation stratégique) + *guidelines* (contrôles pratiques), répartis sur 6 fonctions : **govern, identify, protect, detect, respond, recover**
- **Cadre de gestion des risques** inspiré de **NIST SP 800-37**, en 6 étapes (définir le système, sélectionner les contrôles, les implémenter, les évaluer, autoriser le système, le surveiller)
- Contrôles **marqués par niveau de classification** : OS (OFFICIAL: Sensitive), P (PROTECTED), S (SECRET), TS (TOP SECRET)
- **Versions récentes** : éditions **septembre 2026** et **décembre 2026** publiées (cadence de mise à jour régulière) — [cyber.gov.au ISM](https://www.cyber.gov.au/ism/latest/using-the-cyber-security-framework)

**PSPF (Protective Security Policy Framework)** :
- Le PSPF **oblige toutes les entités fédérales non-corporate (non-corporate Commonwealth entities, NCCE)** à implémenter l'**E8 au Maturity Level 2** pour atteindre une maturité PSPF « Managing » ; depuis le 1er juillet 2022, c'est la **Policy 14** (anciennement Policy 10) — [protectivesecurity.gov.au](https://protectivesecurity.gov.au/node/898) ; [Protiviti](https://www.protiviti.com/au-en/blogs/australia-government-cybersecurity-soci-critical-infrastructure-pspf-essential8)
- La politique cyber du PSPF impose d'implémenter les **principes de l'ISM** de l'ASD — [protectivesecurity.gov.au](https://protectivesecurity.gov.au/node/898)
- Le PSPF n'est **pas obligatoire** pour les corporate Commonwealth entities / government business enterprises (mais certaines l'adoptent) — [Protiviti](https://www.protiviti.com/au-en/blogs/australia-government-cybersecurity-soci-critical-infrastructure-pspf-essential8)
- **PSPF Direction 002-2026** (nouvelle directive obligatoire) : chaque NCCE doit réaliser un *Legacy Technology Stocktake*, un *Legacy Technology Risk Management Plan* et les rapporter d'ici le **31 mars 2027** (source vendeur, à vérifier) — [Rimini Street](https://www.riministreet.com/blog/pspf-direction-002-2026-what-to-do-next/)
- **Déficit de conformité constaté** : l'ANAO a jugé que la mise en œuvre des stratégies de mitigation par les entités auditées n'était « pas pleinement efficace » et ne satisfaisait pas pleinement les exigences obligatoires — [ANAO](https://www.anao.gov.au/work/performance-audit/cyber-security-strategies-non-corporate-commonwealth-entities)

### Inferences
- L'E8 ML2 via PSPF Policy 14 est la référence « plancher » attendue pour toute entité gouvernementale fédérale ; dans un rapport d'audit, l'absence d'un des 8 contrôles à ML2 constitue un écart de conformité PSPF explicite.
- La transition annoncée vers « ASD's Essentials series » signifie qu'un rapport devrait dater explicitement sa référence (« E8 maturity model, nov. 2023 ») car le cadre est en cours de refonte.

### Gaps
- Texte intégral des exigences par niveau de maturité (contrôles détaillés ML1/ML2/ML3) non extrait directement (pages cyber.gov.au bloquées) — à récupérer manuellement sur les PDF ASD.
- Statut officiel exact de la PSPF Direction 002-2026 (confirmé par une seule source vendeur).

---

## Australie — Security of Critical Infrastructure Act (SOCI) ; rôle ACSC/ASD

### Takeaway
Le SOCI Act 2018 couvre 11 secteurs d'infrastructure critique avec des « positive security obligations » (registre d'actifs, obligations de déclaration d'incident, programme de gestion des risques / CIRMP). La réforme la plus récente en vigueur est le **SOCI and Other Legislation Amendment (Enhanced Response and Prevention) Act 2024** (majorité en vigueur le 20 décembre 2024). Une revue indépendante (janv. 2026) et une consultation de modernisation sont en cours. L'ACSC (au sein de l'ASD) est l'autorité technique et le point de déclaration des incidents.

### Cited Findings
- Le cadre SOCI a été étendu par deux tranches (2021 et 2022) : application à **11 secteurs d'infrastructure critique**, introduction des **positive security obligations** dont les **programmes de gestion des risques (Risk Management Program / CIRMP)**, et des **enhanced obligations** pour les *Systems of National Significance (SoNS)* — [Aph Bills Digest SLACIP](https://aph.gov.au/Parliamentary_Business/Bills_Legislation/bd/bd2122a/22bd055) ; [Allens](https://allens.com.au/insights-news/insights/2022/04/The-full-spectrum-of-amendments-to-the-Security-of-Critical-Infrastructure-regime)
- **Réforme 2024** : le *SOCI and Other Legislation Amendment (Enhanced Response and Prevention) Act 2024* a déplacé les obligations de sécurité des télécoms (ex-Part 14 du Telecommunications Act 1997) vers le SOCI Act ; **majorité des dispositions en vigueur le 20 décembre 2024** — [Pinsent Masons](https://www.pinsentmasons.com/out-law/analysis/security-critical-infrastructure-act-amendments-explained)
- La réforme 2024 **clarifie que le SOCI s'applique aux systèmes de stockage de données** faisant partie d'un actif CI primaire (impact sur les obligations de déclaration, de registre d'actifs et de CIRMP), **étend les pouvoirs d'assistance gouvernementale** au-delà des incidents cyber, et encadre le partage d'informations protégées — [Pinsent Masons](https://www.pinsentmasons.com/out-law/analysis/security-critical-infrastructure-act-amendments-explained)
- **Revue indépendante du SOCI Act** (Dr Jill Slay) remise le **31 janvier 2026** ; consultation de Home Affairs sur une modernisation désormais close ; propositions d'étendre le périmètre (services d'IA, CDN, hyperscalers cloud, drones, actifs spatiaux) et d'aligner sur le cadre prudentiel APRA — **propositions, non adoptées** — [Home Affairs consultation](https://www.homeaffairs.gov.au/help-and-support/how-to-engage-us/consultations/proposed-amendments-to-streamline-and-modernise-the-soci-act-2018) ; [Independent Review Final Report 2026](https://oia.pmc.gov.au/sites/default/files/posts/2026/04/Independent%20Review%20of%20the%20SOCI%20Act%20-%20Final%20Report%20%282026%29.docx)
- **Rôle ACSC/ASD** : l'ASD produit l'ISM et l'E8 ; l'**ACSC** (Australian Cyber Security Centre, au sein de l'ASD) est le centre technique national et le point de déclaration des incidents (ReportCyber), publie l'Annual Cyber Threat Report — [ASD / cyber.gov.au](https://www.cyber.gov.au/)

### Inferences
- Pour un pentest d'une entité d'infrastructure critique, le CIRMP (règles de gestion des risques SOCI) est le point d'ancrage conformité ; depuis 2024 les systèmes de stockage de données associés entrent clairement dans le périmètre.

### Gaps
- Aucune source confirmant l'adoption (vs projet) des mesures de modernisation 2026 et de l'extension de périmètre — à vérifier sur le Federal Register of Legislation.
- Détail du contenu obligatoire du CIRMP et des délais de déclaration d'incident (12 h / 72 h) non extrait directement ici.

---

## Nouvelle-Zélande — Privacy Act 2020, NZISM, NCSC / (ex-)CERT NZ

### Takeaway
Le Privacy Act 2020 (en vigueur 1er déc. 2020) régit la protection des données, impose des « reasonable security safeguards » et la notification des violations avec préjudice. Le NZISM (produit par le GCSB) est le manuel technique de référence : exigences globales obligatoires pour les ministères/agences mais non contraignantes « as a matter of law ». CERT NZ a été **intégré au NCSC (GCSB)**, intégration **achevée en juillet 2025**, faisant du NCSC l'agence opérationnelle cyber de référence et le point unique de déclaration d'incidents.

### Cited Findings
- **Privacy Act 2020** : remplace le Privacy Act 1993 ; en vigueur le **1er décembre 2020** ; régit collecte, usage, divulgation, stockage, conservation et accès aux informations personnelles (13 Information Privacy Principles) — [legislation.govt.nz Privacy Act 2020](https://legislation.govt.nz/act/public/2020/31/en/latest/) ; [digital.govt.nz](https://www.digital.govt.nz/standards-and-guidance/privacy-security-and-risk/privacy/public-sector-responsibility/domestic-legislation)
- Le Privacy Act impose des **« reasonable security safeguards »** contre l'accès non autorisé, la perte ou la divulgation ; le NCSC renvoie au **NZISM** pour les contrôles de sécurité (chiffrement, conservation des données) — [NCSC guide](https://www.ncsc.govt.nz/protect-your-organisation/keeping-personal-information-safe-a-guide-for-organisations-and-their-suppliers)
- **NZISM** : manuel du gouvernement NZ sur l'assurance de l'information et la sécurité des systèmes ; destiné aux agences gouvernementales ; Crown entities, collectivités locales et secteur privé **encouragés** à l'utiliser — [NCSC NZISM](https://www.ncsc.govt.nz/nzism/) ; [About the NZISM](https://nzism.gcsb.govt.nz/about-the-nzism)
- **Statut NZISM** : les exigences globales (overarching requirements) sont **obligatoires pour les ministères et agences**, mais la conformité au NZISM **n'est pas une obligation légale** ; elle pourrait être rendue contraignante par législation ou directive du Cabinet — [nzism.gcsb.govt.nz §1.2](https://nzism.gcsb.govt.nz/ism-document/pdf/Section/12091)
- **Lien classification** : le PSR (Protective Security Requirements) exige l'usage conjoint du **NZ Government Security Classification System** et du NZISM pour classifier/marquer/traiter l'information ; le **Director-General du GCSB** est l'autorité d'accréditation des systèmes traitant l'information « endorsed/compartmented » — [NZISM v2.7](https://nzism.gcsb.govt.nz/assets/Previous-versions/v2-7/NZISM-V.2.7-2018.pdf)
- **Mécanisme de conformité** : contrôle **1.2.15.C.02 (Must)** — quand le GCSB juge une nouvelle exigence NZISM particulièrement importante, les agences doivent s'y conformer dans les délais spécifiés — [NZISM §1.2](https://nzism.gcsb.govt.nz/ism-document/xml/Section/12091)
- **Version** : NZISM **v3.8 (septembre 2024)** identifiée ; mises à jour périodiques par le GCSB — [NZISM v3.8](https://nzism.gcsb.govt.nz/assets/NZISM/pdf/NZISM-V3.8-September-2024.pdf)
- **Minimum Cyber Security Standards (2025)** : le NCSC publie des standards minimaux distincts — [NCSC Minimum Cyber Security Standards 2025](https://www.ncsc.govt.nz/assets/guidance/Documents/ncsc-minimum-cyber-security-standards-2025.pdf)
- **NCSC** : rattaché au **GCSB (Government Communications Security Bureau)** ; aide les organisations publiques et privées à protéger leurs systèmes contre les menaces cyber avancées — [NCSC](https://www.ncsc.govt.nz/)
- **Fusion CERT NZ → NCSC** : décision du Cabinet en **juillet 2023** ; CERT NZ rejoint le NCSC en **2024** ; **intégration achevée en juillet 2025**, créant une plateforme unique de déclaration d'incidents ; le site CERT NZ a été retiré — [NCSC integration complete](https://www.ncsc.govt.nz/news/reporting-cyber-incidents-now-easier-with-the-completed-integration-of-cert-nz-and-the-ncsc/) ; [GCSB](https://www.gcsb.govt.nz/news/new-zealand-takes-the-first-step-in-creating-a-lead-operational-cyber-security-agency)
- Fusion controversée (perte de confiance du public, manque de consultation) selon InternetNZ et un ancien membre du conseil de CERT NZ — [InternetNZ](https://internetnz.nz/news-and-articles/disappointed-to-see-cert-nz-fold-into-the-gcsb-without-broader-engagement/)

### Inferences
- Pour un rapport d'audit NZ, le point d'ancrage technique est le **NZISM v3.8** et les **Minimum Cyber Security Standards 2025** ; le NCSC (et non plus CERT NZ) est désormais l'interlocuteur unique pour la déclaration d'incidents.
- Le NZISM joue en NZ un rôle analogue à l'ISM australien ; comme pour l'ISM, le référencer dans un rapport nécessite de citer la version et le numéro de contrôle (ex. `x.y.z.C.0n`).

### Gaps
- La version NZISM strictement « en vigueur fin 2026 » (postérieure à v3.8 sept. 2024) n'a pas été confirmée — vérifier nzism.gcsb.govt.nz.
- Délais exacts de notification de violation sous le Privacy Act 2020 (notification « dès que possible » après constat d'un *notifiable privacy breach*) non chiffrés ici précisément.

---

## Îles du Pacifique — état de la législation cyber et CERT régionaux

### Takeaway
Maturité cyber globalement faible et hétérogène. Les **lois sur la cybercriminalité** sont le domaine le plus développé (ex. Fiji Cybercrime Act 2021), tandis que la **protection des données reste largement au stade projet** (aucun État insulaire en développement du Pacifique n'avait de loi complète en vigueur selon une étude UNCTAD ; Vanuatu a un projet de 2024). Des CERT nationaux émergent (CERT Vanuatu, 2021) et un réseau régional, **PaCSON**, coordonne la réponse à incident.

### Cited Findings
- **Protection des données** : selon une étude UNCTAD, **aucun** petit État insulaire en développement du Pacifique n'avait de **loi complète de protection des données en vigueur** ; **Vanuatu** a introduit un **projet de Data Protection and Privacy Act en 2024** — [UNCTAD](https://unctad.org/news/pacific-cyberlaw-gaps-exposed-major-unctad-study) ; [Fiji Times](https://www.fijitimes.com.fj/?p=833708)
- **Fiji** : pas de loi dédiée à la vie privée ; certains aspects couverts par l'**Information Act 2018** ; **Cybercrime Act 2021** fournit un cadre complet pour la cybercriminalité et la preuve électronique — [Fiji Times](https://www.fijitimes.com.fj/?p=833708) ; [Council of Europe – Fiji](https://www.coe.int/web/octopus/-/fiji)
- **Vanuatu** : **CERT Vanuatu** établi en **2021** au sein de la structure cybersécurité gouvernementale ; application par la police et le CERT — [Cyber Security in Vanuatu (NSCS)](https://nscs.gov.vu/images/booklets/Cyber_Security_in_Vanuatu.pdf) ; [CERT Vanuatu launch](https://cert.gov.vu/index.php/news/137-busy-six-months-ends-in-cert-vanuatu-launch)
- **PaCSON (Pacific Cyber Security Operational Network)** : réseau régional de réponse à incident ; Fiji en est membre avec ~15 autres pays/organisations du Pacifique ; focalisé sur le renforcement des capacités de type CERT — [Council of Europe – GLACY+](https://www.coe.int/web/cybercrime/-/glacy-e-pacific-island-nations-are-taking-concrete-steps-toward-strengthening-their-collective-capacities-to-fight-against-cybercrime) ; [PRIF cyber security brief](https://theprif.org/sites/theprif.org/files/documents/policy_brief_cyber_security_low_res_rev4.pdf)
- **Maturité régionale** : évaluation PRIF (liée à Deloitte, 2019) — **faible niveau de maturité cyber** dans la région ; UNCTAD : progrès sur la cybercriminalité mais lacunes majeures en protection des données — [PRIF report](https://theprif.org/sites/theprif.org/files/documents/cyber_security_report_low_res_rev_5.pdf)
- Soutien au renforcement de capacités par l'ITU, le Council of Europe (GLACY+/Octopus) et le NCSC NZ (plan d'action de capacity building) — [ITU Pathways to Cybersecurity in Pacific](https://www.itu.int/en/ITU-D/Regional-Presence/AsiaPacific/Pages/Projects/Pathways%20to%20Cybersecurity%20in%20Pacific/Pathways-to-Cybersecurity-in-Pacific.aspx) ; [NCSC Capacity Building Action Plan](https://www.ncsc.govt.nz/assets/what-we-do/Documents/Capacity-Building-Action-Plan.pdf)

### Inferences
- Pour un audit dans le Pacifique insulaire, il n'existe pas (à de rares exceptions près) de cadre local de protection des données équivalent au Privacy Act ou au RGPD ; la référence pratique sera souvent la loi cybercriminalité locale, les frameworks régionaux/ITU, ou les standards importés (ISO 27001, NIST, voire E8/NZISM pour les acteurs liés à l'Australie/NZ).

### Gaps
- Statut actuel (actif/défunt) de PaCSON ambigu : un acronyme de brief PRIF le marque « (and now defunct) » mais d'autres sources le traitent comme actif — à vérifier.
- Existence d'un CERT national Fiji non confirmée (une source CoE indiquait une étude « en cours de finalisation », possiblement obsolète).
- Adoption finale du Data Protection and Privacy Bill de Vanuatu (2024) non confirmée.
- Données pays-par-pays (PNG, Samoa, Tonga, Îles Salomon, Kiribati, etc.) non couvertes individuellement faute de sources primaires récentes.

---

## Note transversale pour l'auditeur : comment référencer E8 et ISM/NZISM dans un rapport de pentest

### Takeaway
Un pentest et une évaluation de maturité E8 sont des exercices **distincts** : un pentest peut fournir des **preuves** d'écarts de contrôles E8 mais **ne valide pas à lui seul la conformité**. L'ASD publie une méthode d'évaluation formelle (Assessment Process Guide) et des modèles de rapport ; le mapping E8→ISM relie chaque exigence de maturité aux contrôles ISM cités par identifiant.

### Cited Findings
- L'**ASD Essential Eight Assessment Process Guide** (dernière mise à jour **octobre 2024**) décrit le workflow de l'évaluateur : évaluer les contrôles associés à chaque stratégie, puis produire le **security assessment report** ; 3 niveaux cibles (ML1–ML3) — [ASD Assessment Process Guide](https://www.cyber.gov.au/resources-business-and-government/essential-cybersecurity/essential-eight/essential-eight-assessment-process-guide)
- L'ASD fournit un **modèle de rapport d'évaluation** (les évaluateurs peuvent utiliser leur propre modèle pour le branding, mais **toutes les sections du modèle doivent figurer** : comment les exigences du niveau cible ont été testées et implémentées, et justification du résultat) — [ASD Assessment Report Template](https://www.cyber.gov.au/sites/default/files/2023-03/Essential%20Eight%20Assessment%20Report%20Template.docx)
- L'ASD fournit un **plan de test exemple (ML3)** avec colonnes : test ID, description du contrôle, méthodologie de test, résultats — [ASD example test plan ML3](https://www.cyber.gov.au/sites/default/files/2025-03/Example%20Essential%20Eight%20assessment%20test%20plan%20%E2%80%93%20Maturity%20Level%20Three%20%28November%202023%29.docx)
- Une évaluation E8 **indépendante** peut être exigée par une directive/politique gouvernementale, un régulateur, ou un contrat — [ASD Assessment Process Guide](https://www.cyber.gov.au/resources-business-and-government/essential-cybersecurity/essential-eight/essential-eight-assessment-process-guide)
- Le document **Essential Eight Maturity Model to ISM Mapping** relie chaque exigence de maturité aux contrôles ISM — base pour tracer un constat de pentest jusqu'au contrôle ISM de référence — [E8→ISM mapping (oct. 2024)](https://cyber.gov.au/sites/default/files/2025-03/Essential%20Eight%20maturity%20model%20and%20ISM%20mapping%20%28October%202024%29.pdf)
- **Distinction pentest / audit** (handbook Volkis, source consultante, accès direct bloqué mais résumé fiable) : un pentest peut révéler des preuves d'échec E8 (ex. contournement de l'application control ⇒ exigence E8 probablement non satisfaite) mais « n'est pas un audit » ; les pentests internes standards **ne vérifient généralement pas les sauvegardes** (pas de test de restauration) — ce domaine relève plutôt d'une *E8 Maturity Model Assessment* ou d'une *SOE review* ; la portée (endpoints, systèmes d'identité, infra interne) détermine ce que le pentest peut dire de l'E8 — [Volkis handbook](https://handbook.volkis.com.au/client-resources/penetration-testing-and-the-essential-eight/)

### Inferences
- **Bonne pratique de rédaction** : dans un rapport de pentest régional, mapper chaque constat pertinent à (1) la stratégie E8 concernée et son niveau de maturité, et (2) le(s) contrôle(s) ISM via le mapping officiel, en **datant la version du cadre** (« E8 maturity model, nov. 2023 » ; « ISM, déc. 2026 » ; « NZISM v3.8 »).
- Présenter les constats comme **indices de non-conformité** nécessitant une évaluation de maturité formelle pour conclusion définitive, et non comme une certification de niveau de maturité.

### Gaps
- Aucune source officielle ne décrit une procédure formelle d'**intégration des résultats de pentest dans une note de maturité E8** — à confirmer sur les documents ASD.
