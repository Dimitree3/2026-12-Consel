---
tags: [evals, cours]
---
# Points de cours à caser dans les présentations

> [!important]
> Les oraux servent aussi à vérifier les cours (l'archi : « Material from this course »). Pour chaque point important : **le nommer comme dans le cours** et **montrer où il est dans le projet**.
> À remplir quand j'aurai les cours (les déposer dans `cours/`).

## Cloud Functions
⭐ Le prof a insisté le 20/11.
- **Ce que c'est** : du code backend exécuté à la demande dans le cloud, sans gérer de serveur (FaaS / *serverless*). Chez Firebase, une fonction se déclenche sur un événement ou une requête HTTPS ; depuis Flutter, on l'appelle avec le paquet `cloud_functions` (`FirebaseFunctions.instance.httpsCallable('nom')`).
- **Idées pour le projet** :
  - `signalerNumero` : alimente une **liste partagée de numéros indésirables** entre utilisateurs, que le moteur consulte (vrai besoin de données partagées).
  - Réveiller l'appli en arrière-plan quand un appel arrive (notification push déclenchée côté serveur), une limite actuelle du projet.
- **Où en parler** : Archi (sa place dans l'archi) en priorité.
- **À vérifier** : comment le prof présente les Cloud Functions dans son cours (Firebase ? FaaS en général ?) ; contraintes de Firebase (le déploiement réel peut demander un compte avec facturation, l'**émulateur local** évite ça).

## Architecture logicielle
Oral : [[2026-12-15 Oral Architecture logicielle]].
Détail complet : [[Synthèse Architecture logicielle]].

| Point de cours | Où dans le projet | Oral |
|---|---|---|
| Archi = ensemble de décisions de conception | Présenter l'oral comme une suite de décisions | Archi |
| ⭐ Sense-Compute-Control / DiaSpec | INVITE + agenda → `decider()` → `_executer()` → 603/486/302 | Archi |
| Composants et connecteurs | `SipServiceUa` (adaptateur), `Stream`s, SIP/WebSocket, RTP | Archi |
| MVC | `EtatAppels` (`ChangeNotifier`) ↔ écrans | Archi |
| DSL déclaratif | `Regle` / `ConditionRegle` / `ActionRegle` | Archi (+ Langages à scripts) |
| Framework, inversion de contrôle | Flutter, callbacks `sip_ua` | Archi |
| Diagramme d'état | Cycle de vie d'un appel entrant | Archi |
| Entités en réseau, broker, dynamicité | Asterisk registrar, `REGISTER` | Archi / Dev web |
| Monolithe modulaire vs microservices | Notre découpage actuel | Archi |
| ⭐ Serverless : FaaS / BaaS, sans état, cold start | Cloud Function `signalerNumero` hors chemin critique | Archi |
| Fonction pure, transparence référentielle | `decider()`, horloge injectée | Archi / Langages à scripts |
| `sealed` + `switch` (type algébrique) | `TypeAction` dans `_executer` | Langages à scripts |
| async/await, Stream, isolate unique | `SipServiceUa`, `GestionnaireAppels` | Langages à scripts |

*Les 3 dernières lignes viennent de la partie Dart du cours d'archi (programmation fonctionnelle, concurrence).*

## Langages à scripts
Oral : [[2026-12-14 Oral Langages à scripts]].
Détail complet : [[Synthèse Langages à scripts]] (tableau « Ce que ça donne sur notre code ») et [[2026-12-14 Oral Langages à scripts]].

## Dev web et mobile
Oral : [[2026-12-16 Oral Dev web et mobile]].
Pas de cours propre reçu pour l'instant : le contenu Dart/Flutter est dans [[Synthèse Langages à scripts]]. Points à citer, en attendant :
- **Flutter = framework, inversion de contrôle** (on remplit `build()`) → l'écran d'appel entrant.
- **Widgets avec état, `setState`, `ChangeNotifier`** → `EtatAppels` et les écrans.
- **`Stream` broadcast, `async`/`await`** → arrivée des appels via `SipServiceUa`.
- **Web vs mobile** (une seule base de code) → l'appli testée dans Chrome, cible Android.
- **Cloud Functions** (voir plus haut) → amélioration, ou démo si on en écrit une.

## MCP (Middleware pour l'IoT)
Oral : [[2026-12-09 Oral MCP]].
Pas de cours magistral : les **articles du prof** sont la matière. Notions à citer : architecture host / client / serveur, tools / resources / prompts, JSON-RPC 2.0, transports stdio / HTTP, problème N × M, sécurité (consentement avant chaque tool).
Lien avec le cours d'archi : MCP joue le rôle d'un **connecteur** (vocabulaire composants / connecteurs) entre une IA et des entités en réseau.
