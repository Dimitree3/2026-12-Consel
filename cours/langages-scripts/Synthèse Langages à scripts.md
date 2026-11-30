---
tags: [cours, prog1, synthese]
---
# Synthèse du cours Langages à scripts (C. Consel)

Plan du cours : langages de script → JavaScript → fonctions → prototypes et classes → asynchrone et promesses → modules et paquets → TypeScript → **Dart / Flutter** (3 cours).

> [!note] Format de l'oral : deux versions
> - Slide d'intro du cours : *revue de code* sur le projet, **code choisi par le prof**, **55 min**.
> - Fiche d'évaluation 2026-27 : **identifier des fragments de code à discuter avec lui**, **45 min**.
> → On suit la fiche, mais lui demander qui choisit le code.
> Critères identiques dans les deux : **bonnes pratiques** (lisibilité, élégance, robustesse, efficacité, commentaires), **détection d'erreurs**, **détection de vulnérabilités**, **réponses aux questions**.

## 1. Langages de script (cours 0-1)
Caractériser un langage : but, interface (REPL), granularité des opérations, modèle d'exécution (interprété, typage dynamique, mémoire gérée), modèle de développement (incrémental, prototypage), portée (spécifique ou généraliste).
But d'un langage de script : **coller des composants, orchestrer des opérations**, prototyper.
→ Dart est présenté comme « un langage de script multiplateforme » : typage statique optionnel, compilé en natif ou transpilé en JS.

## 2. JavaScript, fonctions, classes (cours 2-4)
- Typage dynamique faible, `==` vs `===`, `undefined` vs `null`, objets = propriétés, JSON.
- **Fonctions de première classe, closures, portée lexicale**, application partielle, fonctions fléchées (sans `this` propre), `map` / `reduce` / `forEach` réécrits à la main, **déstructuration**, **continuations**.
- Fil rouge des TD : un **interpréteur d'un petit langage** (Lambda Language V1 → V4) enrichi petit à petit (le même esprit que `model_interpreter.dart` du cours d'archi).
- Prototypes vs classes ; les classes JS sont du sucre syntaxique sur les prototypes ; champs et méthodes statiques.

## 3. Asynchrone (cours 5, promesses)
Synchrone vs asynchrone ; *callback hell* ; **Promise** (`resolve` / `reject`, `then`, `catch`), `Promise.all` (en parallèle), `Promise.race` ; **`async` / `await`** ; **boucle d'événements** du navigateur (une file de tâches, exécution jusqu'au bout, `setTimeout(…, 0)`).
Équivalences Dart : `Future` ↔ `Promise`, `Future.wait` ↔ `Promise.all`, `then` / `catchError`, `async` / `await`, file d'événements de l'isolate.

## 4. Modules, paquets, TypeScript (cours 6-7)
- Modules ES6 (`import` / `export`, défaut ou nommés), `package.json`, npm, **versionnement sémantique** et `^`.
- TypeScript : typage graduel (`any`), `let` vs `var`, **interfaces** (typage structurel), modificateurs `private` / `protected`, piège de `this`, **génériques**, `Record`.
→ Côté Dart : `pubspec.yaml`, `^` dans les versions, `pub.dev`.

## 5. Dart et Flutter (cours 8-0, 8-1, 8-2) ⭐ le plus utile
**Bases** : `var` / `final` / `const`, collections et `Iterable`, interpolation, paramètres optionnels et nommés, fonctions fléchées, types fonction, closures, classes, **constructeurs nommés et `factory`**, `static`, **mixins**, **génériques**.
**Flutter** : tout est widget, composition, `StatelessWidget` / `StatefulWidget` + `State`, `setState`, `GestureDetector`.
**Asynchrone** : `Future`, `async` / `await`, widgets asynchrones (`FutureBuilder`), **`Stream`** (simple abonnement vs **broadcast**), `await for`, générateurs `async*` / `sync*`, `yield*`.
**Dart 3** : **records** (anonymes, immuables, champs nommés ou positionnels `$1`), **patterns** (déstructuration, `if-case`, gardes, motifs relationnels, `_`), **`switch` expression**, **classes scellées** (vérification exhaustive), style **type algébrique**.
**Types** : sûreté du typage (soundness), inférence, cast `as` et test `is`.
**Null safety** : types non nullables par défaut, `?`, `??`, `??=`, `?.`, `...?`, `!` (vérification forcée qui peut lever une exception), `late`, `final`, `const`.
**Erreurs** : exceptions, `on` / `catch`, `finally`, exceptions personnalisées.
**Config** : YAML, `pubspec.yaml`, `dependencies` / `dev_dependencies`, paquets ; **injection de dépendances**.

## Ce que ça donne sur notre code
- **Fonction pure**
  - Dans le projet : `MoteurDeRegles.decider()`
  - Bien / à améliorer : ✅ testable sans serveur
- **`where` / `any` / `map`**
  - Dans le projet : moteur (13 `where`)
  - Bien / à améliorer : ✅ style déclaratif
- **Stream broadcast**
  - Dans le projet : `SipServiceUa`, `GestionnaireAppels`
  - Bien / à améliorer : ✅ bon choix (plusieurs écouteurs)
- **`switch` sur enum**
  - Dans le projet : `_executer`
  - Bien / à améliorer : ✅ exhaustif
- **Classes scellées**
  - Dans le projet : **absentes**
  - Bien / à améliorer : ⚠️ `ActionRegle` permet « rediriger sans cible » → géré à l'exécution ; une classe scellée rendrait ce cas impossible
- **Records**
  - Dans le projet : `(AppelEntrant, Decision)` + `.$1` / `.$2`
  - Bien / à améliorer : ⚠️ champs nommés plus lisibles
- **Null safety, `!`**
  - Dans le projet : `c.jours!`, `action.sonnerPendant!`
  - Bien / à améliorer : ⚠️ remplaçable par un `if-case` (pattern)
- **`try` / `finally`**
  - Dans le projet : `rejeterAvecMessage`
  - Bien / à améliorer : ✅ l'appel est terminé même si l'envoi échoue
- **Injection de dépendances**
  - Dans le projet : `Services` (assemblage), `horloge` injectée
  - Bien / à améliorer : ✅
- **`late final`**
  - Dans le projet : contrôleurs de widgets
  - Bien / à améliorer : ✅
- **`pubspec.yaml`, `^`, git ref**
  - Dans le projet : `sip_ua` épinglé sur un commit
  - Bien / à améliorer : ✅ reproductible ; dépendances inutilisées (`flutter_contacts`, `device_calendar`)

