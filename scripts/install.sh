#!/bin/bash

echo "==================================="
echo "=    Установка BSPWM окружения    ="
echo "==================================="

# Получаем путь к папке со скриптом
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(dirname "$SCRIPT_DIR")"

# Обновление системы
echo "Обновляем систему..."
sudo pacman -Syu --noconfirm

# Установка пакетов
if [ -f "$DOTFILES_DIR/packages/pacman-packages.txt" ]; then
    echo "Устанавливаем пакеты из официальных репозиториев..."
    sudo pacman -S --noconfirm --needed - < "$DOTFILES_DIR/packages/pacman-packages.txt"
fi

echo "Копируем конфиги..."
cp -r "$DORFILES_DIR/zsh/"* "$HOME/.config/"
cp -r "$DOTFILES_DIR/.config/"* "$HOME/.config/"

# 8. Делаем Zsh стандартной оболочкой
if [ "$SHELL" != "$(which zsh)" ]; then
    echo -e "${YELLOW}[WARNING]${NC} Zsh не является стандартной оболочкой."
    read -p "Сделать Zsh стандартной? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        chsh -s $(which zsh)
        echo -e "${GREEN}[OK]${NC} Стандартная оболочка изменена на Zsh"
    fi
fi

chmod +x "$HOME/.config/bspwm/bspwmrc"
chmod +x "$HOME/.config/polybar/launch.sh" 2>/dev/null || true

echo "Готово! Перезагрузи систему или запусти BSPWM вручную"
