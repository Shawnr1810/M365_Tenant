# Vulnérabilités, incidents mondiaux et remédiations (état fin 2026)

> **Cadre et avertissement.** Notes à usage DÉFENSIF uniquement, destinées à la base de connaissances d'un outil d'audit de sécurité sous autorisation. Elles décrivent des *classes* de vulnérabilités, des *faits publics* sur des incidents et des *remédiations* — aucun mode opératoire d'exploitation, aucun code d'exploit, aucune instruction d'attaque pas-à-pas.
> **Sur les coûts.** Les ordres de grandeur de coût/effort (faible / moyen / élevé) sont des **estimations indicatives** destinées à aider un client à prioriser ; ils varient fortement selon la taille de l'organisation, le périmètre, le niveau de maturité et le pays. À valider au cas par cas.
> **Fraîcheur.** Rédigé fin 2026. Plusieurs référentiels ont connu une édition 2025 (OWASP Top 10:2025 publié fin 2025, CWE Top 25 2025 publié déc. 2025). Des éditions 2026 (DBIR 2026, ENISA Threat Landscape 2026) existent et sont signalées comme à vérifier quand elles n'ont pas été consultées directement.

---

## Q1 — Référentiels de catégories de vulnérabilités (OWASP, CWE) et remédiations

### Takeaway
Les grands référentiels (OWASP Web, API, Mobile, LLM ; CWE Top 25) couvrent des surfaces d'attaque distinctes mais convergent sur quelques fondamentaux : contrôle d'accès, mauvaises configurations, chaîne d'approvisionnement logicielle et injection. Les éditions les plus récentes (2023–2025) intègrent explicitement la supply chain et l'IA/LLM.

