sudo dpkg -i cursor_1.7.17_amd64.deb 
sudo dpkg -i dbeaver-ce_25.2.1_amd64.deb 
sudo dpkg -i google-chrome-stable_current_amd64.deb 
sudo dpkg -i Insomnia.Core-11.6.1.deb 
sudo apt update
sudo apt install -y curl gnupg
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://downloads.cursor.com/keys/anysphere.asc | sudo gpg --dearmor | sudo tee /etc/apt/keyrings/cursor.gpg >/dev/null
sudo chmod 644 /etc/apt/keyrings/cursor.gpg
sudo nano /etc/apt/sources.list.d/cursor.list
sudo apt install git
cp ~/.bashrc ~/.bashrc.backup
cp ~/.bash_profile ~/.bash_profile.backup 2>/dev/null
cp ~/.profile ~/.profile.backup 2>/dev/null
sudo apt update
sudo apt install zsh -y
zsh --version
chsh -s $(which zsh)
exec zsh
gsettings set org.gnome.desktop.default-applications.terminal exec /usr/bin/zsh
gsettings set org.gnome.desktop.default-applications.terminal exec-arg "-x"
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions\
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting\
source ~/.zshrc
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
export NVM_DIR="$HOME/.nvm"\
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
nvm install 20
npm install -g pnpm@latest-10
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do sudo apt-get remove $pkg; done
sudo apt-get update\
sudo apt-get install ca-certificates curl\
sudo install -m 0755 -d /etc/apt/keyrings\
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc\
sudo chmod a+r /etc/apt/keyrings/docker.asc\
\
echo \\
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \\
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \\
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null\
sudo apt-get update
sudo usermod -s /usr/bin/zsh $(whoami)
sudo chsh -s $(which zsh)
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin
sudo usermod -aG docker $(whoami)
sudo reboot
