---
tags: [evals, presentation, prog1]
date_eval: 2026-12-14
title: Oral Langages à scripts
date: 2026-12-14
allDay: false
startTime: 14:00
endTime: 18:00
completed: null
nature: oral
statut: "en cours"
avancement: 20
---
# Langages à scripts (Dart / Flutter), lundi 14 décembre

> [!todo] ➡️ Prochaine action
> Choisir les morceaux de code (proposition plus bas) et les **faire valider par le prof**.

> [!abstract] 📚 Points de cours à citer
> → [[Points de cours à caser#Langages à scripts]] (détail dans [[Synthèse Langages à scripts]])

Cours résumé : [[Synthèse Langages à scripts]].

> [!info] Réponses du prof (25/11)
> Oral le **lundi 14/12**. C'est **nous** qui choisissons les morceaux de code, à faire valider par lui avant.

## Attendus officiels (fiche de Consel)
- **Identifier un (ou des) fragment(s) de code**, *à discuter avec le prof*.
- Critères :
  - **Bonnes pratiques** : lisibilité, élégance, robustesse, efficacité, commentaires…
  - **Détection d'erreurs** : trouver les erreurs et les faiblesses.
  - **Détection de vulnérabilités** : les identifier et les éviter.
  - **Réponses aux questions**.
- Livrable : **présentation 45 min** (démo optionnelle) + questions.

→ Les morceaux de code viennent **du projet Call Manager**, quelle que soit la date de l'oral : la slide d'intro du cours parle de « revue de code sur le projet développé ». C'est **ici** qu'on montre le code Dart en détail, pas en Dev web.

## Fragments proposés (à valider avec le prof)
Repérés en lisant le code le 20/11. Chemins depuis `gestionnaire_appels/lib/`.

### Fragment 1 : `MoteurDeRegles.decider()` et `conditionVerifiee()` (`services/moteur_regles.dart`)
- ✅ **Bonnes pratiques** : fonction pure (le cours : « plus facile à tester »), style déclaratif (`where`, chaîne de `&&`), convention documentée (« champ `null` → `true` »), en-tête de fichier clair, tests unitaires.
- ⚠️ **Faiblesses** : `c.jours!` et `c.plage!` après un test de nullité → un `if (c.jours case final jours?)` (pattern Dart 3) supprime le `!`. Le tri recrée une liste à chaque appel (négligeable ici, à dire si on parle d'efficacité).
- 🔒 **Vulnérabilité** : la règle « favori » fait confiance au **numéro annoncé** par l'appelant. Sans authentification côté serveur, un numéro usurpé passe le « Ne pas déranger ». Parade : n'accorder la confiance qu'aux appels authentifiés par Asterisk (comptes SIP), ou côté serveur.

### Fragment 2 : `GestionnaireAppels._executer()` (`services/gestionnaire_appels.dart`)
- ✅ `switch` exhaustif sur `TypeAction` ; règle mal configurée (rediriger sans cible) → on laisse sonner plutôt que perdre l'appel.
- 🐞 **Erreurs repérées** :
  - Le **SMS est envoyé avant l'action** (`await sip.envoyerMessage` puis `switch`). S'il lève une exception, l'appel n'est **ni rejeté ni redirigé** et reste en suspens. Alors que `rejeterAvecMessage` utilise bien `try/finally` → incohérence à corriger de la même façon.
  - Le **minuteur** « sonner X s puis… » relance `_executer(...)` **sans `await` ni gestion d'erreur** : une exception y devient une erreur asynchrone non gérée.
  - `_traiterAppel` attrape toute exception et fait seulement un `print` : l'appel n'a alors **aucune issue**. Mieux : repli sur `Decision.parDefaut` (laisser sonner).
  - Blocage anti-harcèlement : clé `appel.numero` **non normalisée** à l'écriture, alors que la lecture essaie les deux formes.
- 💡 **Élégance (cours Dart 3)** : `ActionRegle` en **classe scellée** (`Sonner`, `Rejeter(code)`, `Rediriger(cible)`, `Messagerie`) rend impossible « rediriger sans cible » au lieu de le gérer à l'exécution. Records `(AppelEntrant, Decision)` lus avec `.$1` → champs nommés.

### Fragment 3 : `SipServiceUa` (`services/sip/sip_service_ua.dart`)
- ✅ Adaptateur derrière une interface abstraite ; `Stream`s broadcast (plusieurs écouteurs) ; commentaire sur une API retirée de Chrome.
- ⚠️ À vérifier : libération des abonnements et du micro, erreurs réseau, `Map<String, dynamic>` (typage faible).
- 🔒 Connexion en **`ws://`** non chiffrée (`modeles.dart`, `urlWebSocket`) : identifiants SIP et messages lisibles sur le réseau → `wss://` (le port 8089 existe déjà).

### Fragment 4 : configuration et secrets
- 🔒 Mot de passe SIP `400` **en dur** dans `services.dart`.
- 🔒 **Clé privée `serveur_asterisk/configuration/keys/asterisk.key` versionnée dans Git.** À retirer de l'historique et à régénérer.
- ⚠️ Seuil anti-harcèlement abaissé à 3 « pour les tests » dans le code de prod ; `print` + `// ignore: avoid_print` au lieu d'un vrai journal.
- 🔒 `resoudreTexte` envoie à n'importe quel appelant des infos privées (`{fin}` d'une réunion, `{retour}` de vacances) → fuite d'information, à limiter aux contacts.

## Plan possible (45 min)
Pour chaque fragment : le code → ce qui est bien fait → erreurs et faiblesses → vulnérabilités et correctif (montrer le correctif en code si possible).
