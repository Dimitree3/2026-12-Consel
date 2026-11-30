---
tags: [evals, repartition, a-valider]
statut: brouillon à faire valider par le prof (semaine du 23/11)
---
# Répartition du projet entre les oraux

> [!todo] ➡️ Prochaine action
> Montrer ce tableau au prof la semaine du 23/11, surtout les lignes 🔁 (sujets présents dans plusieurs oraux).

> [!abstract] 📚 Points de cours à citer dans chaque oral
> → [[Points de cours à caser]]

Le Call Manager sert à **trois** oraux de 45 min, et l'oral **MCP** réutilise aussi son moteur de règles. Chaque oral a un angle différent (fiche officielle) :
- **Architecture logicielle (15/12)** : *pourquoi c'est construit comme ça*. Un problème d'archi, étude de cas, cours, + article de 2 pages.
- **Dev web et mobile (16/12)** : *ce que fait l'appli et ce qu'on a appris*. Les 4 questions (contacts, réunion, notification, blocage), expérience télécom, améliorations.
- **Langages à scripts (14/12)** : *la qualité du code Dart*. Bonnes pratiques, erreurs, vulnérabilités.
- **MCP (9/12)** : *le protocole MCP*. Le projet ne sert que d'exemple.

## Qui parle de quoi
⭐ = sujet principal de l'oral · 🔁 = sujet présent dans plusieurs oraux · — = pas abordé

| Sujet | MCP (9/12) | Langages à scripts (14/12) | Archi (15/12) | Dev web (16/12) |
|---|---|---|---|---|
| 🔁 Présentation du Call Manager | 1 phrase de contexte | 1 slide | 1 slide | 2-3 min |
| Démo de l'appli | — | courte, si utile | — | ⭐ 15-20 min, sur les 4 questions |
| 🔁 Schéma des briques | — | — | ⭐ détaillé | rappel en 1 slide |
| Style Sense-Compute-Control | — | — | ⭐ | — |
| Diagrammes de classes, composants, déploiement | — | — | ⭐ | — |
| Diagramme d'état d'un appel | — | — | ⭐ | — |
| 🔁 Problème d'archi (où placer la décision) | — | — | ⭐ sujet principal | cité en amélioration |
| 🔁 Parcours d'un appel (séquence) | — | — | cité | ⭐ avec le code |
| 🔁 Moteur de règles | réutilisé dans un serveur MCP | fragment de code analysé | brique « Compute », fonction pure | les règles en action (démo) |
| 🔁 SIP, Asterisk, codes, RTP | — | — | vus comme connecteurs | ⭐ expérience télécom |
| Code Dart en détail | code du serveur MCP | ⭐ | — | — |
| Erreurs, faiblesses, vulnérabilités | limites de MCP (pas du projet) | ⭐ | — | — |
| 🔁 Tests unitaires | — | bonne pratique, montrée | argument de testabilité | — |
| 🔁 Cloud Function | — | le code, si on en écrit une | ⭐ sa place dans l'archi | amélioration ou démo |
| 🔁 Améliorations futures | — | correctifs proposés | évolutions de l'archi | ⭐ améliorations de l'appli |
| Compétences acquises | — | — | — | ⭐ |
| Article de 2 pages | — | — | ⭐ | — |

## Les doublons : même sujet, angle différent
- **Présentation du Call Manager (4 oraux)** : inévitable, mais à garder **très court** partout sauf en Dev web. Réutiliser la même slide.
- **Moteur de règles (4 oraux)** : le risque de répétition le plus fort.
  - MCP : un exemple d'outil exposé à une IA.
  - Archi : une brique du style Sense-Compute-Control, et pourquoi elle est pure.
  - Dev web : ce qu'il décide, vu par l'utilisateur.
  - Langages à scripts : la qualité de son code.
  → Montrer le **code** seulement en Langages à scripts.
- **Cloud Function (3 oraux)** : décider **dans quel oral on la montre vraiment**. Proposition : expliquée en Archi, démontrée en Dev web si elle existe, et son code en Langages à scripts seulement si on en écrit une.
- **Schéma des briques** et **parcours d'un appel** : le schéma est détaillé en Archi et rappelé en Dev web ; la séquence est l'inverse (citée en Archi, détaillée en Dev web).
- **Problème d'archi / améliorations** : l'Archi explique *pourquoi* l'archi devrait évoluer, le Dev web liste *ce qu'on ajouterait* à l'appli. Attention à ne pas raconter deux fois l'histoire de la messagerie Asterisk à 10 s.
- **SIP, Asterisk** : en Archi, juste comme connecteurs (vocabulaire du cours) ; le détail télécom est pour le Dev web.
- **Tests unitaires** : en Archi, une phrase (« le moteur est testable sans serveur ») ; le code des tests en Langages à scripts.

## À proposer au prof
1. Sujet Archi : **« Où placer la logique de décision d'un appel : téléphone, serveur SIP ou cloud (Cloud Functions) ? »**, lu avec le style Sense-Compute-Control du cours. Détails : [[2026-12-15 Oral Architecture logicielle]].
2. Fragments Langages à scripts : moteur de règles, `SipServiceUa`, filtrage par numéro (usurpation), configuration (secrets). Détails : [[2026-12-14 Oral Langages à scripts]].
3. Où attend-il les Cloud Functions ?
4. Peut-on réutiliser le moteur de règles comme exemple MCP sans que ça fasse doublon avec les autres oraux ?
