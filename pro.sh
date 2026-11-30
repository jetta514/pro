#!/bin/bash

#  ╔═════════════╗
#  ║ nw   n   ne ║
#  ║  w   c   e  ║
#  ║ nw   s   se ║
#  ╚═════════════╝

# =========================
# Коды цвета текста
# =========================
BLACK="$(printf '\033[38;5;0m')"
RED="$(printf '\033[38;5;1m')"
GREEN="$(printf '\033[38;5;2m')"
YELLOW="$(printf '\033[38;5;3m')"
BLUE="$(printf '\033[38;5;4m')"
PURPLE="$(printf '\033[38;5;5m')"
CYAN="$(printf '\033[38;5;6m')"
WHITE="$(printf '\033[38;5;7m')"

# =========================
# Коды цвета фона
# =========================
REDB="$(printf '\033[48;5;1m')"
GREENB="$(printf '\033[48;5;2m')"
YELLOWB="$(printf '\033[48;5;3m')"
BLUEB="$(printf '\033[48;5;4m')"
PURPLEB="$(printf '\033[48;5;5m')"
CYANB="$(printf '\033[48;5;6m')"
WHITEB="$(printf '\033[48;5;7m')"

# =========================
# Код сброса сцвета
# =========================
RESET="$(printf '\033[0m')"

termux_add() {
	file_test="$HOME/.test/termux_add"
	if [ -f "$file_test" ]; then
		clear
		center_text " Начальная настройка Termux уже выполнена "
		sleep 2
	else
		clear
		center_text "Первичная настройка Termux"
		cat > $HOME/.termux/termux.properties << 'EOF'
allow-external-apps = true
disable-terminal-session-change-toast = true
soft-keyboard-toggle-behaviour = enable
# fullscreen = true
terminal-cursor-blink-rate = 400
terminal-cursor-style = bar
shortcut.create-session = ctrl + 3
shortcut.next-session = ctrl + 2
shortcut.previous-session = ctrl + 1
terminal-onclick-url-open=true
extra-keys-text-all-caps = false
EOF
		clear
		printf '' > ../usr/etc/motd
		termux-change-repo
		sleep 1
		termux-setup-storage
		clear
		center_text " Первичная настройка Termux завершена"
		sleep 1
		clear
 		center_text "Обновление Termux"
		sleep 1
		clear
		pkg  upgrade -y -o Dpkg::Options::="--force-confold"
		sleep 1
		clear
		center_text "Обновление Termux завершено"
		sleep 1
		clear
		center_text "Установка важных утилит"
		sleep 1
		clear
		pkg install root-repo x11-repo ncurses-utils termux-api git which nano wget curl python p7zip perl tmux xmlstarlet -y
		git clone https://github.com/jetta514/VdK.git
		mkdir -p  $HOME/.test
		touch $HOME/.test/termux_add
		clear
		center_text "Установка важных утилит завершено"
		sleep 2
		clear
	fi
}

