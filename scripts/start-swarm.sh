#!/bin/bash
# ODIN Swarm — Start Script

echo "ODIN Prime starten..."

if [ -z "$CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS" ]; then
  export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
fi

if [ -z "$ANTHROPIC_API_KEY" ]; then
  echo "ANTHROPIC_API_KEY niet ingesteld. Run eerst: ./scripts/setup.sh"
  exit 1
fi

echo "Environment OK"
echo ""
echo "Start Claude Code vanuit je ODIN project repo:"
echo ""
echo "  claude --prompt /Users/zuen/odin-swarm/CLAUDE.md"
echo ""
echo "Of direct:"
echo ""
echo "  claude 'Je bent ODIN Prime. Check alle department statussen en maak een plan voor vandaag.'"
echo ""
echo "TIP: Begin met ATLAS + MUSE als het swarm nog niet stabiel is."
