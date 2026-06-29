# Linux-specific shell behavior.

if command -v xdg-open >/dev/null 2>&1; then
  alias open='xdg-open'
fi
