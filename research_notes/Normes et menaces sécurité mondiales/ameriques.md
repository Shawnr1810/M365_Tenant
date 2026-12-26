# Normes, cadres et réglementations de sécurité de l'information — Continent américain (état fin 2026)

> Angle : défensif / conformité uniquement. Notes destinées à une base de connaissances d'outil d'audit (pentest sous autorisation). Aucun mode opératoire offensif. État visé : fin 2026 ; le « prévu » est distingué du « en vigueur ».

---

## Q1 — États-Unis : cadres fédéraux NIST (CSF 2.0, SP 800-53, 800-61, 800-115) et rôle de la CISA

### Takeaway
Les publications NIST sont des référentiels volontaires (sauf imposition contractuelle/réglementaire) qui forment le socle technique de la plupart des audits US. Fin 2026 : CSF 2.0 (2024), SP 800-53 Rev. 5, SP 800-61 **Rev. 3** (avril 2025, réaligné sur CSF 2.0) et SP 800-115 (le guide historique de test) sont les versions de référence. La CISA est l'agence opérationnelle fédérale de cyberdéfense civile.

### Cited Findings
- **NIST Cybersecurity Framework (CSF) 2.0** — publié en février 2024 ; ajoute une 6e fonction **Govern** aux cinq historiques (Identify, Protect, Detect, Respond, Recover). Volontaire ; cadre de gouvernance/risque de haut niveau, applicable à toute organisation, plus seulement aux infrastructures critiques. Réf. auditeur : mapper les constats aux fonctions/catégories (ex. « PR.AA-01 »). — [NIST CSF](https://www.nist.gov/cyberframework)
- **SP 800-53 Rev. 5** (« Security and Privacy Controls for Information Systems and Organizations ») — catalogue de contrôles détaillé (familles AC, AU, IR, SC, SI…), socle des autorisations fédérales (FISMA/FedRAMP). Rev. 5 intègre vie privée et chaîne d'approvisionnement ; mises à jour mineures via patch releases. Réf. auditeur : citer l'identifiant de contrôle (ex. « AC-17 Remote Access »). — [SP 800-53](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final)
- **SP 800-61 Rev. 3** — publié **avril 2025**, supersède la Rev. 2 (« Computer Security Incident Handling Guide »). Réorganisé autour des 6 fonctions de CSF 2.0 : Govern/Identify/Protect = préparation, Detect/Respond/Recover = réponse à incident. DOI 10.6028/NIST.SP.800-61r3. — [NIST news](https://www.nist.gov/news-events/news/2025/04/nist-revises-sp-800-61-incident-response-recommendations-and-considerations) ; [PDF final](https://csrc.nist.gov/pubs/sp/800/61/r3/final)
- **SP 800-115** (« Technical Guide to Information Security Testing and Assessment », 2008) — référence méthodologique historique pour les tests de sécurité (revue, identification de cibles, validation de vulnérabilités, tests d'intrusion). Toujours la publication NIST canonique sur le sujet fin 2026 ; non révisée. Réf. auditeur : citer comme méthodologie d'évaluation technique. — [SP 800-115](https://csrc.nist.gov/pubs/sp/800/115/final)
- **CISA (Cybersecurity and Infrastructure Security Agency)** — agence du DHS, cyberdéfense des réseaux civils fédéraux (.gov) et des infrastructures critiques. Émet des **Binding Operational Directives (BOD)** contraignantes pour les agences fédérales, gère le catalogue **KEV (Known Exploited Vulnerabilities)**, publie des avis (ICS/alertes). — [CISA](https://www.cisa.gov/) ; [KEV](https://www.cisa.gov/known-exploited-vulnerabilities-catalog)

### Inferences
- Un rapport d'audit US moderne s'ancre le plus souvent sur CSF 2.0 (vue exécutive) + SP 800-53 (contrôles détaillés) ; 800-61r3 pour l'évaluation de la capacité de réponse à incident ; 800-115 pour justifier la méthode de test.
- Le catalogue KEV de la CISA est une source de priorisation défensive utile dans un rapport de pentest (vulnérabilités activement exploitées à corriger en priorité).

### Gaps
- Je n'ai pas vérifié par recherche fraîche s'il existe fin 2026 une révision en cours de SP 800-115 (une mise à jour a été évoquée historiquement) ; à confirmer sur csrc.nist.gov.

---

## Q2 — États-Unis : programmes de conformité fédéraux et sectoriels (FedRAMP, CMMC, SOC 2, HIPAA, GLBA)

### Takeaway
Ces programmes imposent des contrôles (souvent dérivés de SP 800-53) à des contextes précis : cloud fédéral (FedRAMP), base industrielle de défense (CMMC — **en vigueur contractuellement depuis nov. 2025**), prestataires de services (SOC 2), santé (HIPAA), finance (GLBA). Deux évolutions majeures fin 2026 : FedRAMP bascule vers le modèle « 20x » ; la refonte de la HIPAA Security Rule est **repoussée à juillet 2027** (donc pas encore en vigueur).

### Cited Findings — FedRAMP
- Programme d'autorisation de sécurité des services cloud vendus au gouvernement fédéral US ; contrôles basés sur SP 800-53 (baselines Low/Moderate/High). — [FedRAMP](https://www.fedramp.gov/)
- **FedRAMP 20x** : évolution 2025-2026 passant d'un pilote à des parcours de certification. Pilote Phase 2 nov. 2025 → mars 2026 (premières autorisations pilote le 6 mars 2026) ; Phase 3 en avril 2026 ; **Consolidated Rules for 2026 (CR26)** lancées le 25 juin 2026, en vigueur le 4 juillet 2026 pour les nouvelles certifications 20x, adoption complète (Rev5 existantes + nouvelles) visée au **1er janvier 2027**. Première certification Class A le 25 août 2026 ; première certification Class C conforme CR26 le 29 oct. 2026. Phase 4 (pilote) démarrée le 1er oct. 2026. — [FedRAMP 20x timeline](https://www.fedramp.gov/20x/) ; [CR26](https://www.fedramp.gov/2026-06-25-propelling-change-fedramp-launches-consolidated-rules-for-2026/)
- *Divergence de sources* sur la fin de Phase 4 : une page FedRAMP indique « jusqu'au 30 juin 2027 (FY27 Q3) », une autre « anticipée jusqu'au 31 mars 2027 » — [FedRAMP 20x Phase 4](https://www.fedramp.gov/20x/phase4/)

### Cited Findings — CMMC
- **Cybersecurity Maturity Model Certification** : exigée des contractants du DoD manipulant FCI (Federal Contract Information) et CUI (Controlled Unclassified Information). 3 niveaux : L1 (auto-évaluation, basée sur FAR 52.204-21), L2 (aligné sur SP **800-171**, 110 contrôles, évaluation C3PAO), L3 (sous-ensemble de SP **800-172**, évaluation DIBCAC). — [DoD CMMC](https://dodcio.defense.gov/CMMC/)
- La règle **32 CFR** (programme CMMC) est effective depuis le **16 décembre 2024**. La règle **48 CFR / DFARS** (clause contractuelle, DFARS Case 2019-D041) a été publiée le 10 sept. 2025 et est **effective le 10 novembre 2025**, avec déploiement progressif (Phase 1 sur 12 mois ; Phase 2 prévue ~10 nov. 2026). — [Federal Register](https://www.govinfo.gov/content/pkg/FR-2025-09-10/html/2025-17359.htm) ; [Cooley](https://www.cooley.com/news/insight/2025/2025-09-25-dod-releases-long-awaited-final-rule-implementing-cybersecurity-maturity-model-certification-contract-clause)
- Réf. auditeur : pour un prestataire DoD, cadrer l'audit sur les 110 contrôles NIST 800-171 (L2) et documenter le SPRS score.

### Cited Findings — SOC 2
- **SOC 2** (AICPA) : rapport d'attestation sur les contrôles d'un prestataire de services, selon les **Trust Services Criteria (TSC)** : Security (obligatoire/« common criteria »), Availability, Processing Integrity, Confidentiality, Privacy. Type I (conception à une date) vs Type II (efficacité sur une période, typiquement 3-12 mois). Pas une « loi » : exigence contractuelle/commerciale. — [AICPA SOC 2](https://www.aicpa-cima.com/topic/audit-assurance/audit-and-assurance-greater-than-soc-2)
- Réf. auditeur : les constats de pentest alimentent le critère CC (ex. CC6 Logical & Physical Access, CC7 System Operations) ; un pentest annuel est une attente usuelle d'un rapport SOC 2 Type II.

### Cited Findings — HIPAA (santé)
- **HIPAA Security Rule** (45 CFR Part 160 & 164 Subparts A, C) : protège les ePHI ; exigences administratives, physiques, techniques ; appliquée par **HHS Office for Civil Rights (OCR)**. Règle actuelle **toujours en vigueur**. — [HHS HIPAA Security](https://www.hhs.gov/hipaa/for-professionals/security/index.html)
- Refonte majeure : NPRM publié au Federal Register le **6 janvier 2025** (durcissement cyber : MFA, chiffrement, inventaires d'actifs, tests de vulnérabilité/pénétration réguliers). Règle finale **repoussée à juillet 2027** (cible antérieure mai 2026 abandonnée) ; ~5 000 commentaires reçus, objections sur coûts/délais. **Donc : prévu, pas en vigueur fin 2026.** — [Fierce Healthcare](https://www.fiercehealthcare.com/health-tech/feds-push-back-hipaa-security-rule-overhaul-july-2027) ; [HHS NPRM](https://www.hhs.gov/hipaa/for-professionals/security/hipaa-security-rule-nprm/index.html)
- Sanctions HIPAA : amendes civiles par paliers de culpabilité (ajustées à l'inflation), jusqu'à un plafond annuel par catégorie de violation ; sanctions pénales possibles. — [HHS enforcement](https://www.hhs.gov/hipaa/for-professionals/compliance-enforcement/index.html)

### Cited Findings — GLBA (finance)
- **Gramm-Leach-Bliley Act** : la **FTC Safeguards Rule** (16 CFR Part 314, amendée 2021, pleinement applicable depuis le 9 juin 2023) impose aux institutions financières non bancaires un programme de sécurité écrit : responsable désigné, évaluation des risques, chiffrement, MFA, tests/pentests, journalisation, plan de réponse à incident, et (depuis mai 2024) notification à la FTC des incidents touchant ≥500 consommateurs. — [FTC Safeguards Rule](https://www.ftc.gov/business-guidance/resources/ftc-safeguards-rule-what-your-business-needs-know)
- Réf. auditeur : la Safeguards Rule exige explicitement des tests de systèmes incluant pentest et scans de vulnérabilités — levier direct pour cadrer une mission d'audit d'un établissement financier.

### Inferences
- Une même mission de pentest peut servir plusieurs cadres simultanément (SOC 2 CC, GLBA Safeguards, exigence de test de HIPAA/PCI) ; cadrer le rapport par mapping multi-référentiels est efficace.
- CMMC étant désormais contractuellement actif, c'est le driver de conformité le plus « dur » pour la chaîne d'approvisionnement de défense.

### Gaps
- Statut exact de la Phase 2 CMMC au 26 déc. 2026 (démarrage effectif, amendements) non confirmé par source 2026 fraîche.
- Je n'ai pas revérifié les montants exacts actualisés des plafonds d'amendes HIPAA pour 2026.

---

## Q3 — États-Unis : lois d'État sur la vie privée (CCPA/CPRA et le patchwork)

### Takeaway
Pas de loi fédérale générale « privacy » fin 2026 ; un patchwork d'États avec ~20–24 lois complètes « en vigueur ». La Californie (CCPA amendé par CPRA) reste la plus stricte, avec un régulateur dédié (CPPA). Trois nouvelles lois d'État sont entrées en vigueur le 1er janvier 2026 (Indiana, Kentucky, Rhode Island).

### Cited Findings
- **CCPA / CPRA (Californie)** : CCPA (2018, en vigueur 2020) amendé par le **CPRA** (pleinement opérationnel 2023) ; droits d'accès/suppression/correction/opt-out de la « sale »/« share » ; obligations de risk assessments et cybersecurity audits (en cours de rulemaking). Régulateur unique : **California Privacy Protection Agency (CPPA)** + Attorney General. — [CPPA](https://cppa.ca.gov/) ; [CA OAG CCPA](https://oag.ca.gov/privacy/ccpa)
- Sanctions CCPA/CPRA : pénalités civiles jusqu'à **2 500 $** par violation et **7 500 $** par violation intentionnelle ou impliquant des mineurs ; droit d'action privé limité en cas de fuite de données. — [CA OAG CCPA](https://oag.ca.gov/privacy/ccpa)
- **Entrées en vigueur 1er janvier 2026** : Indiana (Consumer Data Protection Act), Kentucky (CDPA) et Rhode Island (Data Transparency and Privacy Protection Act). — [Hunton](https://www.hunton.com/privacy-and-information-security-law/new-u-s-state-privacy-social-media-and-ai-laws-take-effect-in-january-2026)
- Nombre total d'États avec loi complète : estimations variables — « 20 États en vigueur » (août 2026) ; un suivi MultiState d'oct. 2026 titre « Twenty-Four States Now Have Comprehensive Consumer Privacy Laws ». À venir : Oklahoma et Alabama en 2027 (Alabama ~1er mai 2027). — [MultiState](https://www.multistate.us/insider/2026/10/28/twenty-four-states-now-have-comprehensive-consumer-privacy-laws) ; [IAPP](https://iapp.org/news/a/new-year-new-rules-us-state-privacy-requirements-coming-online-as-2026-begins)
- En 2026, selon FPF, plusieurs États ont amendé leurs lois existantes (dont l'Oregon, amendement effectif 1er janv. 2026). — [FPF](https://fpf.org/blog/fpf-releases-third-annual-report-on-the-state-comprehensive-privacy-law-landscape/)

### Inferences
- Pour un audit, la Californie sert de « plus haut dénominateur » : se conformer au CCPA/CPRA couvre largement les autres États.
- La plupart de ces lois sont de la protection des données/consommateur, pas des exigences de sécurité technique détaillées ; mais elles imposent des « reasonable security » invocables après fuite.

### Gaps
- Liste État-par-État définitive non figée : le compte exact (20 vs 24) dépend de la date de mesure et des critères (« en vigueur » vs « adoptée »). Vérifier le tracker IAPP/FPF pour la liste nominative à jour.

---

## Q4 — Norme transnationale : PCI DSS 4.0.1 (cartes bancaires)

### Takeaway
PCI DSS v4.0.1 (révision éditoriale de v4.0) est la version en vigueur fin 2026 ; toutes les exigences « future-dated » sont **devenues obligatoires le 31 mars 2025**. Norme contractuelle mondiale du PCI SSC (pas une loi), applicable à toute entité stockant/traitant/transmettant des données de cartes.

### Cited Findings
- Les exigences « future-dated » de v4.x sont passées de « best practice » à **obligatoires le 31 mars 2025** ; la révision 4.0.1 n'a **pas** modifié cette date. — [PCI SSC blog](https://blog.pcisecuritystandards.org/now-is-the-time-for-organizations-to-adopt-the-future-dated-requirements-of-pci-dss-v4-x)
- Sur les 64 nouvelles exigences de v4.0, **51 étaient future-dated** (chiffre du PCI SSC ; une source tierce cite 52). — [Cloud Security Alliance](https://cloudsecurityalliance.org/articles/pci-dss-future-dated-controls-7-critical-changes-that-will-shape-your-security-strategy)
- Exemples d'exigences future-dated clés : **6.4.3 et 11.6.1** (anti-skimming e-commerce / détection de modification des pages de paiement) ; **8.4.2** (MFA étendue pour tout accès au CDE). — [GuidePoint](https://www.guidepointsecurity.com/blog/pci-dss-4-0-major-future-dated-requirements/)
- Exigence de test d'intrusion : **Req. 11.4** impose des pentests externes et internes au moins annuels et après changement significatif, segmentation testée (6 mois pour commerçants, annuel sinon). — [PCI SSC](https://www.pcisecuritystandards.org/)
- Validation selon niveau de marchand (L1 = QSA/ROC annuel ; L2-L4 = SAQ) ; sanctions = pénalités contractuelles des réseaux de cartes via les acquéreurs (pas étatiques). — [PCI SSC](https://www.pcisecuritystandards.org/)

### Inferences
- PCI DSS est le cadre le plus directement « pentest-friendly » : la Req. 11.4 est une base d'autorisation et de cadrage explicite pour une mission.
- Réf. auditeur : mapper chaque constat à l'exigence numérotée (ex. « 8.3.6 longueur de mot de passe », « 11.4.3 pentest externe »).

### Gaps
- Aucune version v4.1/v5 n'a été identifiée comme publiée fin 2026 ; à confirmer sur pcisecuritystandards.org.

---

## Q5 — Canada : CCCS, PIPEDA, réforme fédérale (C-27 mort → C-36), Loi 25 (Québec)

### Takeaway
Le CCCS (Centre canadien pour la cybersécurité) est l'autorité technique fédérale. La loi fédérale privée reste **PIPEDA** : le projet C-27 (CPPA+AIDA) est mort ; un successeur, **Bill C-36 (PPCDA)**, a été déposé en juin 2026 (donc prévu, pas en vigueur). La **Loi 25** du Québec est, elle, pleinement en vigueur.

### Cited Findings
- **CCCS / Centre canadien pour la cybersécurité** (sous le CST) : autorité fédérale unifiée de cyberdéfense ; publie des conseils/orientations (ex. « Top 10 IT security actions »), la baseline **ITSG-33** (contrôles, équivalent canadien de 800-53) et des alertes. — [Cyber.gc.ca](https://www.cyber.gc.ca/)
- **PIPEDA** (Personal Information Protection and Electronic Documents Act) : loi fédérale sur le secteur privé, 10 principes (« fair information principles »), supervision par le **Commissariat à la protection de la vie privée du Canada (OPC)** ; notification obligatoire des atteintes « real risk of significant harm ». — [OPC PIPEDA](https://www.priv.gc.ca/en/privacy-topics/privacy-laws-in-canada/the-personal-information-protection-and-electronic-documents-act-pipeda/)
- **Bill C-27 est mort** (stagnation puis prorogation) ; il regroupait le CPPA et la loi IA (AIDA). Successeur **Bill C-36 / Protecting Privacy and Consumer Data Act (PPCDA)** déposé **juin 2026** : nouvelle loi autonome abrogeant la Partie 1 de PIPEDA, reprenant l'essentiel du CPPA. — [DLA Piper](https://www.dlapiper.com/en-us/insights/publications/2026/06/canada-tables-bill-c36-the-protecting-privacy-and-consumer-data-act) ; [Gowling](https://gowlingwlg.com/en/insights-resources/articles/2026/ottawa-tables-long-awaited-federal-privacy-reform-legislation)
- Sanctions prévues par C-36 : pénalités administratives jusqu'au plus élevé de **10 M$ ou 3 % du CA mondial brut** ; infractions les plus graves jusqu'au plus élevé de **25 M$ ou 5 %**. Transfert de la supervision de l'OPC vers une nouvelle **Digital Safety and Data Protection Commission** (si adopté). — [DLA Piper](https://www.dlapiper.com/en-us/insights/publications/2026/06/canada-tables-bill-c36-the-protecting-privacy-and-consumer-data-act)
- **Loi 25 (Québec)** (ex-PL 64) : en vigueur par paliers (sept. 2022, sept. 2023, sept. 2024) ; plafond de sanctions **jusqu'à 25 M$ CAD ou 4 % du CA mondial** ; droit privé d'action. Autorité : **Commission d'accès à l'information (CAI)**. — [DLA Piper](https://www.dlapiper.com/en-us/insights/publications/2026/06/canada-tables-bill-c36-the-protecting-privacy-and-consumer-data-act) ; [CAI Québec](https://www.cai.gouv.qc.ca/)

### Inferences
- Fin 2026, le cadre légal réellement opposable au privé est PIPEDA (fédéral) + lois provinciales « substantially similar » (Québec Loi 25, AB/BC PIPA) ; C-36 est à surveiller mais non contraignant.
- Pour un audit technique au Canada, les orientations du CCCS (ITSG-33, Top 10) sont le référentiel pratique le plus citable.

### Gaps
- Statut parlementaire exact de C-36 au 26 déc. 2026 (lecture/adoption) non confirmé : décrit seulement comme « déposé ».

---

## Q6 — Brésil : LGPD et ANPD

### Takeaway
La **LGPD** (Lei 13.709/2018) est le RGPD brésilien, pleinement en vigueur (sanctions depuis 2021). L'**ANPD** est devenue une **agence réglementaire autonome en février 2026** (Lei 15.352) et a nettement durci son action de contrôle (dashboard d'enforcement, grosses amendes en 2026).

### Cited Findings
- **LGPD** : bases légales (dont consentement et intérêt légitime), droits des titulaires, DPO (« encarregado »), notification d'incidents à l'ANPD. Plafond de sanction : **2 % du CA au Brésil (hors taxes) du dernier exercice, limité à 50 M R$ par infraction**. — [Securiti](https://securiti.ai/blog/brazil-anpd-regulation-on-administrative-sanctions/)
- **Resolution CD/ANPD nº 4 (2023)** : règlement sur les sanctions administratives (critères de dosimétrie, art. 52-53 LGPD) ; réductions jusqu'à 75 % si l'entité cesse la violation et adopte des mesures de gouvernance. — [Machado Meyer](https://www.machadomeyer.com.br/en/legal-intelligence/digital-law/the-brazilian-data-protection-authority-anpd-publishes-regulations-on-administrative-sanctions)
- **ANPD agence autonome** : conversion de la MP 1.317/2025 en **Lei 15.352 (février 2026)**, conférant autonomie fonctionnelle, technique, décisionnelle, administrative et financière ; fin de la phase surtout « éducative ». — [Compliance Week](https://complianceweek.com/best-practices/brazils-national-data-protection-authority-how-regulators-investigate-and-enforce-its-data-protection-law)
- Amende phare : **août 2026, ANPD sanctionne ByteDance Brasil de 153,7 M R$** (données d'enfants/adolescents, lié à l'« ECA Digital » applicable depuis mars 2026). — [IAPP](https://iapp.org/news/a/beyond-the-fine-what-the-tiktok-case-reveals-about-lgpd-enforcement)
- Dashboard d'enforcement lancé en **novembre 2025** ; procédure ouverte contre Claro (partage de données avec Serasa). Consultation publique ouverte le **15 oct. 2026** sur le calcul des sanctions (jusqu'au 30 nov. 2026). — [Compliance Week](https://complianceweek.com/best-practices/brazils-national-data-protection-authority-how-regulators-investigate-and-enforce-its-data-protection-law) ; [MLex](https://www.mlex.com/mlex/articles/2538309)

### Inferences
- L'ANPD passe fin 2026 d'un régulateur « pédagogique » à un régulateur qui impose de vraies amendes : la conformité LGPD devient un driver d'audit beaucoup plus fort au Brésil.
- Réf. auditeur : la LGPD exige des mesures de sécurité « techniques et administratives » (art. 46) + notification d'incident — base pour recommander scans/pentests, sans numérotation de contrôles aussi fine qu'en PCI.

### Gaps
- Issue de la consultation publique d'oct. 2026 sur les sanctions (règles finalisées ?) non confirmée.

---

## Q7 — Reste de l'Amérique latine : Mexique, Argentine, Chili, Colombie

### Takeaway
Zone en pleine mutation fin 2026 : le Mexique a refondu sa loi (2025) en **supprimant l'INAI** ; le Chili a une nouvelle loi type-RGPD (21.719) **dont l'entrée en vigueur est en train d'être repoussée à 2027** ; l'Argentine reste sous la Loi 25.326 (réformes au Congrès, non adoptées) ; la Colombie conserve la Loi 1581/2012 (SIC) avec réformes et nouvelle loi anti-usurpation (2573/2026).

### Cited Findings — Mexique
- Nouvelle **LFPDPPP publiée au DOF le 20 mars 2025, en vigueur le 21 mars 2025** ; abroge la loi de 2010. — [EY](https://www.ey.com/es_mx/technical/tax/boletines-fiscales/nueva-ley-federal-proteccion-datos-personal-posesion-particulares)
- **INAI dissous** (simplification organique décrétée déc. 2024) ; compétences transférées à la **Secretaría Anticorrupción y Buen Gobierno (SABG)** et à l'organe « Transparencia para el Pueblo ». — [Baker McKenzie](https://insightplus.bakermckenzie.com/bm/data-technology/mexico-from-2010-to-2025-evolution-of-the-new-federal-law-on-the-protection-of-personal-data-held-by-private-parties) ; [Hogan Lovells](https://www.hoganlovells.com/en/publications/mexicos-new-federal-data-protection-law-what-it-means-for-companies)
- Conserve les principes de 2010 (licéité, consentement, information, qualité) ; n'inclut toujours pas certains thèmes (données de mineurs, portabilité, privacy by design). — [IAPP](https://iapp.org/news/a/entendiendo-la-ley-federal-de-protecci-n-de-datos-personales-en-posesi-n-de-los-particulares-en-mexico)

### Cited Findings — Chili
- **Ley 21.719** publiée au Diario Oficial le **13 déc. 2024** ; modernise le régime (type RGPD : bases légales, droits ARCO+, DPO, sanctions) et **crée une Agencia de Protección de Datos Personales**. — [BCN](https://www.bcn.cl/balance-legislativo/detalle/ficha_LEY_21719_2024-12-13)
- Entrée en vigueur **initialement prévue le 1er décembre 2026**, mais **report en cours** : projet gouvernemental (sept. 2026) pour reporter au 1er déc. 2027 ; comité de la Chambre a approuvé en général (5 nov. 2026) un report au 15 oct. 2027. **Statut non finalisé.** — [Garrigues](https://www.garrigues.com/es_ES/noticia/chile-ejecutivo-presenta-proyecto-postergar-entrada-vigor-nueva-ley-proteccion-datos.md) ; [Cámara](https://www.camara.cl/cms/?p=100841)

### Cited Findings — Argentine
- Cadre en vigueur = **Ley 25.326 (2000)** + rôle de l'**AAIP** (Agencia de Acceso a la Información Pública). — [IAPP](https://iapp.org/news/a/las-novedades-en-materia-de-actividades-del-regulador-de-datos-de-argentina)
- Plusieurs **projets de réforme** au Congrès en 2026 (rapprochement du RGPD), incl. exp. 3397-D-2026 (16 juil. 2026) visant à remplacer les Lois 25.326 et 26.343, et un projet porté par l'AAIP. **Aucun adopté** selon les sources. — [LexLatin](https://lexlatin.com/entrevistas/ley-datos-personales-argentina-nuevo-proyecto-ley-estandar-rgpd) ; [IAPP](https://iapp.org/news/a/se-impulsa-un-nuevo-proyecto-de-reforma-del-r-gimen-de-protecci-n-de-datos-en-argentina)

### Cited Findings — Colombie
- Cadre en vigueur = **Ley 1581 de 2012** (+ décret 1377/2013) ; autorité = **SIC (Superintendencia de Industria y Comercio)**, Delegatura de Protección de Datos. Sanctions (art. 23) : amendes jusqu'à **2 000 SMMLV**. — [Función Pública](https://www.funcionpublica.gov.co/eva/gestornormativo/norma_pdf.php?i=49981) ; [impactotic](https://impactotic.co/ciberseguridad/proteccion-de-datos-en-colombia/)
- Projet de réforme de la Ley 1581 déposé en août 2025 (renforcer la supervision, augmenter les sanctions ; mentionne une « Autoridad de Protección de Datos ») — **non confirmé adopté**. — [MinCIT](https://www.mincit.gov.co/prensa/noticias/general/actualizar-normas-proteccion-datos-personales)
- **Ley Estatutaria 2573 de 2026** (sanctionnée 19 mai 2026, publiée 20 mai 2026, en vigueur **19 nov. 2026**) : lutte contre l'**usurpation d'identité** (suspension immédiate des recouvrements/reportes négatifs, marquage « Víctima de Falsedad Personal ») ; implique SIC, Superfinanciera, MinTIC — **ne crée pas** de nouvelle autorité de protection des données. — [Forbes Colombia](https://forbes.co/tecnologia/la-ley-2573-eleva-los-estandares-para-prevenir-la-suplantacion-de-identidad) ; [Baker McKenzie](https://www.bakermckenzie.com/en/insight/publications/2026/08/colombia-strengthens-controls-against-identity-theft)
- Cas d'enforcement 2026 : Davivienda (sanction >268 M COP confirmée, janv. 2026) ; fermeture immédiate de World Foundation / Tools for Humanity (collecte de l'iris, Résolution 45710 du 18 juin 2026). — [La República](https://www.larepublica.co/finanzas/davivienda-confirma-que-quedo-en-firme-la-sancion-de-la-sic-por-mas-de-268-millones-4310704) ; [Portafolio](https://www.portafolio.co/economia/gobierno/sic-confirmo-cierre-inmediato-de-operacion-de-world-foundation-y-tools-for-humanity-en-colombia-497708)

### Inferences
- Tendance régionale nette fin 2026 : convergence vers le modèle RGPD (bases légales, droits renforcés, autorités dédiées, sanctions % du CA), mais avec des calendriers glissants (Chili reporté) et de l'instabilité institutionnelle (Mexique : perte d'un régulateur indépendant).
- Pour un audit multi-pays LatAm, se caler sur un socle RGPD-like couvre la majorité des exigences ; signaler le risque « calendrier » (ex. Chili) et « autorité » (Mexique) dans le rapport.

### Gaps
- Chili : date d'entrée en vigueur définitive (2026 vs 2027) non tranchée par les sources — à vérifier au Diario Oficial/Congreso.
- Argentine : aucune réforme adoptée confirmée ; le texte en vigueur reste 25.326.
- Colombie : texte officiel complet de la Ley 2573/2026 et statut du projet de réforme de la Ley 1581 à vérifier au Diario Oficial / Secretaría del Senado.
- Autres pays (Pérou, Uruguay — seul pays LatAm avec adéquation UE, Costa Rica, Panamá, Équateur) non couverts par cette recherche faute de temps/scope.

---

## Note transversale pour l'outil d'audit (synthèse de référencement)
- **US technique** : CSF 2.0 (vue macro) → SP 800-53 Rev.5 (contrôles) → 800-61r3 (IR) ; méthode de test justifiée par **SP 800-115** ; priorisation via **CISA KEV**.
- **Drivers de pentest explicites** (exigent nommément des tests d'intrusion) : **PCI DSS 11.4**, **GLBA Safeguards Rule**, **SOC 2 (attente usuelle)**, futur **HIPAA Security Rule** (prévu 2027), **CMMC L2 (800-171)**.
- **Lois « privacy »** (CCPA/CPRA, LGPD, Loi 25, LFPDPPP, 1581, 25.326, 21.719) : imposent surtout « reasonable/appropriate security » + notification d'incident ; se citent comme justification d'exigence de sécurité et de gestion des vulnérabilités, non comme checklist technique.
