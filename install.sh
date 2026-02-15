#!/bin/bash

# --- NEON COLORS ---
G='\033[0;32m'
C='\033[0;36m'
R='\033[0;31m'
W='\033[0m'

echo -e "${C}[*] INITIALIZING CAMJACK DEPLOYMENT...${W}"

# 1. Detect OS & Install System Dependencies (PHP + Python3)
if [ -f /usr/bin/apt ]; then
    sudo apt update && sudo apt install -y php-cli python3 python3-venv ssh
elif [ -f /usr/bin/pacman ]; then
    sudo pacman -Sy --noconfirm php python openssh
else
    echo -e "${R}[!] Package manager not supported. Install PHP and SSH manually.${W}"
fi

# 2. Create the Vault (Storage for captures)
if [ ! -d "web/images" ]; then
    echo -e "${C}[*] Creating secure dropzone...${W}"
    mkdir -p web/images
    chmod 775 web/images
    touch web/images/index.php # Anti-Directory Listing
fi

# 3. Setup Python Virtual Environment (The Clean Way)
echo -e "${C}[*] Setting up isolated Python environment...${W}"
python3 -m venv venv
source venv/bin/activate

# 4. Install Python Deps
if [ -f "requirements.txt" ]; then
    pip install --upgrade pip
    pip install -r requirements.txt
else
    echo -e "${R}[!] requirements.txt not found. Skipping pip install.${W}"
fi

# 5. Final Permissions
chmod +x camjack.py

echo -e "${G}[+] DEPLOYMENT COMPLETE.${W}"
echo -e "${C}[>] To start the tool, run: ${G}source venv/bin/activate && python3 camjack.py${W}"