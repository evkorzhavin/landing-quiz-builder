#!/usr/bin/env bash
# Installs the landing-quiz-builder skill into Claude Code (~/.claude/skills)
# and OpenAI Codex (~/.codex/skills). Safe to re-run: overwrites the skill file.
set -euo pipefail

NAME="landing-quiz-builder"
RAW="https://raw.githubusercontent.com/evkorzhavin/${NAME}/main/SKILL.md"

install_into() {
  local dir="$1"
  mkdir -p "${dir}/${NAME}"
  curl -fsSL "$RAW" -o "${dir}/${NAME}/SKILL.md"
  echo "✓ ${dir}/${NAME}/SKILL.md"
}

found=0
if [ -d "${HOME}/.claude" ] || command -v claude >/dev/null 2>&1; then
  install_into "${HOME}/.claude/skills"
  found=1
fi
if [ -d "${HOME}/.codex" ] || command -v codex >/dev/null 2>&1; then
  install_into "${HOME}/.codex/skills"
  found=1
fi
if [ "$found" -eq 0 ]; then
  echo "Claude Code и Codex не найдены — ставлю в ~/.claude/skills на будущее."
  install_into "${HOME}/.claude/skills"
fi

echo "Готово. Перезапустите агента и попросите: «собери квиз для лендинга …»"
