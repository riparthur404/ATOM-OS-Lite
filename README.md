# ATOM OS Lite

Système Debian Live personnalisé pour les petits PC Intel Atom et les machines à mémoire limitée.

> **Important :** le dépôt contient les sources et la configuration de construction, pas encore une ISO validée. La compilation doit réussir dans GitHub Actions avant qu'une ISO puisse être téléchargée. Teste toujours l'image en mode Live avant toute installation.

## Configuration
- Debian 13 (Trixie), architecture amd64.
- LXDE + LightDM, Firefox ESR et Synaptic.
- APT, paquets .deb, Flatpak, Git et GitHub CLI (gh).
- NetworkManager, Wi-Fi, Bluetooth (BlueZ/Blueman) et firmware courant Intel, Broadcom, Realtek, Atheros.
- PipeWire, ALSA, CUPS et pilotes d'impression USB/réseau.
- ZRAM, TLP, outils batterie/luminosité et services non essentiels limités.
- Discord Linux (si son paquet officiel reste compatible au moment du build), Telegram Desktop depuis les dépôts Debian, et raccourcis web GitHub/Discord/Telegram.
- Aucun démarrage automatique de Discord ou Telegram.

## Compilation depuis un iPhone
1. Ouvre l'onglet Actions du dépôt.
2. Sélectionne Build ATOM OS Lite ISO.
3. Appuie sur Run workflow, puis confirme.
4. Attends la fin du job. Si le job réussit, ouvre l'exécution et télécharge l'artefact ATOM-OS-Lite-ISO.
La compilation tourne sur une machine GitHub Actions, pas sur l'iPhone. Chaque artefact est conservé 7 jours.

## Test sur le Lenovo
1. Sauvegarde tes fichiers importants.
2. Démarre l'ISO en mode Live, sans installer.
3. Vérifie Wi-Fi, Bluetooth, son, pavé tactile, luminosité, veille, batterie et USB.
4. Lance sudo ./scripts/hardware-report.sh depuis le système installé ou adapte la commande si le script est copié ailleurs.
5. Vérifie le type de firmware UEFI. Certains PC Atom x5 ont un processeur 64 bits mais un firmware UEFI 32 bits ; cette image amd64 peut ne pas démarrer sur ce firmware.

## Mémoire et limites
- ZRAM compresse une partie de la RAM, mais ne remplace pas une mise à niveau mémoire.
- 1 Go de RAM reste très limité. Évite d'utiliser Firefox, Discord et Telegram simultanément.
- Le swapfile est facultatif : sudo ./scripts/enable-swapfile.sh 1G après installation.
- Le firmware exact du Wi-Fi et les périphériques doivent être confirmés avec le rapport matériel.
- L'image est amd64 ; elle n'est pas garantie compatible avec les firmwares UEFI IA32.
