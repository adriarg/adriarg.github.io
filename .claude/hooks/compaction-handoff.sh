#!/bin/bash
# PreCompact(auto): counts auto-compactions per session.
# SessionStart(compact): on the 3rd one, tells Claude to hand off to a new session.
# shortcut: the counter lives in the container, so it restarts if the container is replaced.
input=$(cat)
sid=$(jq -r '.session_id // "unknown"' <<<"$input")
dir="${CLAUDE_PROJECT_DIR:-.}/.claude/state"
mkdir -p "$dir"
count_file="$dir/auto-compactions-$sid"

if [ "$1" = "count" ]; then
  echo $(( $(cat "$count_file" 2>/dev/null || echo 0) + 1 )) > "$count_file"
  exit 0
fi

n=$(cat "$count_file" 2>/dev/null || echo 0)
[ "$n" -ge 3 ] || exit 0
[ -e "$count_file.done" ] && exit 0
touch "$count_file.done"

msg="Esta sesión ha llegado a $n autocompactaciones. Haz el relevo ahora, siguiendo la sección 'Relevo de sesión' de CLAUDE.md: 1) escribe docs/handoffs/$(date +%F)-<tema>.md con todo lo útil (estado, decisiones, pendientes), sin datos privados; 2) haz commit y push a main; 3) crea una sesión nueva en este mismo environment con create_session, cuyo prompt diga que lea ese fichero y continúe; 4) archiva esta sesión con archive_session (su id lo da get_session sin argumentos). Nunca borres sesiones: solo archivar. Avisa al usuario en una línea antes de archivar."
jq -n --arg m "$msg" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$m}}'
