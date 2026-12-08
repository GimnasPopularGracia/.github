#!/usr/bin/env bash
# Crea o actualitza les etiquetes comunes a tots els repos de l'org i esborra
# les que GitHub posa per defecte en anglès.
# Ús (cal ser owner i tenir gh autenticat): scripts/etiquetes.sh [repo ...]
set -euo pipefail

ORG=GimnasPopularGracia
REPOS=("$@")
if [ "${#REPOS[@]}" -eq 0 ]; then
  mapfile -t REPOS < <(gh repo list "$ORG" --no-archived --limit 100 --json name --jq '.[].name')
fi

ETIQUETES=(
  "bona-primera-tasca|7057ff|Bona per començar a col·laborar"
  "error|d73a4a|Alguna cosa no funciona"
  "millora|a2eeef|Cosa nova o millora"
  "disseny|f9d0c4|Plantilles, marca o sistema de disseny"
  "infra|0e8a16|Servidor, desplegament o docker-compose"
  "bot|1d76db|Bot de Telegram, backend o Paperclip"
  "documentacio|0075ca|README, guies i comentaris"
  "ci|bfdadc|GitHub Actions i automatitzacions"
  "dependencies|ededed|Actualització de dependències"
  "seguretat|b60205|Seguretat o secrets"
  "fixada|fbca04|No es tanca per inactivitat"
  "inactiva|cfd3d7|Sense moviment fa temps"
)
PER_DEFECTE=(bug documentation duplicate enhancement "good first issue" "help wanted" invalid question wontfix accessibility)

for repo in "${REPOS[@]}"; do
  echo "== $repo"
  for e in "${ETIQUETES[@]}"; do
    IFS='|' read -r nom color desc <<< "$e"
    gh label create "$nom" -R "$ORG/$repo" --color "$color" --description "$desc" --force
  done
  for nom in "${PER_DEFECTE[@]}"; do
    gh label delete "$nom" -R "$ORG/$repo" --yes 2>/dev/null || true
  done
done
