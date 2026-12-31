# Киберпанк-промпт для zsh: неон на фиолетово-чёрном.
# циан #05d9e8, розовый #ff2a6d, фиолет #7700a3, жёлтый #fcee0a,
# неон-зелёный #00ff9f, маджента #d300c7
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '%F{#fcee0a}±'
zstyle ':vcs_info:git:*' stagedstr '%F{#fcee0a}✚'
zstyle ':vcs_info:git:*' formats '%F{#7700a3}[%F{#00ff9f}%b%u%c%F{#7700a3}]'
zstyle ':vcs_info:git:*' actionformats '%F{#7700a3}[%F{#ff2a6d}%b%F{#fcee0a}|%a%F{#7700a3}]'

setopt PROMPT_SUBST

# Строка индикаторов перед рамкой:
#   ✗ код ошибки (розовый), &N фоновые задачи (жёлтый), Ⓟ virtualenv (маджента)
# Ветка git: зелёная, ± есть незакоммиченные изменения, ✚ есть staged
PROMPT=$'%(?..%F{#ff2a6d}✗ %? %f)%(1j.%F{#fcee0a}&%j %f.)%F{#d300c7}${VIRTUAL_ENV:+Ⓟ }%f┌─%F{#7700a3}─%f[%F{#05d9e8}%n%f%F{#ff2a6d}@%f%F{#d300c7}%m%f]%F{#7700a3}─%f[%F{#fcee0a}%~%f]${vcs_info_msg_0_}
└─%F{#ff2a6d}▶%f '

RPROMPT='%F{#7700a3}⎇%f %F{#05d9e8}%*%f'
