# Киберпанк-промпт для zsh: неон на фиолетово-чёрном.
# циан #05d9e8, розовый #ff2a6d, фиолет #7700a3, жёлтый #fcee0a, неон-зелёный #00ff9f
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats '%F{#7700a3}[%F{#00ff9f}%b%F{#7700a3}]'

setopt PROMPT_SUBST

# ✗ перед рамкой, если предыдущая команда упала; git-ветка в зелёном неоне
PROMPT=$'%(?..%F{#ff2a6d}✗ %f)┌─[%F{#05d9e8}%n%f%F{#ff2a6d}@%f%F{#05d9e8}%m%f]─[%F{#fcee0a}%~%f]${vcs_info_msg_0_}
└─%F{#ff2a6d}▶%f '

RPROMPT='%F{#7700a3}%*%f'
