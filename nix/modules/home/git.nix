{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "aki-kii";
      user.email = "impeeeeedance@gmail.com";
      init.defaultBranch = "main";
      ghq.root = "~/dev/src";
    };
    hooks = {
      pre-commit = ../../../git/hooks/pre-commit;
    };
  };
}
