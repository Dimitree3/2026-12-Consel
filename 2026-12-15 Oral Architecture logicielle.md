---
tags: [evals, presentation, archi, itec2]
date_eval: 2026-12-15
title: Oral Architecture logicielle
date: 2026-12-15
allDay: false
startTime: 09:30
endTime: 12:20
completed: null
nature: oral
statut: "en cours"
avancement: 30
---
# Architecture logicielle, mardi 15 décembre

> [!todo] ➡️ Prochaine action
> Lire la section « Sujet proposé » et le proposer au prof la semaine du 23/11.

> [!abstract] 📚 Points de cours à citer
> → [[Points de cours à caser#Architecture logicielle]] et [[Points de cours à caser#Cloud Functions]]

Cours résumé : [[Synthèse Architecture logicielle]].

> [!info] Réponses du prof (25/11)
> - Article de 2 pages en **français**, avec notamment un **schéma d'archi** ; format assez libre.
> - Diagrammes UML **pas spécialement attendus**, mais peuvent être valorisés.
> - **Cloud Function** : si on en a fait une, « ça peut être très cool ».

## Attendus officiels (fiche de Consel)
- **Identifier un (ou des) problème(s) d'architecture**, *à discuter avec le prof* (« personal advisor »).
- Présentation : **étude de cas** (notre Call Manager), **choix d'architecture**, **contenu du cours**.
- Livrables : **présentation 45 min** (démo optionnelle) + questions, **et un article de 2 pages**.
  *(La slide d'intro du cours disait 20 min : à confirmer.)*

## Sujet proposé (à valider la semaine du 23/11)
> **Où placer la logique de décision d'un appel entrant : sur le téléphone, dans le serveur SIP, ou dans le cloud (Cloud Functions) ?**

Pourquoi ce sujet :
- **C'est un vrai problème rencontré** : aujourd'hui la décision est éclatée. Le moteur de l'appli décide, mais Asterisk bascule aussi tout seul sur la messagerie après 10 s (`Dial(…,10)`), ce qui casse notre règle « sonner 20 s puis messagerie ».
- Il mobilise tout le cours : **SCC** (où est le contexte, où est le contrôleur ?), **composants et connecteurs**, **client-serveur**, **monolithe vs services**, **serverless** (cold start, sans état, opérations sensibles côté serveur), **diagramme d'état** d'un appel.
- Il amène les **Cloud Functions** naturellement, avec un argument et pas juste « parce qu'il fallait en mettre une ».

Les options à comparer :
- **Tout sur le téléphone (actuel)**
  - Pour : Données perso locales (agenda, contacts), réponse rapide, testable
  - Contre : Appli éteinte ou en arrière-plan = plus de décision ; règles non partagées
- **Tout dans Asterisk (dialplan)**
  - Pour : Marche même téléphone éteint
  - Contre : Pas d'accès à l'agenda/contacts du téléphone ; dialplan peu lisible, peu testable
- **Dans le cloud (Cloud Function à chaque appel)**
  - Pour : Règles partagées entre appareils
  - Contre : **Cold start** et latence sur le chemin critique d'un appel ; dépendance au fournisseur ; vie privée
- **Hybride (proposé)**
  - Pour : Décision sur le téléphone ; serveur = repli explicite (et non concurrent) ; **Cloud Functions hors chemin critique** (liste partagée de démarchage, synchro journal/règles via Firestore, réveil push)
  - Contre : Plus de briques à maintenir


## Étude de cas : l'archi actuelle lue avec le cours
- **Style Sense-Compute-Control** : sources (INVITE, contacts, agenda, historique, horloge) → contexte (`ContexteDecision` + `decider()`) → contrôleur (`_executer`) → actions (603/486/302, sonnerie, SMS SIP).
- **Composants / connecteurs** : appel de procédure (moteur), événements (`Stream`s), distribution (SIP/WebSocket), flux (RTP), adaptateur (`SipServiceUa` autour de `sip_ua`).
- **MVC** : `EtatAppels` (`ChangeNotifier`) ↔ écrans.
- **Mini-DSL déclaratif** : les `Regle` (quoi faire, pas comment).
- **Framework** : Flutter et `sip_ua`, inversion de contrôle.
- **Fonction pure** : `decider()` (testable sans serveur).
- **Monolithe modulaire** : ce que le cours recommande pour commencer.

## Diagrammes à produire
- [ ] **Diagramme SCC** du Call Manager (format DiaSuite : sources / contextes / contrôleurs / actions).
- [ ] **Diagramme de classes** (évoqué par le prof) : `AppelEntrant`, `ContexteDecision`, `Decision`, `Regle` / `ConditionRegle` / `ActionRegle`, `MoteurDeRegles`, `GestionnaireAppels`, `SipService` ← `SipServiceUa`, repositories ← versions `…Memoire`, `EtatAppels`.
- [ ] **Diagramme d'état d'un appel entrant** (format du cours : `Événement [Garde] / Action`).
- [ ] **Composants et connecteurs** + **déploiement** (navigateur/Android ↔ WebSocket 8088 ↔ Asterisk Docker ↔ RTP ; + Firebase si on l'ajoute).
- [ ] Avant / après pour le problème choisi.

## Cloud Function : quoi faire concrètement
Le plus simple et le plus défendable : **`signalerNumero`** (fonction appelable) qui écrit dans une liste partagée (Firestore). Le moteur l'interroge **en amont** (cache local), jamais pendant l'appel.
→ Montre : FaaS + BaaS, état externalisé, opération sensible côté serveur, et pourquoi on l'a mise hors du chemin critique.
*(Le déploiement réel peut demander un compte Firebase avec facturation ; l'émulateur local suffit pour une démo. À voir avec le groupe et le prof.)*

## Article de 2 pages (squelette)
1. Contexte : le Call Manager, une appli qui orchestre des entités en réseau.
2. Le problème : où placer la décision.
3. Options et critères (latence, disponibilité, vie privée, testabilité, partage).
4. Choix retenu (hybride) avec un schéma SCC.
5. Limites et évolutions.