# Функция центровки текста
center_text() {

	# 1. Записываем входные данные
	local text="$1"
	# local color_code="${2:-}" # Если цвет не передан, будет пустая строка
	local color_code="${GREEN}"

	# 2. Определяем ширину терминала
	# tput cols — более надежный способ получить текущую ширину
	local terminal_width=$(tput cols 2>/dev/null || echo ${COLUMNS:-80})

	# 3. Считаем чистую длину текста (без учета цветовых). Это важно, если ты захочешь передать уже раскрашенную строку
	local clean_text=$(echo -e "$text" | sed 's/\x1b\[[0-9;]*m//g')
	local text_length=${#clean_text}

	# 4. Вычисляем отступ
	local padding=$(((terminal_width - text_length) / 2 ))

	# Проверка: если текст длиннее терминала, ставим отступ 0
	if (( padding < 0 )); then padding=0; fi

	# 5.
	# Вывод
	if [[ -n "$color_code" ]]; then
		# Печатаем пробелы, затем цвет, затем текст и сброс цвета
		printf '%*s' "$padding" ''
		echo -e "${color_code}${text}${RESET}"
	else
		printf '%*s%s\n' "$padding" '' "$text"
	fi
	echo ""  # Переход на новую строку в конце

}

font_add() {
	file_test="$HOME/.test/font_add"
  if [ -f "$file_test" ]; then
	  clear
    center_text " Установка шрифта уже выполнена "
    sleep 2
  else
  	clear
	  center_text "Установка шрифта"
	  sleep 2
	  clear

	  # Автоматическая установка готового шрифта
	  mkdir -p ~/.termux
	  wget https://github.com/romkatv/powerlevel10k-media/releases/download/v2.3.3/meslo-lgs-nf.tar.gz
	  mkdir -p ~/fonts/
	  tar -xzvf meslo-lgs-nf.tar.gz -C ~/fonts/
	  cp  ~/fonts/'MesloLGS NF Bold.ttf' ~/.termux/font.ttf
	  rm -rf ~/fonts meslo-lgs-nf.tar.gz
	  termux-reload-settings
	  clear
    center_text "Установка шрифта завешено"
    sleep 2
	  clear
    mkdir -p  $HOME/.test
    touch $HOME/.test/font_add
  fi

}

# Установка Daijin (аналог proot-distro)
daijin_add() {
  file_test="$HOME/.test/daijin_add"
  if [ -f "$file_test" ]; then
    clear
    center_text " Установка Daijin уже выполнена "
    sleep 2
  else
    clear
    center_text "Установка Daijin"
    sleep 2
    clear
    pkg install jq coreutils file proot tar xz-utils gzip -y
	  git clone https://github.com/RuriOSS/daijin.git && cd daijin
	  sed -i '/pkg install/s/$/ -y/' ~/daijin/build.sh && ./build.sh
    arch="$(dpkg --print-architecture)"
	  sleep 3
	  clear
	  sleep 3
	  dpkg -i daijin-${arch}.deb
	  clear
	  center_text "Daijin установлен"
	  sleep 2
    clear
    rm -rf $HOME/daijin
    mkdir -p  $HOME/.test
    touch $HOME/.test/daijin_add
  fi

}

# Настройка nano путем редактир. файла .nanorc
nano_add() {
  file_test="$HOME/.test/nano_add"
   if [ -f "$file_test" ]; then
    clear
    center_text " Nano уже настроен "
    sleep 2
  else
    clear
	  center_text "Настройка NANO"
	  sleep 2
	  clear
	  # mkdir -p ~/.back
	  cat > $HOME/.nanorc << 'EOF'
set linenumbers  # отображение номеров строк слева от текста.
set tabsize 2  # установить размер табуляции в 2 пробела.
# set autoindent  # автоматический перенос отступа: при переходе на новую строку редактор скопирует отступ предыдущей строки.
#set tabstospaces  # заменять символы табуляции на пробелы (рекомендуется для единообразия кода).
#set fill 80  # задать максимальную длину строки в 80 символов; редактор может автоматически переносить длинные строки.
# set breaklonglines  # принудительный перенос длинных строк.
set positionlog  # сохранять позицию курсора (строка, столбец) при закрытии файла, чтобы при повторном открытии редактор открывал его на той же строке.
set historylog  # вести журнал действий (например, команд или изменений), чтобы можно было вернуться к предыдущим состояниям.
#set boldtext  # включить жирный шрифт для элементов интерфейса (например, заголовков или ключевых слов).
set indicator  # отображать индикаторы состояния (например, режим редактирования, кодировку файла).
set minibar  # включить мини‑панель (миниатюрную строку с подсказками или кнопками).
#set softwrap  # включить мягкий перенос строк: длинные строки визуально переносятся на следующую строку без добавления символа переноса в текст.
set trimblanks  # удалять пробелы в конце строк при сохранении файла.
set titlecolor bold,yellow,blue  # настроить цвет заголовка окна: жирный текст жёлтого цвета на синем фоне.
set promptcolor lightwhite,grey
set statuscolor bold,white,green
set errorcolor bold,white,red
set spotlightcolor black,lightyellow
set selectedcolor lightwhite,magenta
set stripecolor #444
set scrollercolor cyan
set numbercolor cyan
set keycolor cyan
set functioncolor green
set smarthome
# set backup
# set backupdir "~/.back"
#set bookstyle
# set preserve
bind M-* "{execute}|| printf "\033]52;c;%s\007" "$(base64 | tr -d '\n')" {enter}{undo}" main
EOF
	  clear
	  center_text "Настройка NANO завершена"
	  sleep 2
	  clear
    mkdir -p $HOME/.test
    touch $HOME/.test/nano_add
  fi
}

