#!/bin/bash
echo ">>> OVERLORD OVERSEER: INITIALIZING..."

# 1. Update System & Install Tools
pkg update -y && pkg upgrade -y
pkg install python git openssh python-pip -y

# 2. Setup Safe Directory (Internal Storage)
cd $HOME
if [ -d "Overlord.OS_LIVE" ]; then
    echo ">>> Cleaning old installation..."
    rm -rf Overlord.OS_LIVE
fi

# 3. Clone Repository
echo ">>> Cloning HIVE from GitHub..."
git clone git@github.com:JessThaMess/Heretic-Scout.git Overlord.OS_LIVE

# 4. Enter & Install
cd Overlord.OS_LIVE
echo ">>> Installing Dependencies..."
pip install -r requirements.txt

# 5. Launch
echo ">>> LAUNCHING SCOUT DRONE..."
python overlord_ui_flask_app.py
