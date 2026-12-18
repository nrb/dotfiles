# Work settings that I don't want to commit to public repos
if [ -f ${ZSHRC_DIR}/work_env.local.sh ]; then
  source ${ZSHRC_DIR}/work_env.local.sh
fi

# Openshift makefiles have issues with containers on arm64. Turn it off for now
export NO_DOCKER=1

# AI gateway stuff
export ANTHROPIC_API_KEY="$ENMAAS_KEY"
export CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1

alias claude='claude --settings ${HOME}/.claude/work-settings.json'

# Git identity stuff
# The .ssh/work.pub file is a public key matching a private one in
# BitWarden, just put here for quicker resolution.
# We do this in here rather than directly in git configuration because
# git configuration can only include things based on directory, and that
# doesn't work with shared things like the dotfiles.
export GIT_SSH_COMMAND="ssh -v -i ~/.ssh/work.pub -o IdentitiesOnly=yes"