zsh_add() {
	file_test="$HOME/.test/zsh_add"
  if [ -f "$file_test" ]; then
		clear
		center_text " ZSH уже установлен "
		sleep 2
  else
		clear
		center_text "Установка ZSH"
		sleep 2
		clear
		pkg install curl zsh git python eza bat -y
		git clone https://github.com/ohmyzsh/ohmyzsh.git && cd ~/ohmyzsh/tools
		echo "y" | sh install.sh
		cp ~/.oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc
		sed -i 's|ZSH_THEME="robbyrussell"|ZSH_THEME="powerlevel10k/powerlevel10k"|g' ~/.zshrc
		git clone https://github.com/romkatv/powerlevel10k.git $HOME/.oh-my-zsh/custom/themes/powerlevel10k

		# Установка подсветки синтаксиса Oh My Zsh
		git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.zsh-syntax-highlighting" --depth 1
		echo "source $HOME/.zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> "$HOME/.zshrc"

		# Плагин автодополнения для Oh My Zsh
		git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
		sed -i 's/plugins=(git)/plugins=(git zsh-autosuggestions)/g' ~/.zshrc
		echo "
alias up='pkg update && pkg upgrade -y && clear'
alias ls='eza --icons auto'
alias ll='eza -l --icons auto'
alias cat='bat --style=plain'
alias q='exit'
alias h='cd ~/'
alias ..='cd ../'
alias c='clear'
alias rc='nano ~/.zshrc'
alias lm='ls -A'
alias os='daijin'
alias pri='proot-distro install '
alias prl='proot-distro login '
alias prr='proot-distro rename '
alias pr='proot-distro'
alias pro='nano /sdcard/newnew/pro.sh'
alias prod='cd /sdcard/newnew'
alias .pro='bash /sdcard/newnew/pro.sh'" >> ~/.zshrc

		rm -rf $HOME/ohmyzsh
		echo "zsh" | chsh
		clear
		center_text "ZSH установлен"
		sleep 2
		clear
		mkdir -p $HOME/.test
    touch $HOME/.test/zsh_add
  fi
}

