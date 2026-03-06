# Если ты перешёл с bash, возможно, тебе нужно изменить $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Путь к установке Oh My Zsh.
export ZSH="$HOME/.oh-my-zsh"

# Имя загружаемой темы --- если установить "random", то при каждой загрузке
# Oh My Zsh будет выбирать случайную тему. В этом случае,
# чтобы узнать, какая именно тема загрузилась, выполни: echo $RANDOM_THEME
# Смотри https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="agnoster"

# Список тем для случайного выбора
# Если установить эту переменную при ZSH_THEME=random, zsh будет выбирать
# тему из этого списка, а не из папки $ZSH/themes/
# Если оставить пустым, эта переменная не будет иметь эффекта.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Раскомментируй следующую строку, чтобы использовать регистрозависимое дополнение.
# CASE_SENSITIVE="true"

# Раскомментируй следующую строку, чтобы разрешить дополнение без учёта дефисов.
# Регистрозависимое дополнение должно быть отключено. _ и - будут взаимозаменяемы.
# HYPHEN_INSENSITIVE="true"

# Раскомментируй одну из следующих строк, чтобы изменить поведение автообновления
# zstyle ':omz:update' mode disabled  # отключить автоматические обновления
# zstyle ':omz:update' mode auto      # обновлять автоматически без запроса
# zstyle ':omz:update' mode reminder  # просто напоминать об обновлении

# Раскомментируй следующую строку, чтобы изменить частоту автообновления (в днях).
# zstyle ':omz:update' frequency 13

# Раскомментируй следующую строку, если при вставке URL или другого текста возникают проблемы.
# DISABLE_MAGIC_FUNCTIONS="true"

# Раскомментируй следующую строку, чтобы отключить цвета в ls.
# DISABLE_LS_COLORS="true"

# Раскомментируй следующую строку, чтобы отключить автоматическую установку заголовка терминала.
# DISABLE_AUTO_TITLE="true"

# Раскомментируй следующую строку, чтобы включить автокоррекцию команд.
# ENABLE_CORRECTION="true"

# Раскомментируй следующую строку, чтобы показывать красные точки во время ожидания дополнения.
# Можно также указать другую строку, которая будет показываться вместо красных точек.
# Например: COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Внимание: эта настройка может вызвать проблемы с многострочными промптами в zsh < 5.7.1
# COMPLETION_WAITING_DOTS="true"

# Раскомментируй следующую строку, если хочешь отключить отметку неотслеживаемых файлов
# в VCS как "грязных". Это делает проверку статуса репозитория для больших репозиториев
# намного, намного быстрее.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Раскомментируй следующую строку, если хочешь изменить формат времени выполнения команды,
# показываемый в выводе истории команд.
# Можно выбрать один из трёх форматов:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# или установить свой формат, используя спецификаторы функции strftime,
# смотри 'man strftime' для подробностей.
# HIST_STAMPS="mm/dd/yyyy"

# Хочешь использовать другую пользовательскую папку вместо $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Какие плагины загружать?
# Стандартные плагины можно найти в $ZSH/plugins/
# Пользовательские плагины можно добавить в $ZSH_CUSTOM/plugins/
# Пример формата: plugins=(rails git textmate ruby lighthouse)
# Добавляй с умом, так как слишком много плагинов замедляет запуск оболочки.
plugins=(
	git
	archlinux
	systemd
	sudo
	history
)

source $ZSH/oh-my-zsh.sh

# Настройки пользователя

# export MANPATH="/usr/local/man:$MANPATH"

# Возможно, тебе нужно вручную установить языковые переменные окружения
# export LANG=en_US.UTF-8

# Предпочитаемый редактор для локальных и удалённых сессий
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Флаги компиляции
# export ARCHFLAGS="-arch $(uname -m)"

# Установи личные алиасы, переопределяющие те, что предоставляют библиотеки Oh My Zsh,
# плагины и темы. Алиасы можно размещать здесь, хотя пользователям Oh My Zsh
# рекомендуется определять алиасы в файле верхнего уровня в папке $ZSH_CUSTOM,
# с расширением .zsh. Примеры:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# Для просмотра полного списка активных алиасов выполни `alias`.
#
# Примеры алиасов
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
