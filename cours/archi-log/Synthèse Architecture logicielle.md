---
tags: [cours, itec2, synthese]
---
# Synthèse du cours Architecture logicielle (C. Consel)

Titre complet : *Software Development of Applications Orchestrating Networked Entities*.
**Technologies clés annoncées dans l'intro : Flutter et Firebase / Cloud Functions.** → c'est pour ça qu'il insiste dessus.

> [!note] Format de l'oral
> La slide d'intro (version 2025-26) dit « 20 min + article de 2 pages ». La fiche d'évaluation 2026-27 dit **45 min + article de 2 pages**. On suit la fiche, mais à confirmer.

Chaque notion ci-dessous : **ce que dit le cours → où c'est dans le Call Manager**.

## 1. Architecture logicielle (cours 2_soft_eng)
- **Définition** : l'ensemble des **principales décisions de conception** (structure, comportement, interaction, propriétés non fonctionnelles). Prescriptive vs descriptive.
  → Présenter l'oral comme une suite de **décisions** justifiées.
- **Éléments** : traitement, données, interaction. **Composant** = traitement + données, interface explicite, dépendances explicites. **Connecteur** = brique qui régit les interactions, indépendante de l'application.
  → Composants : `SipService`, `GestionnaireAppels`, `MoteurDeRegles`, repositories, écrans, Asterisk.
  → Connecteurs (vocabulaire du cours) :
- **Appel de procédure**
  - Dans le projet : `GestionnaireAppels` → `moteur.decider()`
- **Passage de messages / événements**
  - Dans le projet : `Stream`s broadcast (`appelsEntrants`, `decisions`…)
- **Flux (streaming)**
  - Dans le projet : audio RTP
- **Distribution**
  - Dans le projet : SIP sur WebSocket (port 8088)
- **Wrapper / adaptateur**
  - Dans le projet : `SipServiceUa` adapte la bibliothèque `sip_ua` à notre interface

- **Styles** (décisions nommées, réutilisables) : orienté objet, en couches (couches protocolaires, client-serveur), interpréteur, flot de données, mémoire partagée, **invocation implicite (événements, publish-subscribe)**, **Sense-Compute-Control**.
  Grille d'analyse d'un style : vocabulaire, motifs structurels autorisés, modèle de calcul, invariants, exemples, avantages/inconvénients.
- **Patrons** : three-tier, **MVC**. Avantages : développement en parallèle, forte cohésion, couplage prévisible, évolution facilitée.
  → MVC : `EtatAppels extends ChangeNotifier` (modèle qui notifie), écrans (vue), gestionnaire (contrôle).
  → « Développement en parallèle » = exactement notre argument du contrat `modeles.dart`.
- **DSSA** (architecture spécifique à un domaine) → étude de cas **DiaSuite**.

## 2. Sense-Compute-Control et DiaSpec ⭐ (le cœur du cours)
Style pour les applis qui **orchestrent des entités en réseau** :
**Sources** (capteurs) → **Contextes** (calcul) → **Contrôleurs** → **Actions** sur des entités.
DiaSpec = langage de conception qui déclare entités, contextes et contrôleurs, et génère un framework de programmation.

**Le Call Manager se lit directement en SCC :**
- **Entités (sources)**
  - Call Manager : Asterisk (INVITE), contacts, calendrier, historique, horloge
- **Contexte**
  - Call Manager : construction du `ContexteDecision` + `MoteurDeRegles.decider()` → `Decision`
- **Contrôleur**
  - Call Manager : `GestionnaireAppels._executer()`
- **Actions sur des entités**
  - Call Manager : rejeter (603/486), rediriger (302) vers Asterisk, faire sonner l'écran, envoyer un SMS SIP


→ **Angle très fort pour l'oral** : présenter notre archi *comme une instance du style SCC*, éventuellement avec une déclaration façon DiaSpec (exercice : écrire `context Decision when provided appelEntrant from Asterisk; get evenements from Calendrier; …`).

## 3. DSL et frameworks de programmation
- **DSL** : famille de programmes, abstractions du domaine, **déclaratif** (quoi, pas comment), sémantique restreinte qui rend des propriétés décidables.
  → Nos `Regle` / `ConditionRegle` / `ActionRegle` forment un **mini-DSL embarqué en Dart** : on déclare « inconnus + week-end → messagerie », le moteur décide comment. La famille de programmes = toutes les politiques de gestion d'appels.