fish_add() {
	file_test="$HOME/.test/fish_add"
	if [ -f "$file_test" ]; then
		clear
		center_text " Fish уже установлен "
		sleep 2
  else
		clear
		center_text "Установка Fish"
		sleep 2
		clear
		pkg install curl fish git python eza bat -y
		echo "fish" | chsh
		curl	https://raw.githubusercontent.com/oh-my-fish/oh-my-fish/master/bin/install | fish
		sleep 2
		bash -c 'fish -c "omf update"'
		bash -c 'fish -c "omf install agnoster"'
		bash -c 'fish -c "set -U fish_greeting ''"'


		mkdir -p "$HOME/.config/fish/functions"

		cat > "$HOME/.config/fish/functions/s-start.fish" << 'EOF'
function s-start
	clear && echo -e "\033[38;5;2mВход в виртуальное пространство\033[0m" && sleep 1
	source $HOME/.venv/bin/activate.fish
	echo -e "\033[38;5;2mУспешный вход\033[0m" && sleep 1 && echo -e "\033[38;5;2mЗапуск сервера\033[0m"
	nohup python $HOME/server/app.py > $HOME/server/app.log 2>&1 &
	clear && echo -e "\033[38;5;2mСервер успешно запущен\033[0m" && sleep 1 && echo -e "\033[38;5;2mВыход из виртуального пространства\033[0m"
	deactivate
	sleep 1
	clear
	echo -e "\033[38;5;2mГотово.\033[0m"
end
EOF

	cat > "$HOME/.config/fish/functions/s-log.fish" << 'EOF'
function s-log
	tail -f $HOME/server/app.log
end
EOF

	cat > "$HOME/.config/fish/functions/s-stop.fish" << 'EOF'
function s-stop
	pkill -g \$(pgrep python)
end
EOF

	cat >> $HOME/.config/fish/config.fish << 'EOF'
clear
echo -e "\033[38;5;6ms-start \033[38;5;2m- запуск сервера\033[0m"
echo -e "\033[38;5;6ms-log \033[38;5;2m- логи сервера\033[0m"
echo -e "\033[38;5;6ms-stop \033[38;5;2m- остановка сервера\033[0m"
EOF


		# Добавление иконок
		mkdir -p $HOME/.config/fish
		cat > $HOME/.config/fish/symbols.fish << 'EOF'
# Статус и операции
set -gx ICON_SUCCESS \u2714    # ✔
set -gx ICON_ERROR   \u2718    # ✘
set -gx ICON_WARN    \u26a0    # ⚠
set -gx ICON_INFO    \u2139    # ℹ
set -gx ICON_LOAD    \uf01e    #  (Refresh)

# Навигация
set -gx ICON_ARROW   \u279c    # ➜
set -gx ICON_FOLDER  \uf413    # 
set -gx ICON_FILE    \uf15c    # 
set -gx ICON_LOCK    \uf023    # 

# Система и железо
set -gx ICON_CPU     \uf4bc    # 
set -gx ICON_RAM     \ufb19    # ﬙
set -gx ICON_SERVER  \uf233    # 

# Git
set -gx ICON_BRANCH  \ue0a0    # 
set -gx ICON_PULL    \uf418    # 
set -gx ICON_PUSH    \uf419    # 
EOF


# Конфиг файл fish
		mkdir -p $HOME/.config/fish
		cat >> $HOME/.config/fish/config.fish << 'EOF'
# Алиасы
alias up='pkg update && pkg upgrade -y && clear'
alias ls='eza --icons auto'
alias ll='eza -l --icons auto'
alias cat='bat --style=plain'
alias q='exit'
alias b='cd ..'
alias h='cd ~/'
alias ..='cd ../'
alias c='clear'
alias k='pkill "termux"'
alias rc='nano ~/.config/fish/config.fish'
alias .rc='cd ~/.config/fish'
alias lm='ls -A'
alias os='daijin'
alias pri='proot-distro install '
alias prl='proot-distro login '
alias prr='proot-distro rename '
alias pr='proot-distro'
alias pro='nano /sdcard/newnew/pro.sh'
alias .pro='bash /sdcard/newnew/pro.sh'
alias ups='source ~/.config/fish/config.fish'

# Подключение файла с символами
if test -f ~/.config/fish/symbols.fish
	source ~/.config/fish/symbols.fish
end
EOF


		clear
		center_text "Fish установлен"
		sleep 2
		clear
		mkdir -p $HOME/.test
		touch $HOME/.test/fish_add
	fi
}

# Установка PROOT-DISTRO
proot_add() {
  file_test="$HOME/.test/proot_add"
  if [ -f "$file_test" ]; then
    clear
    center_text "Установка Proot-Distro уже выполнена"
    sleep 2
  else
    clear
    center_text "Установка Proot-Distro"
	  sleep 2
	  clear
    pkg install proot python -y
		pip install proot-distro

cat > $HOME/prt << 'EOF'
#!/bin/bash

read -p "Укажи название образа: " choice
proot-distro install termux/termux-docker:aarch64 --name $choice
ln -s /data/data/com.termux/files/usr/var/lib/proot-distro/containers/$choice/rootfs/data/data/com.termux/files/home ~/$choice
proot-distro login $choice -- bash -c "termux-change-repo"
sleep 1
proot-distro login $choice -- bash -c "pkg update -y && pkg upgrade -y -o Dpkg::Options::='--force-confold'"
sleep 1
proot-distro login $choice -- bash -c "pkg install which nano fish python git curl wget p7zip -y && echo 'fish' | chsh && fish"
sleep 1
proot-distro login $choice -d -- fish -c "ls"
sleep 4
proot-distro login $choice -- bash -c "git clone https://github.com/jetta514/VdK.git"
sleep 1
proot-distro login $choice -- bash -c "cd VdK && chmod +x install && ./install"
termux-vibrate
echo "ok"
sleep 2
path_dir="$HOME/$choice/.config/fish"
mkdir -p "$path_dir"
echo "clear
echo '$choice'" >> $path_dir/config.fish
cp /sdcard/newnew/pro.sh ~/$choice
proot-distro login $choice
EOF
    chmod +x $HOME/prt
    mv $HOME/prt $PATH
    clear
	  center_text "Proot-Distro установлен"
	  sleep 2
    mkdir -p $HOME/.test
    touch $HOME/.test/proot_add
  fi
  
}

