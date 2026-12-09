{ ... }:
let
  commitUserName = "tng072";
  commitUserEmail = "tn072g@outlook.com";
in
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = commitUserName;
        email = commitUserEmail;
      };
    };
  };

  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = commitUserName;
        email = commitUserEmail;
      };
    };
  };
}
