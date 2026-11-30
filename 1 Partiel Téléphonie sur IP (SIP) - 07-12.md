---
tags: [evals, partiel, sip, resa1]
date_eval: 2026-12-07
title: "Partiel Téléphonie sur IP (SIP)"
date: 2026-12-07
allDay: false
startTime: "14:00"
endTime: "15:00"
nature: partiel
statut: "en cours"
avancement: 30
---
# Partiel Téléphonie sur IP (SIP) : lundi 7 décembre, 14h-15h

> [!todo] ➡️ Prochaine action
> Envoyer le cours de téléphonie sur IP pour vérifier le corrigé, puis refaire les 2 annales en 1 h (semaine du 30/11).

- **Module** : **Téléphonie sur IP (SIP)**, responsable **Charles Consel**. Sur les sujets d'examen : « RESA 1 » (2025), « RE 328 » (2024).
- **Format** : écrit, **1 h**, **support de cours autorisé, et on peut l'annoter** (confirmé par le prof le 25/11).
- **Annales** : décembre 2025 et janvier 2024 → `annales/` (photos).

> [!tip] Ce que disent les annales
> - Questions **courtes** (« une phrase », « deux phrases max »), 5 à 9 questions, 2 à 6 points chacune.
> - **Que du cours**, surtout des définitions et des « pourquoi ».
> - Cours autorisé → **pas besoin d'apprendre par cœur**, mais il faut **savoir où trouver** chaque notion vite. Préparer un **index** (notion → page du cours).
> - Il me manque le **cours de téléphonie sur IP** pour vérifier les réponses ci-dessous avec ses mots à lui.

## Thèmes qui reviennent
- **Téléphonie traditionnelle (plan de contrôle, TDM, commutation de circuits)**
  - 2025 : Q1, Q2
- **Modèle de SIP : client-serveur, ressemblance avec HTTP**
  - 2024 : Q1-Q4
- **Entités SIP : UA, registrar, proxy, location, redirect**
  - 2025 : Q3
  - 2024 : Q2, Q7
- **Philosophie « intelligence dans les terminaux »**
  - 2025 : Q4
- **Transport (UDP / TCP)**
  - 2024 : Q5
- **Mobilité, enregistrement, forking**
  - 2024 : Q6, Q7
- **QoS (SIP ne la contrôle pas)**
  - 2024 : Q8
- **En-têtes : Record-Route / Route, Via, CSeq, Call-ID**
  - 2025 : Q5
  - 2024 : Q9


## Annale décembre 2025 (corrigé proposé, à vérifier avec le cours)
1. **[2 pts] Définir :**
   - a. **Plan de contrôle** : la partie du réseau qui gère la **signalisation** (établir, maintenir, libérer les appels, router), séparée du plan qui transporte la voix (plan de données/usager). En téléphonie classique : SS7.
   - b. **TDM (multiplexage temporel)** : plusieurs communications partagent un même support en recevant chacune un **intervalle de temps fixe et périodique** (ex. une trame E1 = 32 intervalles de 64 kbit/s).
2. **[6 pts] Trois faiblesses de la commutation de circuits :**
   - Ressources **réservées pendant toute la communication**, même dans les silences → gaspillage, mal adapté au trafic de données qui arrive par rafales.
   - **Débit fixe** (64 kbit/s) inadapté aux usages à débit variable (données, vidéo).
   - **Temps d'établissement** avant de pouvoir échanger, et **fragilité** : une panne sur le chemin coupe le circuit (pas de reroutage à la volée).
   - *(Autre possible : intelligence au cœur du réseau → nouveaux services lents et coûteux à déployer.)*
3. **[6 pts] Rôle des serveurs** (le 4ᵉ type du cours est le **redirect server**) :
   - a. **Registrar** : reçoit les `REGISTER` des UA et enregistre le lien entre l'adresse SIP de l'utilisateur et l'adresse où il est joignable en ce moment.
   - b. **Proxy** : reçoit les requêtes et les **relaie** vers la destination à la place de l'UA (routage), en appliquant éventuellement des politiques (authentification, filtrage).
   - c. **Location server** : la base consultée par les proxies/redirect pour savoir **où joindre** un utilisateur ; elle est alimentée par le registrar.