# Установка Udocker
udocker_add() {
  clear
  file_test="$HOME/.test/udocker_add"
  if [ -f "$file_test" ]; then
    center_text "Установка Udocker уже выполнена"
    sleep 2
  else
    center_text "Установка Udocker"
	  sleep 2
	  clear
    pkg install udocker -y
	  udocker install
    clear
	  center_text "Udocker установлен"
	  sleep 2
    mkdir -p $HOME/.test
    touch $HOME/.test/udocker_add
  fi

}

# Установка NODEJS
node_add() {
  clear
  file_test="$HOME/.test/node_add"
  if [ -f "$file_test" ]; then
    center_text "Установка Nodejs уже выполнена"
    sleep 2
  else
    center_text "Установка Nodejs"
	  sleep 2
	  clear
    pkg install nodejs -y
    clear
	  center_text "Nodejs установлен"
	  sleep 2
    mkdir -p $HOME/.test
    touch $HOME/.test/node_add
  fi

}

all_add() {
	termux_add
	nano_add
	font_add

	proot_add
	udocker_add
	node_add
	daijin_add

	fish_add
	zsh_add

	clear
	center_text "ГОТОВО: Все компоненты установлены"
	sleep 2
}

app_menu() {
  while true;do
    # Список элементов для проверки
    lists=("proot" "udocker" "node" "daijin")
    num=1
    for list in "${lists[@]}"; do

      file="${list}_add"
      file_test="$HOME/.test/$file"

      if [ -f "$file_test" ]; then
        declare "status_${list}"="${CYANB}${PURPLE}[${GREEN}✔${PURPLE}]${RESET}"
      else
        declare "status_${list}"="[$num]"
      fi
      num=$((num+1))
    done

    clear
    echo -e "${CYAN}"
    center_text  "===================================="
    center_text "УСТАНОВКА ДОПОЛНИТЕЛЬНЫХ УТИЛИТ"
    center_text  "===================================="
    echo -e "${RESET}"

		echo -e "     ${YELLOW}${status_proot}${RESET} ${GREENB}${BLACK}Proot-Distro${RESET}"
		echo -e "     ${YELLOW}${status_udocker}${RESET} ${GREENB}${BLACK}Udocker${RESET}"
		echo -e "     ${YELLOW}${status_node}${RESET} ${GREENB}${BLACK}Nodejs${RESET}"
		echo -e "     ${YELLOW}${status_daijin}${RESET} ${GREENB}${BLACK}Daijin${RESET}"
		echo -e "     ${YELLOW}[5]${RESET} ${GREENB}${BLACK}Установить все${RESET}"
		echo -e "     ${YELLOW}[0]${RESET} ${RED}Назад${RESET}"
    echo ""

		read -p "$(echo -e ${SIREN}"  Выберите пункт меню (0-5): "${RESET})" choice

		case $choice in
		1) proot_add ;;
      2) udocker_add ;;
      3) node_add ;;
      4) daijin_add ;;
      5) proot_add; udocker_add; node_add; daijin_add ;;
			0) grand_menu ;;
			*) echo -e "${RED}Неверный ввод, попробуйте снова.${RESET}"; sleep 1 ;;
		esac
	done

}
# --- Интерактивное меню --- 
grand_menu() {
	while true; do
		clear
		echo -e "${CYAN}"
		center_text "===================================="
		center_text " TERMUX SETUP SCRIPT "
		center_text "===================================="
		echo -e "${RESET}"

		echo -e "     ${YELLOW}[${CYAN}1${YELLOW}]${RESET} ${GREENB}${BLACK}Первичная настройка Termux${RESET}"
		echo -e "     ${YELLOW}[${CYAN}2${YELLOW}]${RESET} ${GREENB}${BLACK}Установка SHELL${RESET}"
		echo -e "     ${YELLOW}[${CYAN}3${YELLOW}]${RESET} ${GREENB}${BLACK}Установка Разных утилит${RESET}"
		echo -e "     ${YELLOW}[${CYAN}4${YELLOW}]${RESET} ${GREENB}${BLACK}Установить всё сразу${RESET}"
		echo -e "     ${YELLOW}[${CYAN}0${YELLOW}]${RESET} ${RED}Выход${RESET}"
		echo ""

		read -p "$(echo -e ${SIREN}"  Выберите пункт меню (0-4): "${RESET})" choice

		case $choice in
		1) termux_menu ;;
      2) shell_menu ;;
      3) app_menu ;;
      4) all_add ;;
		0) clear; center_text "Выход..."; exit 0 ;;
			*) echo -e "${RED}Неверный ввод, попробуйте снова.${RESET}"; sleep 1 ;;
		esac
	done
}

