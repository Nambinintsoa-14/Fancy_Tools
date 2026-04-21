# Fancy Tools

Scripts Shell pour automatiser la configuration d'un environnement Git.

# Prérequis
- Ubuntu / Debian
- Git installé

# Installation
git clone https://github.com/Nambinintsoa-14/Fancy_Tools.git
cd fancy_tools
bash install.sh
source ~/.bashrc

# Commandes disponibles
- gss              → git status
- gpl              → git pull
- gpu              → git push
- gap              → git add .
- gco 'message'    → commit avec préfixe [branche] automatique
- updateFancyTools → met à jour les outils

# Exemple
gco 'ajout de la fonction'
→ git commit -m '[dev] ajout de la fonction'

# Structure
fancy_tools/
├── .aliases
├── fancy_functions.sh
├── install.sh
├── bin/
│   └── updateFancyTools
└── README.md