4. **[3 pts] Faux.** Selon la philosophie de SIP, l'intelligence est **dans les terminaux** : les proxies routent avec les **en-têtes** (Request-URI, Via, Route) sans interpréter le corps ; le SDP est négocié **de bout en bout** entre les deux UA (offre/réponse).
5. **[4 pts] Rester dans le chemin de signalisation :**
   - a. Le proxy ajoute **`Record-Route`** (avec son adresse).
   - b. Dans les requêtes suivantes, l'UA met un en-tête **`Route`** (construit à partir des Record-Route) pour forcer le passage par ce proxy.

## Annale janvier 2024 (corrigé proposé, à vérifier avec le cours)
1. **[2 pts]** SIP repose sur le modèle **client-serveur** (requête / réponse).
2. **[2 pts]** Entités : **UAC** (client, émet la requête) et **UAS** (serveur, y répond). Scénario : le téléphone d'Alice (UAC) envoie un `INVITE` au téléphone de Bob (UAS), qui répond `180 Ringing` puis `200 OK` ; Alice confirme par `ACK`. *(Chaque téléphone contient les deux rôles.)*
3. **[2 pts]** À **HTTP** : messages en **texte**, même structure (ligne de requête avec méthode et URI, en-têtes, corps) et **codes de réponse** similaires (200, 404…).
4. **[2 pts]** Avantage : réutiliser les **outils, analyseurs et savoir-faire** du Web, messages **lisibles** (débogage facile), protocole **extensible** (nouveaux en-têtes), adresses sous forme d'**URI**.
5. **[2 pts]** **UDP** et **TCP**. UDP pour les messages courts (rapide, sans connexion, SIP gère lui-même les retransmissions) ; **TCP pour les gros messages** (qui dépassent la taille d'un paquet, ex. gros SDP) ou quand on veut la fiabilité du transport.
6. **[2 pts]** L'utilisateur est identifié par une **adresse SIP** (URI `sip:alice@domaine`) indépendante du terminal ; le **`REGISTER`** associe dynamiquement cette adresse à l'adresse IP du terminal utilisé à ce moment-là.
7. **[3 pts]** Le **registrar** ; l'endroit est désigné par une **adresse de contact** (en-tête `Contact`) liée à l'adresse SIP de l'utilisateur. Plusieurs enregistrements simultanés **ne sont pas une erreur** : le proxy fait du **forking** (essaie tous les contacts, en parallèle ou l'un après l'autre) ; le premier qui décroche gagne, les autres reçoivent un `CANCEL`.
8. **[2 pts]** **Non.** SIP ne fait que la **signalisation** : il établit la session et négocie les médias (via SDP) mais ne réserve pas de ressources réseau ; la QoS relève d'autres mécanismes (RSVP, DiffServ…).
9. **[3 pts]** Par les en-têtes : le paramètre **`branch` du `Via`** (identifiant de transaction) et le **`CSeq`** (numéro + méthode) relient une réponse à sa requête ; `Call-ID` + tags `From`/`To` identifient l'appel (le dialogue).

## Lien avec le projet (utile pour retenir)
- **Asterisk** joue registrar + location + proxy ; les comptes 400/500 font des `REGISTER`.
- Notre appli renvoie un **`302`** pour la messagerie et la redirection → c'est exactement le rôle d'un **redirect server**.
- Codes vus en vrai : `180`, `200`, `302`, `486`, `603`.

## Méthode
1. Récupérer le **cours de téléphonie sur IP** (me l'envoyer pour vérifier le corrigé avec ses mots).
2. **Annoter le cours** : un index en première page (notion → page), et les réponses des annales reportées en marge.
3. Refaire les 2 annales **sans regarder le corrigé**, en 1 h, avec le cours.
