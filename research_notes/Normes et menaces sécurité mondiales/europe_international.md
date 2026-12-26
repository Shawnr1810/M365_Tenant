# Normes, cadres et réglementations de sécurité de l'information — Europe & International (état fin 2026)

> Notes de recherche destinées à alimenter une base de connaissances d'outil d'audit/pentest sous autorisation.
> **Angle strictement défensif / conformité — aucun mode opératoire d'attaque.**
> Date de collecte : 26 décembre 2026. Les faits évolutifs (transpositions, ratifications) sont à revérifier aux sources officielles avant usage opérationnel.

---

## Q1 — Normes internationales socles : famille ISO/IEC 27000, ISO 31000, IEC 62443

### Takeaway
Les normes ISO/IEC 27000 forment le socle mondial du management de la sécurité de l'information : **27001** (exigences certifiables du SMSI), **27002** (guide de 93 mesures), **27005** (risque), **27035** (incidents), **27017/27018** (cloud/vie privée). ISO 31000 est le cadre générique de management du risque (non certifiable) ; IEC 62443 est le standard de référence pour l'OT/industriel (IACS).

### Cited Findings

**ISO/IEC 27001 — Système de management de la sécurité de l'information (SMSI)**
- Norme **certifiable** : fixe les exigences du SMSI. Version en vigueur publiée le **25 octobre 2022** (ISO/IEC 27001:2022), remplaçant l'édition 2013 — [ANSI/ANAB](https://blog.ansi.org/anab/iso-iec-27001-2013-2022-comparison/).
- L'Annexe A de 27001 tire sa liste de mesures de 27002:2022 ; les deux sont alignées — [ANSI/ANAB](https://blog.ansi.org/anab/iso-iec-27001-2013-2022-comparison/).
- Période de transition 2013→2022 : **36 mois** à compter de la fin du mois de publication, soit échéance au **31 octobre 2025** (désormais passée) — [ANSI/ANAB](https://blog.ansi.org/anab/iso-iec-27001-2013-2022-comparison/).

**ISO/IEC 27002 — Guide des mesures de sécurité**
- Norme **de recommandations** (non certifiable), publiée en **février 2022** — [ANSI/ANAB](https://blog.ansi.org/anab/iso-iec-27001-2013-2022-comparison/).
- Nombre de mesures ramené de **114 à 93**, réorganisées en **4 thèmes** : Organisationnel, Personnes (People), Physique, Technologique — [ANSI/ANAB](https://blog.ansi.org/anab/changes-new-iso-iec-27001-iso-iec-27002/).
- **11 mesures nouvelles** en 2022 ; 56 anciennes mesures fusionnées en 24 (chiffres à vérifier sur l'annexe de la norme, les sources divergent légèrement) — [ANSI/ANAB](https://blog.ansi.org/anab/changes-new-iso-iec-27001-iso-iec-27002/).

**ISO/IEC 27005 — Management du risque de sécurité de l'information**
- Norme de **guidance** soutenant la mise en œuvre du SMSI ISO/IEC 27001 — [ISO](https://www.iso.org/standard/80585.html).
- **4ᵉ édition publiée en octobre 2022**, remplaçant l'édition 2018 ; alignée sur les clauses de risque d'ISO/IEC 27001:2022 et sur les principes d'ISO 31000:2018 — [ANSI/ANAB](https://blog.ansi.org/iso-iec-27005-2022-security-risk-management/).
- S'applique à toutes les organisations, quels que soient type, taille ou secteur — [SmartSuite](https://www.smartsuite.com/frameworks/iso-iec-27005-2022-information-security-risk-management).

**ISO/IEC 27035 — Gestion des incidents de sécurité de l'information**
- Série couvrant la gestion des incidents ; **2ᵉ édition 2023** (version courante). Part 1 = « Principes et processus » ; Part 2 = planification/préparation de la réponse ; Part 3 = lignes directrices pour les opérations de réponse aux incidents TIC — [ANSI preview 27035-1:2023](https://webstore.ansi.org/preview-pages/ISO/preview_ISO%2BIEC%2B27035-1-2023.pdf).
- Applicable à toute organisation (type/taille/nature) et aux prestataires externes de services de gestion d'incidents — [ANSI preview 27035-2:2023](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+IEC+27035-2-2023.pdf).

**ISO/IEC 27017 / 27018 — Cloud**
- 27017 et 27018 **étendent les mesures de 27002** pour, respectivement, les services cloud (27017) et la protection des données à caractère personnel (PII) dans le cloud public (27018) — [Cloud Security Alliance](https://cloudsecurityalliance.org/articles/iso-iec-27002-2022-understanding-the-update). *(Le texte de scope officiel des deux normes est payant — voir le catalogue ISO.)*

**ISO 31000 — Management du risque (générique)**
- Lignes directrices de bonnes pratiques, **non certifiable** : une organisation ne peut pas être formellement certifiée ni auditée « contre » ISO 31000 — [ISO](https://www.iso.org/iso-31000-risk-management.html) ; [TechTarget](https://www.techtarget.com/cybersecurity/definition/What-is-the-ISO-31000-Risk-Management-standard).
- Relève de l'ISO/TC 262 ; version **2018**, confirmée en **2023** (toujours courante) — [ISO](https://www.iso.org/iso-31000-risk-management.html).
- Utilisable pour les programmes d'audit internes/externes et comme socle du volet risque d'autres normes (ex. ISO 9001:2015, ISO/IEC 27001:2022) — [Splunk](https://www.splunk.com/en_us/blog/learn/iso-31000).

**IEC 62443 — Sécurité des systèmes d'automatisation et de contrôle industriels (IACS / OT)**
- Famille développée conjointement IEC / ISA99 ; couvre la sécurité des IACS sur tout leur cycle de vie — [IEC SyC-SE](https://syc-se.iec.ch/deliveries/cybersecurity-guidelines/security-standards-and-best-practices/iec-62443/).
- Parties regroupées en **4 clusters** : Général, Politiques & procédures, Système, Composant — [IEC SyC-SE](https://syc-se.iec.ch/deliveries/cybersecurity-guidelines/security-standards-and-best-practices/iec-62443/).
- Parties clés : **62443-2-1** (programme de sécurité de l'exploitant/asset owner) ; **62443-3-3** (exigences de sécurité système et niveaux d'assurance SL — l'une des plus utilisées) ; **62443-4-1** (développement sécurisé de produits) ; **62443-4-2** (exigences techniques des composants : équipements embarqués, composants réseau/hôte, applications) — [ISA](https://www.isa.org/web/acom/article/understanding-isa-iec-62443-series-standards) ; [Wikipedia](https://en.wikipedia.org/wiki/IEC_62443).
- Série évolutive : nouvelles éditions en préparation (ex. 62443-1-6, 62443-2-2, 62443-6-2) — [Wikipedia](https://en.wikipedia.org/wiki/IEC_62443).

### Inferences
- Pour un rapport d'audit, 27001 sert de **référentiel de conformité certifiable** et 27002 de **catalogue de mesures** pour formuler les recommandations ; 27005 structure l'analyse de risque sous-jacente, 27035 couvre la maturité de la réponse à incident, 62443 s'applique dès qu'un périmètre OT/industriel est en jeu.
- L'alignement 27005↔31000 permet à un auditeur de rattacher une analyse de risque EBIOS/27005 au cadre générique 31000 reconnu internationalement.

### Gaps
- Texte de scope officiel exact de 27017/27018/27035 non vérifié (normes payantes) — scopes rapportés via sources secondaires.
- Nombre exact de documents/éditions courantes d'IEC 62443 non confirmé document par document (série en mouvement ; vérifier le catalogue IEC/ISA).

---

## Q2 — Union européenne : RGPD, NIS2, CRA, DORA, eIDAS2, AI Act, ENISA

### Takeaway
Fin 2026, l'UE a un empilement de textes à des stades différents : **RGPD** (appliqué depuis 2018), **DORA** (appliqué depuis le 17/01/2025), **NIS2** (transposition toujours incomplète dans plusieurs États), **CRA** (obligations de reporting entrées en vigueur le 11/09/2026, application pleine au 11/12/2027), **eIDAS2** (échéance portefeuille d'identité fin décembre 2026, largement manquée), **AI Act** (déploiement progressif, modifié par l'« AI Omnibus » de 2026). Un **Cybersecurity Act 2** proposé en janvier 2026 vise à renforcer l'ENISA.

### Cited Findings

**RGPD (Règlement (UE) 2016/679)**
- Sanctions à deux niveaux : plafond haut **20 M€ ou 4 % du CA annuel mondial**, le plus élevé étant retenu ; niveau bas **10 M€ ou 2 %** — [DataGuard](https://www.dataguard.com/gdpr/fines/) ; [Baker McKenzie](https://resourcehub.bakermckenzie.com/en/resources/global-data-and-cyber-handbook/emea/eu/topics/regulators-enforcement-priorities-and-penalties).
- Amendes imposées par les **autorités nationales de protection des données** (pas par l'ENISA) ; cumul des amendes RGPD > 6 Md€ depuis l'entrée en application — [CMS](https://cms.law/en/deu/news-information/gdpr-fines-exceed-eur-6-billion-as-enforcement-gains-further-traction). *(Répartition précise des infractions par niveau : voir Art. 83 directement.)*

**NIS2 (Directive (UE) 2022/2555)**
- Échéance de transposition : **17 octobre 2024**, manquée par la majorité des États membres — [EUR-Lex/EC](https://digital-strategy.ec.europa.eu/en/news/commission-calls-19-member-states-fully-transpose-nis2-directive).
- **7 mai 2025** : la Commission a envoyé un **avis motivé à 19 États membres** (Bulgarie, Tchéquie, Danemark, Allemagne, Estonie, Irlande, Espagne, France, Chypre, Lettonie, Luxembourg, Hongrie, Pays-Bas, Autriche, Pologne, Portugal, Slovénie, Finlande, Suède) ; 2 mois pour se conformer, sinon renvoi devant la CJUE — [Commission européenne](https://digital-strategy.ec.europa.eu/en/news/commission-calls-19-member-states-fully-transpose-nis2-directive).
- Fin 2026 : un tracker (27/10/2026) compte **24/27** États avec une loi en vigueur, France, Irlande et Espagne restant sans — [Eversheds Sutherland](https://www.eversheds-sutherland.com/en/spain/insights/nis-2-implementation-tracker-eu-member-states-overview) ; Ireland, Spain, France (et Pays-Bas) auraient été renvoyés devant la CJUE — [The Record](https://therecord.media/eu-cyber-filing-ireland-spain-france-netherlands-nis2). *(Comptes divergents selon sources — vérifier journaux officiels nationaux.)*
- Deux catégories d'entités : **essentielles** (supervision proactive) et **importantes** (supervision réactive) ; **mêmes obligations** de gestion des risques et de notification, différence surtout en supervision/sanctions — [DLA Piper](https://www.dlapiper.com/insights/blogs/cortex-life-sciences-insights/2024/nis2-series-part-3).
- Sanctions : entités **essentielles** jusqu'à **10 M€ ou 2 %** du CA mondial ; **importantes** jusqu'à **7 M€ ou 1,4 %** — [ESET](https://www.eset.com/blog/en/business-topics/compliance-and-regulations/nis2-penalties-enforcement/).
- Responsabilité des dirigeants : **Art. 20(1)** — les organes de direction doivent approuver et superviser les mesures de gestion des risques et peuvent être tenus responsables ; pour les entités essentielles, possibilité de **suspension temporaire de dirigeants** ; formation cyber obligatoire des dirigeants — [DLA Piper](https://www.dlapiper.com/en/insights/publications/2025/11/nis2-directive-explained-part-2-management-bodies-rules).
- Obligation de **sécurité de la chaîne d'approvisionnement** (relations avec fournisseurs/prestataires directs) — [EC NIS2 FAQ](https://digital-strategy.ec.europa.eu/en/faqs/directive-measures-high-common-level-cybersecurity-across-union-nis2-directive-faqs).

**Cyber Resilience Act — CRA (Règlement (UE) 2024/2847)**
- Produits comportant des éléments numériques. Deux jalons majeurs : **obligations de reporting (Art. 14) applicables depuis le 11 septembre 2026** (signalement des vulnérabilités activement exploitées et incidents graves, horloge **24 h**), **application pleine au 11 décembre 2027** (évaluation de conformité, marquage CE, gestion des vulnérabilités via mises à jour sur la période de support) — [Skadden](https://www.skadden.com/insights/publications/2026/09/get-ready-reporting-faqs-and-checklist) ; [EC — CRA implementation](https://digital-strategy.ec.europa.eu/en/factpages/cyber-resilience-act-implementation).
- Règles de notification des organismes d'évaluation de la conformité applicables depuis le **11 juin 2026** — [Hogan Lovells](https://publicationportalpreview.hoganlovells.com/en/publications/eu-cyber-resilience-act-getting-ready-for-cra-compliance-in-2026).
- Guide d'application publié par la Commission le **27 juillet 2026** — [Jones Day](https://www.jonesday.com/de/insights/2026/07/eu-cyber-resilience-act-24hour-reporting-duties-start-september-11-2026).

**DORA (Règlement (UE) 2022/2554)**
- **Appliqué depuis le 17 janvier 2025**, **sans période transitoire** pour ses obligations cœur — [EIOPA](https://www.eiopa.europa.eu/digital-operational-resilience-act-dora_fi) ; [FIN-FSA Finlande](https://www.finanssivalvonta.fi/en/publications-and-press-releases/Press-release/2025/application-of-dora-has-started--fin-fsa-to-focus-on-the-management-of-ict-risks-and-cyber-threats-in-its-supervision/).
- Couvre ~**20–21 types d'entités financières** — [ESMA](https://www.esma.europa.eu/digital-operational-resilience-act-dora).
- Obligations clés : gestion du risque TIC, **registre** des accords avec prestataires TIC, évaluation préalable du risque de concentration TIC, due diligence des tiers TIC, notification des incidents aux autorités, tests de résilience — [Norton Rose Fulbright](https://nortonrosefulbright.com/de-de/wissen/publications/251c1837/digital-operational-resilience-for-the-financial-sector-dora-10-things-to-know).
- Accompagné de la **Directive (UE) 2022/2556** (« DORA Directive »), à transposer en droit national — [DLA Piper](https://www.dlapiper.com/en/insights/publications/2025/02/application-of-the-digital-operational-resilience-act---dora).

**eIDAS2 (Règlement (UE) 2024/1183)**
- Remplace l'eIDAS d'origine (Règlement 910/2014). Échéance : chaque État membre doit proposer au moins **un portefeuille d'identité numérique européen (EUDI Wallet) certifié ~fin décembre 2026** (la Commission cite le **24 décembre 2026**), acceptation obligatoire par les entités régulées ~un an plus tard — [fintech.global](https://fintech.global/2026/07/13/eidas-2-0-deadlines-loom-two-tracks-one-trust-chain/).
- Échéance **largement manquée** : en septembre 2026, seulement **3 pays** avaient livré un wallet ; la majorité des 27 serait en retard — [Euronews](https://www.euronews.com/2026/09/16/eu-digital-wallet-24-of-27-members-will-miss-the-deadline). *(Date exacte à confirmer sur EUR-Lex.)*

**AI Act (Règlement (UE) 2024/1689) — volet sécurité**
- Déploiement progressif, pleine application visée **2 août 2027** — [AI Act Service Desk / Commission](https://ai-act-service-desk.ec.europa.eu/en/ai-act/eu-ai-act-implementation-timeline).
- Obligations sur les modèles d'IA à usage général (**GPAI**), gouvernance et pénalités **applicables depuis le 2 août 2025** ; Code de bonnes pratiques GPAI publié le **10 juillet 2025** — [FPF](https://fpf.org/blog/the-ai-act-implementation-timeline-what-changes-under-the-ai-omnibus).
- **Pouvoirs d'exécution** de la Commission/Bureau IA pleinement opérationnels depuis le **2 août 2026** (l'application du Chapitre V relève de la Commission, pas des autorités nationales) — [Cloud Security Alliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-eu-ai-act-gpai-enforcement-20260803-csa-st/).
- Sanctions : infractions aux obligations de transparence (Art. 50) ou GPAI jusqu'à **15 M€ ou 3 % du CA mondial** — [CSA](https://labs.cloudsecurityalliance.org/research/csa-research-note-eu-ai-act-gpai-enforcement-20260803-csa-st/).
- **« AI Omnibus » (Règlement 2026/1744, 8 juillet 2026)** modifie l'AI Act pour en simplifier la mise en œuvre : reporte l'Art. 50(2) (transparence des contenus synthétiques GPAI) au **2 décembre 2026**, repousse les obligations haut risque à **décembre 2027** (Annexe III) et **août 2028** (Annexe I) ; n'a pas modifié le calendrier d'exécution GPAI — [FPF](https://fpf.org/blog/the-ai-act-implementation-timeline-what-changes-under-the-ai-omnibus). *(À confirmer au JO.)*

**ENISA & Cybersecurity Act**
- ENISA = agence de l'UE pour la cybersécurité : appui à la politique cyber, **schémas de certification**, soutien aux États membres (base : Cybersecurity Act, Règlement (UE) 2019/881). Pas de rôle d'exécution du RGPD — [EDPB/EDPS](https://www.edpb.europa.eu/system/files/2026-09/edpb_edps_jointopinion_202604_on_the_cybersecurity_act_2_proposals_cs.pdf).
- **Janvier 2026** : la Commission propose un **« Cybersecurity Act 2 » (CSA2)** qui remplacerait/abrogerait le Règlement 2019/881 pour **renforcer le rôle de l'ENISA** et faciliter l'adoption de la certification ; soutenu dans son principe par l'EDPB/EDPS (avec réserves sur l'articulation avec la certification RGPD) — [EDPB/EDPS avis conjoint](https://www.edpb.europa.eu/system/files/2026-09/edpb_edps_jointopinion_202604_on_the_cybersecurity_act_2_proposals_cs.pdf).

### Inferences
- Pour un auditeur, DORA et le RGPD sont **pleinement opposables** fin 2026 ; le CRA n'impose à cette date que le reporting (la conformité produit complète ne sera exigible qu'au 11/12/2027) ; NIS2 doit être référencé **via la loi de transposition nationale applicable**, pas directement par la directive.
- Le retard généralisé de transposition NIS2 et de déploiement eIDAS2 crée une incertitude juridique : signaler dans un rapport l'état national précis plutôt que le texte UE.

### Gaps
- Statut final (adoption / entrée en vigueur) du CSA2 non déterminé fin 2026.
- Répartition exacte des infractions RGPD entre les deux niveaux de sanction non vérifiée sur l'Art. 83.
- Date eIDAS2 exacte (24 vs 31 décembre 2026) à confirmer sur EUR-Lex.

---

## Q3 — France : cadre ANSSI (PSSI, EBIOS Risk Manager, PASSI, SecNumCloud)

### Takeaway
L'ANSSI structure le cadre français : **EBIOS Risk Manager** comme méthode d'analyse de risque, **qualification PASSI** pour les prestataires d'audit/pentest, **SecNumCloud** pour le cloud de confiance. La PSSI (politique de sécurité des SI) reste le document de politique de référence de chaque entité.

### Cited Findings
- **PASSI (Prestataires d'Audit de la Sécurité des SI)** : référentiel d'exigences publié par l'ANSSI, version **PASSI V2.0 du 14 février 2013**, adossé au RGS ; les décisions de qualification déclarent un prestataire conforme à ce référentiel — [ANSSI décision de qualification](https://cyber.gouv.fr/sites/default/files/decisions-qualifications/2024_20095v2_np.pdf). PASSI couvre notamment les activités de **test d'intrusion** parmi ses portées d'audit.
- Des organismes (ex. LSTI) sont accrédités par l'ANSSI comme **organismes de qualification PASSI 2.0** — [LSTI](https://www.lsti-certification.fr/en/About-us/Our-accreditations).
- **EBIOS Risk Manager** : méthode ANSSI d'appréciation et de traitement du risque numérique ; un **label** encadre les outils logiciels l'implémentant — cahier des charges **v3.1 du 01/10/2024** — [ANSSI](https://cyber.gouv.fr/sites/default/files/document/Cahier-des-Charges-Label-EBIOS-RM-v3.1.pdf).
- **SecNumCloud** : qualification ANSSI des prestataires de services cloud ; référentiel **v3.2** incluant des obligations d'appréciation du risque (méthode documentée et reproductible, revue annuelle) — [ANSSI/ITIF v3.2.a EN](https://www2.itif.org/2021-secnumcloud-3.2.a-english-version.pdf).
- Le « Cloud Security Pass » du LNE est un outil d'auto-évaluation **ne remplaçant pas** la qualification SecNumCloud de l'ANSSI — [LNE](https://www.lne.fr/sites/default/files/bloc-telecharger/FTC-cloud-de-confiance-LNE.pdf).
- Le catalogue des produits/services qualifiés, agréés et certifiés est publié par l'ANSSI sur cyber.gouv.fr — [ANSSI catalogue](https://cyber.gouv.fr/sites/default/files/document/catalogue-produits-services-qualifies-agrees-certifies-anssi.pdf).

### Inferences
- Pour un pentest « sous autorisation » en France, l'exigence structurante côté prestataire est la **qualification PASSI** (gage de conformité ANSSI du prestataire d'audit) ; EBIOS RM fournit le langage de risque attendu côté client ; SecNumCloud s'invoque dès qu'un hébergement cloud « de confiance » est dans le périmètre.
- Un rapport d'audit français cite typiquement la PSSI du client comme référentiel interne et EBIOS RM pour cadrer les scénarios de risque.

### Gaps
- Non confirmé : si PASSI V2.0 (2013) reste la version courante fin 2026, ou si une révision est intervenue — vérifier cyber.gouv.fr.
- Non confirmé : si l'usage d'EBIOS RM est une exigence formelle pour un audit PASSI ou SecNumCloud.
- Pas de source primaire récupérée sur la définition/obligation de la PSSI elle-même (connue mais non sourcée ici).

---

## Q4 — Royaume-Uni : NCSC, Cyber Essentials, UK GDPR, Cyber Security and Resilience Bill

### Takeaway
Le Royaume-Uni s'appuie sur le **NCSC** (autorité technique), le schéma **Cyber Essentials** (certification de base) et le **UK GDPR**. Le **Cyber Security and Resilience Bill** (déposé fin 2025) vise à renforcer la régulation des secteurs critiques, avec un régime de notification d'incidents à 24 h / 72 h ; son statut final fin 2026 n'est pas confirmé.

### Cited Findings
- **Cyber Security and Resilience Bill** : introduit au Parlement le **12 novembre 2025** ; en mars 2026 il achève l'étape Public Bill Committee ; version Lords (HL Bill 32, 2026–27) datée du 23 juin 2026 → en cours à la Chambre des Lords (Royal Assent non confirmé) — [GOV.UK — collection](https://www.gov.uk/government/collections/cyber-security-and-resilience-bill) ; [bills.parliament.uk](https://bills.parliament.uk/bills/4035/publications).
- Régime de notification prévu : signaler les incidents les plus dommageables au régulateur et au NCSC sous **24 h**, rapport complet sous **72 h** — [GOV.UK — résumé du Bill](https://www.gov.uk/government/publications/cyber-security-and-resilience-network-and-information-systems-bill-factsheets/summary-of-the-bill).
- **Cyber Essentials** : schéma soutenu par NCSC/DSIT, avec un **Cyber Essentials Readiness Tool** (auto-évaluation des écarts) ; le NCSC encourage l'exigence de certification Cyber Essentials **dans la chaîne d'approvisionnement** — [Osborne Clarke](https://www.osborneclarke.com/insights/regulatory-outlook-january-2026-cyber-security).
- Le NCSC a publié un **CAF Core Profile** : référentiel minimum recommandé de cyber-résilience pour les services essentiels et organisations critiques — [NCSC](https://www.ncsc.gov.uk/blog-post/cyber-security-resilience-bill-policy-statement).

### Inferences
- Fin 2026, pour un rapport d'audit visant une entité UK, les référentiels opposables stables sont **Cyber Essentials / Cyber Essentials Plus**, le **CAF** (NCSC) et le **UK GDPR** ; le Bill est à mentionner comme obligation à venir plutôt qu'en vigueur.

### Gaps
- Royal Assent du Bill non confirmé fin 2026 (vérifier bills.parliament.uk).
- Pas de source primaire récupérée spécifiquement sur le UK GDPR (plafonds de sanctions : connus comme alignés ~£17,5 M / 4 %, mais non sourcés dans cette recherche).

---

## Q5 — Convention de Budapest (cybercriminalité) et influence mondiale

### Takeaway
La Convention de Budapest (Convention sur la cybercriminalité, STE 185, Conseil de l'Europe) est le principal traité international de lutte contre la cybercriminalité ; son **Deuxième Protocole additionnel (STCE 224)** sur la coopération renforcée et la preuve électronique monte en puissance mais compte peu de ratifications fin 2026.

### Cited Findings
- **Convention de Budapest** : ~**82 États parties** en juillet 2026 — [Conseil de l'Europe](https://www.coe.int/en/web/cybercrime/second-additional-protocol).
- **Deuxième Protocole additionnel (STCE 224)** : **52 États signataires** en juillet 2026 — [Conseil de l'Europe](https://rm.coe.int/cyber-buda-benefits-1-july-2026-en/48802c5c24).
- Ratifications du 2ᵉ Protocole : Serbie (1ʳᵉ, 2023), Japon (2023), **Hongrie 3ᵉ le 5 février 2026**, **Costa Rica 4ᵉ le 15 avril 2026** — [Conseil de l'Europe](https://www.coe.int/en/web/cybercrime/-/cyberspex-hungary-became-the-third-state-to-ratify-the-second-additional-protocol-to-the-convention-on-cybercrime-1).
- Programmes de renforcement de capacités (CyberSPEX, GLACY-e, Octopus Conference) diffusent la mise en œuvre dans l'UE et au-delà — [Conseil de l'Europe](https://www.coe.int/en/web/cybercrime/second-additional-protocol).

### Inferences
- Influence mondiale réelle (82 parties, bien au-delà de l'Europe) : la Convention sert de modèle législatif de référence pour l'incrimination des infractions cyber et la coopération transfrontalière ; mais le 2ᵉ Protocole, central pour l'accès à la preuve électronique, reste peu ratifié (effet opérationnel encore limité fin 2026).
- À noter pour contexte (non sourcé ici) : une Convention des Nations Unies concurrente sur la cybercriminalité existe en parallèle — à vérifier séparément si pertinent pour le rapport.

### Gaps
- Liste complète et à jour des parties/ratifications non récupérée — vérifier le Bureau des Traités du CdE (STCE 224).

---

## Q6 — Transversal : comment un auditeur référence ces cadres dans un rapport (pentest sous autorisation)

### Takeaway
*Section à faible densité de sources primaires (pratique métier plus que texte normatif).* Les findings ci-dessus permettent de rattacher chaque constat à un référentiel ; voici l'usage typique inféré, à valider par le rédacteur.

### Inferences (usage de référencement — à confirmer)
- **ISO/IEC 27001/27002** : mapper chaque vulnérabilité/recommandation à la mesure d'Annexe A / 27002:2022 correspondante (ex. « A.8.x contrôle technologique ») — appuyé par l'alignement 27001↔27002 confirmé plus haut.
- **ISO/IEC 27005 / ISO 31000 / EBIOS RM** : coter le risque (vraisemblance × impact) dans le langage de l'analyse de risque du client.
- **NIS2 / DORA / CRA** : qualifier un écart au regard de l'obligation réglementaire applicable (via la transposition nationale pour NIS2), et signaler les obligations de **notification d'incident** (délais : CRA 24 h ; UK 24 h/72 h ; NIS2 selon transposition).
- **PASSI (France)** : le rapport lui-même suit la structure/exigences PASSI si le prestataire est qualifié.
- **IEC 62443** : pour un périmètre OT, référencer les niveaux de sécurité (SL) de 62443-3-3 et les exigences composant 62443-4-2.

### Gaps
- Aucune source primaire récupérée décrivant un format normalisé de « référencement dans un rapport » ; cette section repose sur la pratique métier et sur le mapping des référentiels ci-dessus. Le rédacteur devrait soit la présenter comme guidance pratique, soit compléter par une source méthodologique dédiée (ex. guides PASSI, PTES, OWASP — non recherchés ici).

---

## Synthèse « en vigueur vs à venir » (état 26 décembre 2026)

| Cadre | Statut fin 2026 |
|---|---|
| RGPD | **En vigueur** (depuis 2018) |
| DORA | **En vigueur** (depuis 17/01/2025, sans transition) |
| AI Act — GPAI & gouvernance | **Applicable** (depuis 02/08/2025) ; exécution opérationnelle depuis 02/08/2026 |
| AI Act — transparence Art. 50(2) | Reportée au **02/12/2026** (AI Omnibus) |
| AI Act — haut risque | **À venir** : Annexe III déc. 2027 / Annexe I août 2028 |
| CRA — reporting (Art. 14) | **Applicable** (depuis 11/09/2026, horloge 24 h) |
| CRA — conformité produit complète | **À venir** (11/12/2027) |
| NIS2 | **Transposition incomplète** ; FR/IE/ES notamment encore sans loi en vigueur (renvois CJUE) |
| eIDAS2 — EUDI Wallet | Échéance ~fin déc. 2026 **largement manquée** (3 pays livrés en sept. 2026) |
| Cybersecurity Act 2 (ENISA) | **Proposition** (janv. 2026) — pas encore adoptée |
| UK Cyber Security and Resilience Bill | **En cours** au Parlement (Lords) — Royal Assent non confirmé |
| ISO/IEC 27001:2022 | **En vigueur** ; transition depuis 2013 close (31/10/2025) |
| 2ᵉ Protocole Budapest (STCE 224) | **En vigueur** mais peu ratifié (4 ratifications : SRB, JPN, HUN, CRI) |

Sources clés : [EC NIS2](https://digital-strategy.ec.europa.eu/en/news/commission-calls-19-member-states-fully-transpose-nis2-directive) · [EC CRA](https://digital-strategy.ec.europa.eu/en/factpages/cyber-resilience-act-implementation) · [AI Act timeline](https://ai-act-service-desk.ec.europa.eu/en/ai-act/eu-ai-act-implementation-timeline) · [EIOPA DORA](https://www.eiopa.europa.eu/digital-operational-resilience-act-dora_fi) · [CoE Budapest](https://www.coe.int/en/web/cybercrime/second-additional-protocol).
