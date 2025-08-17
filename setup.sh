# оновлення пакетів та системи

echo "Оновлюю систему та завантажую базові пакети..."
sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm --needed \
    git base-devel curl wget links \
    zsh tmux nano vim neovim flatpak \
    pipewire pipewire-pulse wireplumber
\
    networkmanager openssh

# увімкнення сервісів

sudo systemctl enable --now NetworkManager
sudo systemctl enable --now sshd
sudo systemctl enable pipewire-pulse

# встановлення paru

echo "Встановлення paru"
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si --noconfirm
cd ~

# встановвлення основного софту

echo "Ставлю увесь потрібний софт..."

sudo pacman -Sy steam
sudo pacman -S pycharm-community-edition vscode
sudo pacman -S gnome gnome-shell
sudo pacman -S virtualbox virtualbox-host-dkms linux-headers

 paru -S --noconfirm \
    qbittorrent discord gameconqueror \
    firefox spotify obs-studio telegram-desktop \
    neofetch fastfetch htop cava cmatrix pipes.sh nyancat \
    
flatpak install flathub  org.prismlauncher.PrismLauncher

# встановлення залежностей

echo "Встановлюю додаткові пакети..."

sudo pacman -S --noconfirm \
    ffmpeg mpv \
    zip unzip \
    gparted \
    gimp inkscape

# перезавантаження

echo "Все успішно було встановлено, перезавантажую систему через 5 секунд..."
sleep 5
reboot
