{ lib, config, pkgs, ... }:

{
  # Git configuration
  programs.git = {
    enable = true;
    settings.user.name = "Himkkk";
    settings.user.email = "2794305264@qq.com";
  };

  # Jujutsu (jj) — Git 兼容的版本控制工具
  programs.jujutsu = {
    enable = true;

    settings = {
      user.name = "Himkkk";
      user.email = "2794305264@qq.com";

      ui = {
        # jj 不带参数时显示 log
        "default-command" = [ "log" ];
        # 自动分页
        paginate = "auto";
        # git 风格 diff
        "diff-formatter" = ":git";
      };
    };
  };
}