- **Framework** : logiciel partiel avec des emplacements à remplir ; **inversion de contrôle (principe d'Hollywood)**, code du framework non modifiable.
  → Flutter (on remplit `build()`), `sip_ua` (callbacks `SipUaHelperListener`).

## 4. Diagrammes d'état
Transitions `Événement [Garde] / Action`, activités `do/…`, états composites, minuteurs (exemples du cours : capteur de contact, de mouvement, moniteur de porte).
→ **À faire : le diagramme d'état d'un appel entrant.** `Sonne` → `EnCours` → `Terminé` / `Échec`, avec `[timer ≥ 20 s] / rediriger(vm)`, `Décrocher / 200 OK`, `MessageRapide / MESSAGE + 486`. C'est pile le format des exercices du cours.

## 5. Entités en réseau (cours 4_networked_entities)
Informatique ubiquitaire, IoT, **hétérogénéité** (formats, fonctionnalités, modes d'interaction, sémantique), **dynamicité** (apparition/disparition), **découverte de services**, architecture de gestion des entités : enregistrement / annonce → **broker** → appli.
→ Asterisk joue le **broker / registrar** : un téléphone s'annonce par `REGISTER`, apparaît et disparaît (`pjsip show contacts`). Hétérogénéité : navigateur, Linphone, Android, codecs.

## 6. Approches émergentes (cours 5_emerging) ⭐ Cloud Functions
- **Microservices** vs **monolithe** ; composants (in-process) vs services (out-of-process, RPC) ; loi de Conway ; « smart endpoints, dumb pipes » ; gestion de données décentralisée ; *design for failure*. Le cours dit : face à un domaine inconnu, **commencer par un monolithe modulaire**.
  → C'est notre cas : un monolithe bien découpé, prêt à externaliser des briques.
- **Serverless** : FaaS (fonctions déclenchées à la demande : AWS Lambda, Google Cloud Functions…) + BaaS (Firebase : base, authentification…).
  - Fonctions **sans état** → état externalisé dans une base (BaaS).
  - **Durée d'exécution limitée**, **latence de démarrage à froid** (*cold start*).
  - Exemple du cours : mettre en FaaS les opérations **sensibles en sécurité** (ne pas les faire côté client).
  - Avantages : coût, passage à l'échelle, productivité, mise sur le marché. Inconvénients : latence variable, limites de ressources, débogage, sécurité, vie privée, dépendance au fournisseur.
  - Chorégraphie vs orchestration.
→ **Argument d'archi** : la décision d'un appel doit répondre en quelques centaines de ms, donc **pas de Cloud Function sur le chemin critique** (cold start). En revanche une Cloud Function est pertinente **hors du chemin critique** : liste partagée de numéros signalés (opération sensible, faite côté serveur), synchronisation du journal et des règles (état dans Firestore), réveil de l'appli en arrière-plan.

## 7. Cours Dart (fonctionnel, sémantique dénotationnelle, concurrence)
*Ces 3 cours sont aussi utiles pour Langages à scripts.*
- **Fonctionnel** : fonctions de première classe, **fonctions pures** (même entrée → même sortie, faciles à tester), transparence référentielle, application partielle, curryfication, composition (aussi des widgets Flutter), `where` / `map` / `reduce` / `fold`, **OO vs types algébriques** (`sealed` + `switch`).
  → `decider()` est quasi pure : `maintenant` et l'historique sont *passés en paramètre* (horloge injectée), d'où les tests sans serveur. `TypeAction` + `switch` dans `_executer` = approche algébrique.
- **Sémantique dénotationnelle** : syntaxe abstraite en **classes scellées**, environnement (compilation) / store (exécution), fonctions de valuation. TD : `model_interpreter.dart` (langage à blocs : `Program`, `Bloc`, `Ass`, `Whi`…).
- **Concurrence** : `async`/`await`, `Future`, `Stream` ; un seul **isolate** principal (UI), file d'événements FIFO, pas de mémoire partagée entre isolates (messages via ports), `Isolate.run()` pour les calculs longs.
  → Tout le projet tourne dans l'isolate principal ; la décision est rapide, donc pas besoin d'isolate. Deux appels qui arrivent presque en même temps sont traités dans l'ordre de la file d'événements.
