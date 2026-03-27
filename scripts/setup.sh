#!/bin/bash
# ODIN Swarm — Environment Setup Script

echo "ODIN Swarm Setup"
echo "================="

export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
echo "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1 gezet"

check_env() {
  if [ -z "${!1}" ]; then
    echo "  ONTBREEKT: $1"
  else
    echo "  OK: $1"
  fi
}

echo ""
echo "Verplichte variabelen:"
check_env "ANTHROPIC_API_KEY"
check_env "GITHUB_TOKEN"
check_env "SUPABASE_URL"
check_env "SUPABASE_SERVICE_ROLE_KEY"

echo ""
echo "Optionele variabelen:"
check_env "SLACK_BOT_TOKEN"
check_env "GHL_API_KEY"

echo ""
echo "Kopieer en vul in:"
echo "export ANTHROPIC_API_KEY=sk-ant-..."
echo "export GITHUB_TOKEN=ghp_..."
echo "export SUPABASE_URL=https://lsdhwlrpguqalnzrdxbq.supabase.co"
echo "export SUPABASE_SERVICE_ROLE_KEY=eyJ..."
echo "export SLACK_BOT_TOKEN=xoxb-..."
echo "export GHL_API_KEY=pit-54a140ed-7a86-4425-9e98-2e6b305ff3a9"
echo ""
echo "Setup klaar. Run: ./scripts/start-swarm.sh"
