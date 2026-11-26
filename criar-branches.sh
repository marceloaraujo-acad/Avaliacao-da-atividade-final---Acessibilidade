#!/usr/bin/env bash
# Recria, em cadeia, as branches do projeto Harmonia a partir da sua branch `correcao`.
#
# Como usar (Git Bash no Windows, macOS ou Linux):
#   1. Entre na pasta do seu fork:   cd acessibilidade-unidade3-atividade
#   2. Rode o script de onde ele estiver:   bash /caminho/harmonia-projeto/criar-branches.sh
#
# O script não faz push. No fim ele imprime os comandos para você enviar ao GitHub.
set -euo pipefail

AQUI="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ETAPAS="$AQUI/etapas"

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "Erro: rode este script dentro do seu fork (pasta com .git)."; exit 1; }
cd "$(git rev-parse --show-toplevel)"

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Erro: há alterações não commitadas. Faça commit ou stash e rode de novo."; exit 1
fi
git show-ref --verify --quiet refs/heads/correcao || { echo "Erro: a branch 'correcao' não existe neste repositório."; exit 1; }
[ -d "$ETAPAS" ] || { echo "Erro: pasta 'etapas' não encontrada ao lado do script ($ETAPAS)."; exit 1; }

for b in skip-link prefers-color-scheme prefers-reduced-motion formulario-cadastro responsividade; do
  if git show-ref --verify --quiet "refs/heads/$b"; then
    echo "Erro: a branch '$b' já existe. Apague-a (git branch -D $b) ou renomeie antes de rodar."; exit 1
  fi
done

etapa() {  # etapa <branch> <arquivo em etapas/> <mensagem do commit>
  git checkout -q -b "$1"
  cp "$ETAPAS/$2" index.html
  git add index.html
  git commit -q -m "$3"
  echo "  ok  $1"
}

echo "Criando branches a partir de 'correcao'..."
git checkout -q correcao
etapa skip-link              01-skip-link.html              "Skip link: foco visivel, destino focavel no main"
etapa prefers-color-scheme   02-color-scheme.html           "Tema claro/escuro com prefers-color-scheme e variaveis CSS"
etapa prefers-reduced-motion 03-reduced-motion.html         "Respeita prefers-reduced-motion: animacoes so para quem nao pediu reducao"
etapa formulario-cadastro    04-formulario-cadastro.html    "Formulario de cadastro funcional: validacao acessivel, resumo de erros, carrinho com aviso"
etapa responsividade         05-responsividade.html         "Responsividade: desktop, tablet e celular; tabela rolavel acessivel"

# Documentação: o README da atividade vira README-ATIVIDADE.md e entra o README do projeto.
if [ -f README.md ] && [ ! -f README-ATIVIDADE.md ]; then git mv README.md README-ATIVIDADE.md; fi
cp "$AQUI/README.md" README.md
git add README.md README-ATIVIDADE.md 2>/dev/null || git add README.md
git commit -q -m "Documentacao: novo README com as implementacoes do projeto"
echo "  ok  README.md (branch responsividade)"

echo
git log --oneline --graph --decorate -8
echo
echo "Para enviar tudo ao GitHub:"
echo "  git push -u origin correcao skip-link prefers-color-scheme prefers-reduced-motion formulario-cadastro responsividade"
echo
echo "GitHub Pages: Settings > Pages > Deploy from a branch > responsividade > / (root)."
