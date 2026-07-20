# Ported from oh-my-zsh's npm plugin (zinit snippet OMZP::npm).
# The F2-F2 install/uninstall command-line toggle widget wasn't ported
# (zle/bindkey specific, no fish equivalent).

alias npmg 'npm i -g'
alias npmS 'npm i -S'
alias npmD 'npm i -D'
alias npmF 'npm i -f'
alias npmE 'set -gx PATH (npm bin) $PATH'
alias npmO 'npm outdated'
alias npmU 'npm update'
alias npmV 'npm -v'
alias npmL 'npm list'
alias npmL0 'npm ls --depth=0'
alias npmst 'npm start'
alias npmt 'npm test'
alias npmR 'npm run'
alias npmP 'npm publish'
alias npmI 'npm init'
alias npmi 'npm info'
alias npmSe 'npm search'
alias npmrd 'npm run dev'
alias npmrb 'npm run build'
