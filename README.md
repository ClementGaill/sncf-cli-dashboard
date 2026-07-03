```markdown
# 🚄 SNCF CLI Dashboard

> **Un tableau de bord dans votre terminal pour monitorer votre trajet en TGV en temps réel, directement depuis le WiFi embarqué de la SNCF.**

```text
                                             __   __
                                             /'   `\
                                            Y.     .Y
 🚄 TRAIN 8702                    _______    \`. .'/
                   ,-------------'======="--""""-""""---.
             __,=+'-------------------------------------|p
          .-/__|_]_]  :"/:""""""""""""""""""""""""""""""|'
       ,-'__________[];/_;_____________________T G V____|
     ,".../_|___________________________________________|
    (_>        ,-------.                     ,-------.  |
     `-._____.'(_)`='(_)\_7___7___7___7__7_.'(_)`='(_)\_/

```

Ce projet est un script Bash modulaire qui interroge les API locales du portail WiFi de TGV Inoui (`wifi.sncf`) pour afficher une interface fluide, sans clignotement, avec des informations en direct sur votre voyage. (oui je suis un nerd)

---

## ✨ Fonctionnalités

* **Rendu "Dashboard" fluide** : Utilisation de l'Alternate Screen Buffer (`tput smcup`) pour une interface figée, propre, et sans glitch visuel.
* **Barre de progression temporelle** : Calcul dynamique de l'avancée du train basé sur l'heure système et les horaires de la SNCF (court-circuite les bugs fréquents du GPS matériel des trains).
* **Itinéraire dynamique** : Suivi en direct des gares passées, de la gare actuelle et des prochains arrêts.
* **Télémétrie en temps réel** :
* Vitesse instantanée (km/h) et altitude.
* Qualité du signal WiFi et nombre d'appareils connectés.
* État de la file d'attente au Bar SNCF.


* **Troncature intelligente** : Les noms de gares trop longs (ex: "Paris - Montparnasse...") s'adaptent à la largeur de votre terminal.

---

## 🛠 Prérequis

Ce script fonctionne sur n'importe quel système UNIX (Linux, macOS) disposant d'un terminal standard.

Vous devez avoir installé les paquets suivants :

* `bash` (version 4.0+)
* `curl` (pour les requêtes API)
* `jq` (pour le parsing JSON)

Sur macOS (via Homebrew) :

```bash
brew install curl jq

```

Sur Debian/Ubuntu :

```bash
sudo apt update && sudo apt install curl jq

```

---

## 🚀 Installation & Utilisation

1. **Clonez le dépôt** :

```bash
git clone [https://github.com/ClementGaill/sncf-cli-dashboard.git](https://github.com/ClementGaill/sncf-cli-dashboard.git)
cd sncf-cli-dashboard

```

2. **Rendez les scripts exécutables** (ou utilisez le script d'installation) :

```bash
chmod +x install.sh
./install.sh

```

*(Le script `install.sh` applique automatiquement les droits `+x` au binaire principal).*

3. **Lancez le dashboard** (Vous devez être connecté au WiFi du train) :

```bash
./bin/sncf

```

4. **Pour quitter** :
Appuyez simplement sur `CTRL+C`. Le terminal sera restauré dans son état normal.

---

## 🧠 Sous le capot (API SNCF)

Le dashboard consomme les endpoints locaux suivants, accessibles sans authentification via l'intranet du train :

* `GET /router/api/train/details` : Informations sur le trajet (numéro de train, horaires théoriques et réels des gares).
* `GET /router/api/train/gps` : Données de géolocalisation brute (vitesse, altitude, coordonnées).
* `GET /router/api/connection/statistics` : État du routeur 4G/5G du train.
* `GET /router/api/bar/attendance` : Statut de la voiture-bar.

**Note technique sur la progression :**
Les modules GPS des TGV ont tendance à geler en cours de route, bloquant ainsi la donnée `progressPercentage` native de l'API. Ce script implémente un moteur temporel robuste qui calcule votre position réelle en comparant votre horloge locale (`date +%s`) avec les timestamps des gares.

---

## 🤝 Contribution

Les pull requests sont les bienvenues ! Que ce soit pour ajouter le support de nouveaux trains (Intercités, Ouigo), créer une carte ASCII pour la position GPS réelle, ou optimiser l'affichage.

## 📝 Licence

Distribué sous la licence MIT. Voyez le fichier `LICENSE` pour plus d'informations.

```

```