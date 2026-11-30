---
tags: [evals, presentation, itec4]
date_eval: 2026-12-16
title: Oral Dev web et mobile
date: 2026-12-16
allDay: false
startTime: 08:00
endTime: 12:20
completed: null
nature: oral
statut: "en cours"
avancement: 60
---
# Dev web et mobile (Call Manager), mercredi 16 décembre

> [!todo] ➡️ Prochaine action
> Rien d'urgent : finir l'appli (écran Agenda, message rapide, compte connecté en haut à droite).

> [!abstract] 📚 Points de cours à citer
> → [[Points de cours à caser#Dev web et mobile]] et [[Points de cours à caser#Cloud Functions]]

## Attendus officiels (fiche de Consel)
Une appli mobile en Dart qui gère les appels entrants. Pour chaque appel :
- **L'appelant est-il dans les contacts ?** (filtrage)
- **L'appel tombe-t-il pendant une réunion du calendrier ?**
- **Comment notifier l'appel à l'utilisateur ?**
- **Faut-il bloquer l'appelant ?**

Plus : **expérience en programmation et en télécom** (**compétences acquises**, **améliorations futures**), et **une démo qui illustre ces points**.
Livrable : **présentation 45 min** (démo optionnelle) + questions.

> [!tip] Structure évidente
> Construire la démo **sur ces 4 questions**, une par une : c'est la grille du prof.

## Démo calée sur la grille
- **Dans les contacts ?**
  - Appels à montrer : Inconnu → on décroche ; favori en « Ne pas déranger » → sonne quand même
  - Prêt ? : ✅
- **Pendant une réunion ?**
  - Appels à montrer : Appel pendant un rendez-vous → messagerie + SMS « disponible à 15:30 »
  - Prêt ? : 🚧 écran Agenda
- **Comment notifier ?**
  - Appels à montrer : Écran plein d'appel entrant, message rapide, bandeau Messages chez l'appelant
  - Prêt ? : ✅
- **Bloquer ?**
  - Appels à montrer : Groupe Bloqué, démarchage `9400`, masqué `8400`, anti-harcèlement
  - Prêt ? : ✅


## Proposition de minutage (45 min)
- **0-3**
  - Partie : Le problème et l'appli
- **3-20**
  - Partie : **Démo** sur les 4 questions
- **20-28**
  - Partie : Comment ça marche : rappel archi 1 slide, parcours d'un appel (diagramme de séquence)
- **28-36**
  - Partie : **Expérience télécom** : SIP, codes 200/302/486/603, WebSocket, RTP, Asterisk, messagerie vocale, ce qui a coincé
- **36-41**
  - Partie : **Compétences acquises** (Dart/Flutter, travail en groupe, Git)
- **41-45**
  - Partie : **Améliorations futures** (Android réel, arrière-plan, persistance, Cloud Function…)


> [!warning] Sécurité de la démo
> **Vidéo de secours**. Casque obligatoire (deux onglets, même micro).

## À finir côté appli (fiche du 20/11)
- [ ] Brancher le **message rapide** (vérifier l'état par rapport au README).
- [ ] Afficher **qui est connecté en haut à droite**.
- [ ] Écran Agenda (sinon la question « réunion » ne se montre pas).
