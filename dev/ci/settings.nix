{
  first-ci-kit.pipelines.default = {
    gitlab-ci = {
      defaultStage = "main";
      settings = {
        default.image = "alpine";
        stages = [ "main" ];
        workflow.rules = [
          { "if" = "$CI_MERGE_REQUEST_TARGET_BRANCH_PROTECTED"; }
          { "if" = "$CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH"; }
        ];
      };
    };

    github-actions = {
      defaultRunsOn = "ubuntu-latest";
      stepBlocks.mode = "native";
      changes.mode = "native";
      summaryJob.enable = true;
      settings = {
        name = "CI";
      };
    };

    jobSets.stg.needs = [ { jobSet = "dev"; } ];
  };
}