# --- Интерактивное меню ---
termux_menu() {
	while true; do
    # Список элементов для проверки
    lists=("termux" "nano" "font")
    num=1
    for list in "${lists[@]}"; do

      file="${list}_add"
      file_test="$HOME/.test/$file"

      if [ -f "$file_test" ]; then
        declare "status_${list}"="${CYANB}${PURPLE}[${GREEN}✔${PURPLE}]${RESET}"
      else
        declare "status_${list}"="[$num]"
      fi
      num=$((num+1))
    done

		clear
		echo -e "${CYAN}"
		center_text "===================================="
		center_text " Первичная настройка Termux "
		center_text "===================================="
		echo -e "${RESET}"

		echo -e "     ${YELLOW}${status_termux}${RESET} ${GREENB}${BLACK}Обновление Termux${RESET}"
		echo -e "     ${YELLOW}${status_nano}${RESET} ${GREENB}${BLACK}Настройка Nano${RESET}"
		echo -e "     ${YELLOW}${status_font}${RESET} ${GREENB}${BLACK}Установка шрифта${RESET}"
		echo -e "     ${YELLOW}[4]${RESET} ${GREENB}${BLACK}Установить все${RESET}"
		echo -e "     ${YELLOW}[0]${RESET} ${RED}Назад${RESET}"
		echo ""

		read -p "$(echo -e ${SIREN}"  Выберите пункт меню (0-4): "${RESET})" choice

		case $choice in
			1) termux_add ;;
			2) nano_add ;;
			3) font_add ;;
			4) termux_add; nano_add; font_add ;;
			0) grand_menu ;;
			*) echo -e "${RED}Неверный ввод, попробуйте снова.${RESET}"; sleep 1 ;;
		esac
	done
}

shell_menu() {
	while true; do
    # Список элементов для проверки
    lists=("fish" "zsh")
    num=1
    for list in "${lists[@]}"; do

      file="${list}_add"
      file_test="$HOME/.test/$file"

      if [ -f "$file_test" ]; then
        declare "status_${list}"="${CYANB}${PURPLE}[${GREEN}✔${PURPLE}]${RESET}"
      else
        declare "status_${list}"="[$num]"
      fi
      num=$((num+1))
    done

		clear
		echo -e "${CYAN}"
		center_text "===================================="
		center_text " Установка SHELL "
		center_text "===================================="
		echo -e "${RESET}"

		echo -e "     ${YELLOW}${status_fish}${RESET} ${GREENB}${BLACK}Установка FISH${RESET}"
		echo -e "     ${YELLOW}${status_zsh}${RESET} ${GREENB}${BLACK}Установка ZSH${RESET}"
		echo -e "     ${YELLOW}[3]${RESET} ${GREENB}${BLACK}Установить все${RESET}"
		echo -e "     ${YELLOW}[0]${RESET} ${RED}Назад${RESET}"
		echo ""

		read -p "$(echo -e ${SIREN}"  Выберите пункт меню (0-3): "${RESET})" choice

		case $choice in
			1) fish_add ;;
      2) zsh_add ;;
      3) fish_add; zsh_add ;;
			0) grand_menu ;;
			*) echo -e "${RED}Неверный ввод, попробуйте снова.${RESET}"; sleep 1 ;;
		esac
	done
}
# Запуск меню при старте скрипта
grand_menu

#echo "no" | curl -fsSL "https://github.com/gpakosz/.tmux/raw/refs/heads/master/install.sh#$(date +%s)" | bash
