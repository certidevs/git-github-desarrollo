#!/usr/bin/env bash
set -euo pipefail
: "${GH_REPO:?Define GH_REPO como propietario/repositorio de la práctica.}"
: "${GH_ISSUE:?Define GH_ISSUE con el número de la issue.}"
: "${GH_PR:?Define GH_PR con el número del pull request.}"
gh auth status >/dev/null
[[ -d web-evento/.git ]] || { echo "No existe web-evento/.git." >&2; exit 1; }
issue_state="$(gh issue view "$GH_ISSUE" --repo "$GH_REPO" --json state --jq .state)"
[[ "$issue_state" == OPEN ]] || { echo "La issue debe seguir abierta mientras el PR está en borrador." >&2; exit 1; }
pr="$(gh pr view "$GH_PR" --repo "$GH_REPO" --json state,isDraft,body,headRefName)"
[[ "$(jq -r .state <<<"$pr")" == OPEN ]] || { echo "El pull request debe seguir abierto." >&2; exit 1; }
[[ "$(jq -r .isDraft <<<"$pr")" == true ]] || { echo "El pull request debe seguir en borrador." >&2; exit 1; }
[[ "$(jq -r .body <<<"$pr" | tr '[:upper:]' '[:lower:]' | grep -F "closes #${GH_ISSUE}")" ]] || { echo "El cuerpo del PR debe enlazar la issue con Closes #${GH_ISSUE}." >&2; exit 1; }
diff="$(gh pr diff "$GH_PR" --repo "$GH_REPO")"
grep -Fq '+<p>Bienvenida</p>' <<<"$diff" || { echo "El diff del PR no añade la línea de bienvenida." >&2; exit 1; }
echo "Correcto: la issue y el pull request en borrador están enlazados; revisa el diff antes de fusionar."
