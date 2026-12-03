{
  den.aspects.ai.opencode = {
    homeManager = {
      programs.opencode = {
        settings.permission = {
          "*" = "ask";
          edit = "ask";
          read = "allow";
          webfetch = "allow";
          external_directory = "ask";
          bash = {
            "*" = "ask";

            # Read operations
            "ls *" = "allow";
            "cat *" = "allow";
            "head *" = "allow";
            "tail *" = "allow";
            "grep *" = "allow";
            "find *" = "allow";
            "git status *" = "allow";
            "git log *" = "allow";
            "git diff *" = "allow";
            "git show *" = "allow";

            "rm *" = "ask";
            "rmdir *" = "ask";
            "git push *" = "ask";
            "git checkout *" = "ask";
          };
        };
      };
    };
  };
}
