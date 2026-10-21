{ config, lib, pkgs, ... }:

{
  # ── dsh (DeepSeek Harness) 技能 ──
  # dsh 的用户级技能目录是 ~/.dsh/skills/<name>/SKILL.md
  # (优先级 rank 400; 见 dsh docs/subsystems/skills.md)

  # 由 pi 的 prompts 转换而来的技能
  home.file.".dsh/skills/nixos-config/SKILL.md".source = ./dsh/skills/nixos-config/SKILL.md;
  home.file.".dsh/skills/lean-coding/SKILL.md".source = ./dsh/skills/lean-coding/SKILL.md;
  home.file.".dsh/skills/english-polish/SKILL.md".source = ./dsh/skills/english-polish/SKILL.md;
  home.file.".dsh/skills/web-search/SKILL.md".source = ./dsh/skills/web-search/SKILL.md;

  # pi 插件自带的技能 (ponytail ×6, pi-subagents ×2)
  # 用符号链接接入, 保持单一来源, 不复制文件
  home.activation.linkPiSkillsToDsh = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    target="$HOME/.dsh/skills"
    $DRY_RUN_CMD mkdir -p "$target"

    for src in \
      "$HOME/.pi/agent/git/github.com/DietrichGebert/ponytail/skills"/* \
      "$HOME/.pi/agent/npm/node_modules/pi-subagents/skills"/* ; do
      [ -d "$src" ] || continue
      name=$(basename "$src")
      # 不覆盖 nix 管理的真实文件, 只替换旧链接
      if [ -e "$target/$name" ] && [ ! -L "$target/$name" ]; then
        continue
      fi
      $DRY_RUN_CMD ln -sfn "$src" "$target/$name"
    done
  '';
}