### Cited Findings — OWASP Top 10:2025 (applications web)
Liste officielle 2025 (publiée fin 2025) — [OWASP Top 10:2025 Introduction](https://top10.owasp.org/2025/0x00_2025-Introduction) :
- **A01:2025 – Broken Access Control** : un utilisateur peut agir hors de ses permissions (lecture/écriture/suppression de données ou de fonctions non autorisées). Reste n°1 ; le SSRF y a été rattaché en 2025.
- **A02:2025 – Security Misconfiguration** : paramétrages non durcis, services/comptes par défaut, surfaces exposées. Monte de #5 (2021) à #2.
- **A03:2025 – Software Supply Chain Failures** : nouvelle catégorie élargissant l'ancien « Vulnerable and Outdated Components » à tout l'écosystème logiciel (dépendances, build, distribution). Mise en avant par le sondage communautaire.
- **A04:2025 – Cryptographic Failures** : protection insuffisante des données sensibles (chiffrement absent/faible, secrets exposés). Recule de #2 à #4.
- **A05:2025 – Injection** : données non fiables interprétées comme commande/requête (SQL, NoSQL, commandes OS, XSS inclus). Recule de #3 à #5.
- **A06:2025 – Insecure Design** : défauts de conception / absence de contrôles pensés en amont (threat modeling manquant).
- **A07:2025 – Authentication Failures** (ex-« Identification and Authentication Failures ») : gestion défaillante de l'identité, des sessions, des mots de passe.
- **A08:2025 – Software or Data Integrity Failures** : code/données/mises à jour non vérifiés (désérialisation non sûre, pipelines CI/CD non protégés).
- **A09:2025 – Security Logging & Alerting Failures** (ex-« Logging and Monitoring ») : journalisation/alerting insuffisants retardant la détection. Mis en avant par le sondage.
- **A10:2025 – Mishandling of Exceptional Conditions** : nouvelle catégorie — mauvaise gestion des erreurs, erreurs de logique, « failing open » (échec en mode ouvert).
- Méthodologie 2025 : données sur >2,8 M d'applications ; ~175 000 enregistrements CVE→CWE (NVD) ; 248 CWE mappés sur 10 catégories (dataset de 589 CWE) ; 8 catégories issues des données, 2 du sondage de praticiens — [OWASP Top 10:2025](https://top10.owasp.org/2025/0x00_2025-Introduction).
- Confirmations presse : ajout de deux catégories (Supply Chain Failures et Mishandling of Exceptional Conditions), Broken Access Control toujours n°1 — [The Register, 11/11/2025](https://www.theregister.com/2025/11/11/new_owasp_top_ten_broken/) ; [eSecurityPlanet](https://www.esecurityplanet.com/threats/news-owasp-top-10-2025/).

### Cited Findings — OWASP API Security Top 10 2023
Liste officielle — [OWASP API Security Top 10 2023](https://api-security.owasp.org/editions/2023/en/0x11-t10) :
- **API1 – Broken Object Level Authorization (BOLA)** : absence de vérification que l'appelant a droit à l'objet précis demandé (IDOR).
- **API2 – Broken Authentication** : authentification défaillante permettant usurpation (vol de tokens, bugs d'implémentation).
- **API3 – Broken Object Property Level Authorization** : contrôles manquants au niveau des propriétés d'un objet (exposition/modification de champs).
- **API4 – Unrestricted Resource Consumption** : absence de limites (bande passante, CPU, mémoire, services payants tiers) → DoS / surcoûts.
- **API5 – Broken Function Level Authorization** : frontières admin/utilisateur floues → accès à des fonctions non autorisées.
- **API6 – Unrestricted Access to Sensitive Business Flows** : flux métier automatisables et abusables à grande échelle (achats massifs, spam).
- **API7 – Server Side Request Forgery (SSRF)** : récupération de ressources depuis des URI non validées.
- **API8 – Security Misconfiguration** : configurations complexes non durcies.
- **API9 – Improper Inventory Management** : hôtes/endpoints/versions mal documentés (versions obsolètes, endpoints de debug exposés).
- **API10 – Unsafe Consumption of APIs** : confiance excessive envers les données d'API tierces.

### Cited Findings — OWASP Mobile Top 10 2024
Projet officiel — [OWASP Mobile Top 10](https://owasp.org/www-project-mobile-top-10/). Liste 2024 (noms à recouper sur la page officielle, extraits de recherche partiellement incohérents) : M1 Improper Credential Usage ; M2 Inadequate Supply Chain Security ; M3 Insecure Authentication/Authorization ; M4 Insufficient Input/Output Validation ; M5 Insecure Communication ; M6 Inadequate Privacy Controls ; M7 Insufficient Binary Protections ; M8 Security Misconfiguration ; M9 Insecure Data Storage ; M10 Insufficient Cryptography — [SecurityBoulevard](https://securityboulevard.com/2024/12/owasp-mobile-top-10-vulnerabilities-2024-updated/) ; [Cobalt](https://www.cobalt.io/blog/owasp-mobile-top-10-2024-update).

### Cited Findings — OWASP Top 10 for LLM Applications 2025
Liste officielle (publiée nov. 2024, dite « 2025 ») — [OWASP GenAI LLM Top 10](https://genai.owasp.org/llm-top-10/) :
- **LLM01 – Prompt Injection** : entrées manipulant le comportement du modèle (détournement d'instructions). N°1.
- **LLM02 – Sensitive Information Disclosure** : fuite de données sensibles via les sorties du modèle. Monte de #6 à #2 — [HackerOne](https://www.hackerone.com/blog/owasp-top-10-llms-2025-how-genai-risks-are-evolving).
- **LLM03 – Supply Chain** : risques des composants/modèles/datasets tiers.
- **LLM04 – Data and Model Poisoning** : empoisonnement des données d'entraînement/fine-tuning.
- **LLM05 – Improper Output Handling** : validation/assainissement insuffisants des sorties du modèle (traiter la sortie comme entrée non fiable) — [OWASP LLM05](https://owasp.org/www-project-top-10-for-large-language-model-applications/2_0_vulns/LLM06_ExcessiveAgency).
- **LLM06 – Excessive Agency** : actions dommageables déclenchées par des sorties inattendues/manipulées ; causes racines = fonctionnalité/permissions/autonomie excessives — [OWASP LLM06](https://genai.owasp.org/llm-risk/llm062025-excessive-agency).
- **LLM07 – System Prompt Leakage** : fuite du prompt système (nouveau en 2025).
- **LLM08 – Vector and Embedding Weaknesses** : faiblesses RAG/vecteurs/embeddings (nouveau en 2025).
- **LLM09 – Misinformation** : désinformation/hallucinations présentées comme fiables.
- **LLM10 – Unbounded Consumption** : consommation non bornée (coût/DoS, ex-« Model Denial of Service »).
- Il existe par ailleurs un **OWASP Top 10 for Agentic Applications** (déc. 2025), liste distincte — [SecurityBoulevard](https://securityboulevard.com/2026/03/the-owasp-top-10-for-llm-applications-2025-explained-simply/).

### Cited Findings — CWE Top 25 (2025)
Publié déc. 2025 par MITRE avec CISA — [CWE Top 25](https://cwe.mitre.org/top25/) ; [SecurityWeek](https://www.securityweek.com/mitre-releases-2025-list-of-top-25-most-dangerous-software-vulnerabilities/) ; [BleepingComputer](https://www.bleepingcomputer.com/news/security/mitre-shares-2025s-top-25-most-dangerous-software-weaknesses/).
- Dataset : 39 080 CVE (publiées 1er juin 2024 → 1er juin 2025).
- Têtes de liste : **CWE-79 Cross-site Scripting (n°1)**, **CWE-89 SQL Injection (n°2)**, **CWE-352 CSRF (n°3)**, **CWE-862 Missing Authorization (n°4, +5 places)**, **CWE-787 Out-of-bounds Write (n°5, −2)**.
- Nouveaux entrants : buffer overflows classiques (CWE-120/121/122), CWE-284 Improper Access Control, contournement d'autorisation.
- Changement de méthodologie 2025 : usage des mappings CWE réels (sans normalisation vers View-1003) → moins de CWE abstraits.
- Édition 2024 (pour comparaison) : 31 770+ CVE, XSS déjà n°1, nouveaux entrants « exposure of sensitive information » et « uncontrolled resource consumption » — [CISA 2024 CWE Top 25](https://www.cisa.gov/news-events/alerts/2024/11/20/2024-cwe-top-25-most-dangerous-software-weaknesses).

### Inferences
- La convergence Web/API/CWE sur le **contrôle d'accès** (A01 OWASP, API1/API5, CWE-862/CWE-284) et sur la **supply chain** (A03 OWASP, LLM03, M2 Mobile) en fait les deux priorités transverses d'un audit fin 2026.
- L'apparition de catégories « IA/LLM » et « supply chain » dans *tous* les référentiels récents confirme que la base de connaissances doit couvrir ces deux axes au même titre que les classiques (injection, authz).

### Gaps
- Les noms exacts/numérotation de l'OWASP Mobile Top 10 2024 n'ont pas pu être confirmés sur la page officielle (extrait brouillé) ; à recouper sur owasp.org.
- Date de publication finale exacte de l'OWASP Top 10:2025 non confirmée (candidate release fin 2025 ; édition finale citée début 2026 par Semgrep). À vérifier sur owasp.org.

---

## Q2 — MITRE ATT&CK : tactiques (niveau conceptuel)

### Takeaway
La matrice ATT&CK Enterprise décrit **14 tactiques** (le « pourquoi » de chaque étape adverse), de la reconnaissance à l'impact. C'est un langage commun pour cartographier détections et couverture défensive — à utiliser dans l'outil pour relier constats et étapes d'une intrusion, sans détailler les techniques offensives.

### Cited Findings
- 14 tactiques Enterprise, dans l'ordre : **Reconnaissance, Resource Development, Initial Access, Execution, Persistence, Privilege Escalation, Defense Evasion, Credential Access, Discovery, Lateral Movement, Collection, Command and Control, Exfiltration, Impact** — [MITRE ATT&CK Enterprise Tactics](https://attack.mitre.org/tactics/enterprise/).
- Chaque tactique = objectif adverse ; sous chaque tactique, des « techniques » (le « comment »). Niveau conceptuel suffisant pour une base défensive — [Palo Alto Networks](https://www.paloaltonetworks.com/cyberpedia/what-is-mitre-attack) ; [IBM](https://www.ibm.com/think/topics/mitre-attack).
- Reconnaissance = collecte d'informations pour planifier ; Exfiltration = vol de données ; Impact = destruction/chiffrement/altération/déni de service — [MITRE](https://attack.mitre.org/tactics/enterprise/).

### Inferences
- Pour l'outil : mapper chaque finding à une (ou des) tactique(s) ATT&CK aide à prioriser (ex. un défaut d'authz touche Initial Access/Privilege Escalation) et à expliquer au client la chaîne de risque sans fournir de mode opératoire.

### Gaps
- Numéro de version courant d'ATT&CK non vérifié ici (mises à jour semestrielles) ; consulter attack.mitre.org pour la version active et d'éventuelles matrices Mobile/ICS/Cloud.

---

## Q3 — Incidents mondiaux marquants (faits publics) et leçons défensives

### Takeaway
Les compromissions majeures 2020–2025 partagent trois dénominateurs : abus de la **chaîne d'approvisionnement logicielle** (SolarWinds, MOVEit, xz, npm), exploitation rapide de **vulnérabilités périmétriques/zero-day**, et abus d'**accès tiers / identités** (Scattered Spider, Salesforce/Drift). Leçon transverse : patcher vite, segmenter, et contrôler les intégrations et accès tiers.

### Cited Findings — incidents « chaîne d'approvisionnement » (références historiques)
- **SolarWinds (2020)** : compromission du processus de mise à jour d'Orion ; ~18 000 clients ont reçu la mise à jour piégée, plusieurs agences fédérales US atteintes ; activité suspecte détectée dès 2019. Leçon : vérifier l'intégrité des builds/mises à jour, « assume breach » — [Cisco/Outshift](https://outshift.cisco.com/blog/top-10-supply-chain-attacks) ; [GAO-22-104746](https://www.gao.gov/products/GAO-22-104746) ; [MITRE](https://www.mitre.org/news-insights/impact-story/after-solarwinds-tamper-proofing-cyber-ecosystem).
- **Log4Shell / Log4j CVE-2021-44228 (déc. 2021)** : vulnérabilité critique dans une bibliothèque ubiquitaire ; le CSRB (CISA) n'a pas trouvé de preuve d'attaque majeure malgré un balayage massif, mais a qualifié la faille d'« endémique » appelant à une vigilance de plusieurs années ; exploitation par acteurs liés à l'Iran encore en nov. 2022 (serveur VMware Horizon non corrigé). Leçon : inventaire logiciel (SBOM) et capacité de correction rapide des dépendances — [CISA CSRB Report on Log4j](https://www.cisa.gov/sites/default/files/publications/CSRB-Report-on-Log4-July-11-2022_508.pdf).
- **MOVEit Transfer (mi-2023)** : exploitation d'un zero-day du logiciel de transfert de fichiers (groupe Cl0p). Comptages secondaires : >500 organisations (Netwrix), ≥620 organisations et >40 M d'individus (Emsisoft/TechCrunch). Leçon : réduire l'exposition des outils de transfert, détection et plan de réponse — [SecurityWeek](https://www.securityweek.com/moveit-testing-the-limits-of-supply-chain-security/) ; [Netwrix](https://netwrix.com/en/resources/blog/cyber-attacks-2023/).

### Cited Findings — incidents marquants 2025 (faits publics, souvent sources vendeurs/presse à recouper)
- **Marks & Spencer (avril 2025)** : rançongiciel attribué à Scattered Spider déployant DragonForce ; vecteur = identifiants compromis + faiblesses de contrôle d'accès tiers — [Kaseya Week in Breach](https://www.kaseya.com/blog/the-week-in-breach-news-01-07-26/) ; [Infosecurity](https://www.infosecurity-magazine.com/news-features/top-10-cyberattacks-of-2025).
- **Vague Salesforce / Salesloft « Drift » (juil.–août 2025)** : abus d'intégrations trop permissives et vol de tokens OAuth, propageant la compromission à de nombreuses entreprises connectées. Leçon : moindre privilège sur les intégrations SaaS, rotation/surveillance des tokens — [TechCrunch, worst breaches of 2025](https://techcrunch.com/2025/12/19/hacks-thefts-and-disruption-the-worst-data-breaches-of-2025/).
- **Ingram Micro (juil. 2025)** : rançongiciel/extorsion sur un distributeur IT mondial (risque systémique supply chain) — [Infosecurity](https://www.infosecurity-magazine.com/news-features/top-10-cyberattacks-of-2025).
- **Collins Aerospace / plateforme d'enregistrement aéroportuaire (T3 2025)** : rançongiciel ayant perturbé plusieurs aéroports européens (impact opérationnel/OT) — [SecurityBoulevard](https://securityboulevard.com/2025/12/top-10-cyberattacks-of-2025/).
- **npm « Shai-Hulud 2.0 » (nov. 2025)** : attaque supply chain auto-propageante sur l'écosystème npm. Leçon : verrouillage des dépendances, détection de paquets malveillants — [SoCRadar](https://socradar.io/blog/top-10-supply-chain-attacks-2025).
- Tendance chiffrée : ~30 % des fuites désormais liées à un tiers/supply chain (cohérent avec le DBIR 2025, voir Q4) — [SoCRadar](https://socradar.io/blog/top-10-supply-chain-attacks-2025).

### Inferences
- Le centre de gravité des grandes crises s'est déplacé de l'intrusion « artisanale » vers l'**effet de levier** : compromettre un fournisseur/une intégration/un composant pour toucher des centaines d'organisations d'un coup. Un audit doit donc évaluer explicitement la dépendance aux tiers et la gestion des intégrations SaaS/OAuth.
- L'identité (identifiants volés, MFA contournée, tokens) est le vecteur humain récurrent 2025 → priorité MFA résistante au phishing + surveillance des accès.

### Gaps
- Chiffres de victimes/coûts 2025 largement issus de blogs vendeurs/presse spécialisée et parfois d'enquêtes en cours ; à recouper avec sources primaires (CISA advisories, rapports d'éditeurs, dépôts officiels) avant usage client.

---

## Q4 — Tendances / menaces émergentes et grands rapports (DBIR, ENISA)

### Takeaway
Les rapports annuels 2025 confirment la montée des **fuites via tiers** (doublement à 30 %), de l'**exploitation de vulnérabilités** comme vecteur d'accès initial (~20 %, +34 %), du **rançongiciel** (+37 % de présence) et, côté UE, de la **triade DDoS / ransomware / hacktivisme**. Les menaces à surveiller : IA/LLM, supply chain, identités/MFA, cloud mal configuré, ransomware-as-a-service.

### Cited Findings — Verizon DBIR 2025
- Échantillon : ~22 000 incidents, ~12 000 fuites confirmées — [Verizon 2025 DBIR](https://www.verizon.com/about/news/2025-data-breach-investigations-report).
- Implication d'un **tiers** dans les fuites **doublée : 15 % → 30 %** — [HelpNetSecurity](https://www.helpnetsecurity.com/?p=328627).
- **Exploitation de vulnérabilités** comme vecteur d'accès initial = **20 %** (+34 % en glissement annuel), focalisée sur équipements périmétriques et VPN (zero-days) — [Qualys](https://blog.qualys.com/qualys-insights/2025/04/22/the-verizon-2025-data-breach-investigations-report-dbir-six-trends-you-cant-ignore).
- **Rançongiciel** : présence +37 % en glissement annuel ; paiement médian en baisse — [SecurityWeek](https://www.securityweek.com/inside-the-verizon-2025-dbir-five-trends-that-signal-a-shift-in-the-cyber-threat-economy/).
- Note : un **DBIR 2026** existe et indiquerait que l'exploitation de vulnérabilités a dépassé l'abus d'identifiants comme premier vecteur — à vérifier sur la source primaire — [SecurityWeek](https://www.securityweek.com/inside-the-verizon-2025-dbir-five-trends-that-signal-a-shift-in-the-cyber-threat-economy/).

### Cited Findings — ENISA Threat Landscape 2025
- Publié oct. 2025 ; analyse **4 875 incidents** (1 juil. 2024 → 30 juin 2025) — [ENISA ETL 2025 (PDF)](https://www.enisa.europa.eu/sites/default/files/2025-11/ENISA%20Threat%20Landscape%202025.pdf) ; [ENISA news](https://www.enisa.europa.eu/news/etl-2025-eu-consistently-targeted-by-diverse-yet-convergent-threat-groups).
- Menaces dominantes : **DDoS, rançongiciel, hacktivisme** ; la plupart des DDoS sont de faible impact (hausse des incidents touchant l'administration publique liée aux DDoS hacktivistes) — [SCWorld](https://www.scworld.com/brief/eu-cybersecurity-threats-enisa-report-reveals-dominance-of-ddos-ransomware-and-hacktivism) ; [Cyble](https://cyble.com/blog/eu-threat-landscape-2025/).
- Rançongiciel décrit comme la menace la plus impactante à court terme / la plus dommageable dans l'UE — [SecurityAffairs](https://securityaffairs.com/182978/security/reading-the-enisa-threat-landscape-2025-report.html).
- Note : une édition **ENISA Threat Landscape 2026** existe (couvrant l'année civile 2025) — certains chiffres (p. ex. « DDoS 51 % ») pourraient relever de cette édition ; à vérifier — [ENISA ETL 2026 (PDF)](https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf).

### Cited Findings — menaces émergentes (niveau tendance)
- **IA/LLM** : OWASP alerte sur le risque croissant d'exposition de données via l'IA (fuite d'informations sensibles désormais n°2 du LLM Top 10) et publie un Top 10 Agentic (déc. 2025) — [Infosecurity](https://www.infosecurity-magazine.com/news/owasp-data-exposure-risk-ai/) ; [OWASP GenAI](https://genai.owasp.org/llm-top-10/).
- **Supply chain** : inscrite comme catégorie à part entière dans OWASP Web 2025 (A03) et confirmée par les incidents 2025 (npm, Salesforce/Drift) — [OWASP Top 10:2025](https://top10.owasp.org/2025/0x00_2025-Introduction).
- **Identités / MFA** : abus d'identifiants et contournement MFA au cœur des grandes compromissions 2025 (Scattered Spider) — [Infosecurity](https://www.infosecurity-magazine.com/news-features/top-10-cyberattacks-of-2025).

### Inferences
- Priorités défensives 2026 convergentes entre DBIR, ENISA et incidents : (1) gestion des vulnérabilités/patch des équipements exposés, (2) risque tiers/supply chain, (3) identités + MFA anti-phishing, (4) rançongiciel (sauvegardes, segmentation), (5) gouvernance de l'IA/LLM.

### Gaps
- Chiffres ENISA partiellement attribuables à l'édition 2025 vs 2026 (fenêtres temporelles différentes) ; non tranché ici. Lecture directe des PDF ENISA 2025/2026 recommandée pour fixer les pourcentages exacts.

---

## Q5 — Remédiations par grande catégorie, avec ordres de grandeur de coût (indicatifs)

### Takeaway
Pour chaque grande classe, 2–3 remédiations défensives avec effort indicatif. Convention : **Faible** = configuration gratuite / quelques heures–jours ; **Moyen** = outillage open source ou licence modérée + quelques jours-homme à récurrent ; **Élevé** = projet transverse, licences significatives et/ou dizaines de jours-homme. *Estimations indicatives, à ajuster au contexte client.*

### Cited Findings — ancrage des remédiations
- Les mitigations officielles (ex. moindre privilège, human-in-the-loop, autorisation côté systèmes aval pour LLM06 ; traiter la sortie comme non fiable pour LLM05) proviennent des pages OWASP — [OWASP LLM06](https://genai.owasp.org/llm-risk/llm062025-excessive-agency).
- CISA recommande d'utiliser le CWE Top 25 pour prioriser et adopter le **Secure by Design** — [CISA](https://www.cisa.gov/news-events/alerts/2024/11/20/2024-cwe-top-25-most-dangerous-software-weaknesses).
- Verizon/ENISA plaident pour une défense multi-couches, le patch rapide et la maîtrise du risque tiers (cf. Q4).

### Remédiations (synthèse — les ordres de grandeur sont des estimations indicatives, non sourcées individuellement)

**Broken / Missing Access Control (A01 ; API1/API3/API5 ; CWE-862/CWE-284)**
- Contrôles d'autorisation centralisés + « deny by default », vérifiés à chaque requête. *Effort : Moyen (jours-homme de refactoring + revue).*
- Tests d'autorisation automatisés (IDOR/BOLA) dans la CI. *Effort : Moyen (outillage + intégration).*
- Revue périodique des rôles/permissions (RBAC/ABAC). *Effort : Faible–Moyen (process récurrent).*

**Security Misconfiguration (A02 ; API8 ; M8)**
- Durcissement via référentiels (CIS Benchmarks) et images/IaC « hardened ». *Effort : Faible–Moyen (config gratuite + temps).*
- Scan de configuration continu (cloud posture / CSPM, souvent licence). *Effort : Moyen (licence + exploitation).*
- Désactivation des comptes/services/ports par défaut, gestion des secrets. *Effort : Faible.*

**Software Supply Chain Failures (A03 ; LLM03 ; M2)**
- SBOM + SCA (Software Composition Analysis) et verrouillage/signature des dépendances. *Effort : Moyen (open source possible ; récurrent).*
- Vérification d'intégrité du pipeline CI/CD (signatures, provenance type SLSA). *Effort : Élevé (projet transverse).*
- Due diligence sécurité des fournisseurs + gestion du risque tiers. *Effort : Moyen (process + contractuel).*

**Cryptographic Failures (A04 ; M10)**
- Chiffrement en transit (TLS) et au repos + gestion centralisée des clés (KMS/HSM). *Effort : Faible (TLS) à Élevé (HSM).*
- Interdiction des algorithmes/protocoles obsolètes ; secrets hors du code (coffre). *Effort : Faible–Moyen.*

**Injection (A05 ; CWE-79/CWE-89)**
- Requêtes paramétrées / ORM, validation d'entrée stricte, encodage de sortie. *Effort : Faible–Moyen (pratiques de dev).*
- WAF en défense en profondeur + tests SAST/DAST en CI. *Effort : Moyen (licence/outillage + exploitation).*

**Insecure Design (A06)**
- Threat modeling et « security by design » dès la conception. *Effort : Moyen (formation + temps récurrent).*
- Patterns/garde-fous réutilisables (bibliothèques sécurisées, abuse cases). *Effort : Moyen.*

**Authentication Failures (A07 ; API2 ; M1/M3)**
- MFA résistante au phishing (FIDO2/passkeys), politique de mots de passe moderne. *Effort : Faible–Moyen (fonctionnalité souvent incluse ; déploiement).*
- Gestion sûre des sessions/tokens (expiration, rotation, révocation). *Effort : Faible–Moyen.*

**Software/Data Integrity Failures (A08)**
- Signature et vérification du code/mises à jour ; désérialisation sûre. *Effort : Moyen.*
- Protection des pipelines CI/CD et des artefacts. *Effort : Moyen–Élevé.*

**Logging & Alerting Failures (A09)**
- Journalisation centralisée + SIEM/alerting et détection. *Effort : Moyen–Élevé (licence/stockage + exploitation récurrente).*
- Plan de réponse à incident + exercices. *Effort : Moyen.*

**Mishandling of Exceptional Conditions (A10)**
- Gestion d'erreurs « fail secure » (jamais « fail open »), pas de fuite d'info dans les messages d'erreur. *Effort : Faible–Moyen (pratiques de dev + revue).*

**Risques IA/LLM (OWASP LLM Top 10)**
- Pour LLM01/LLM05 : validation et assainissement des entrées/sorties, sorties traitées comme non fiables (sandbox, type-checking) — [OWASP LLM05/06](https://genai.owasp.org/llm-risk/llm062025-excessive-agency). *Effort : Moyen.*
- Pour LLM06 : moindre privilège des outils/plugins, human-in-the-loop pour actions sensibles, autorisation appliquée côté systèmes aval — [OWASP LLM06](https://genai.owasp.org/llm-risk/llm062025-excessive-agency). *Effort : Moyen.*
- Pour LLM02/LLM07 : minimisation des données exposées au modèle, cloisonnement du prompt système, filtrage de sortie (DLP). *Effort : Moyen.*

### Inferences
- Beaucoup de remédiations à fort impact sont de coût **Faible–Moyen** et relèvent de la config/pratiques (deny-by-default, MFA passkeys, requêtes paramétrées, durcissement CIS, SBOM open source) : bons « quick wins » à mettre en avant dans l'outil.
- Les postes **Élevés** (SIEM/détection, intégrité CI/CD type SLSA, HSM) sont des investissements structurants à planifier, pas des correctifs ponctuels.

### Gaps
- Aucun barème chiffré public standardisé (jours-homme / € précis) par remédiation n'a été trouvé dans des sources primaires ; les niveaux Faible/Moyen/Élevé ci-dessus sont des estimations professionnelles indicatives, à présenter comme telles au client et à affiner par devis/contexte.
