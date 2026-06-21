{ config, pkgs, lib, ... }:
{
  home.file = {
    ".claude/agents".source = ../../../claude/agents;
    ".claude/skills".source = ../../../claude/skills;
  };

  home.activation.installClaudeCode = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "${config.home.homeDirectory}/.local/bin/claude" ]; then
      run env PATH="${pkgs.curl}/bin:/usr/bin:/bin:$PATH" bash -c \
        'curl -fsSL https://claude.ai/install.sh | bash' \
        || echo "Claude Code の自動インストールに失敗しました。手動で 'curl -fsSL https://claude.ai/install.sh | bash' を実行してください。"
    fi
  '';
}
