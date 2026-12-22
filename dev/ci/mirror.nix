{
  # Keeps the GitLab copy of this repository in sync with GitHub.
  # Needs the secret GITLAB_MIRROR_TOKEN in the gitlab environment (GitLab access token, write_repository).
  first-ci-kit.pipelines.mirror = {
    gitlab-ci.generate = false;

    github-actions = {
      defaultRunsOn = "ubuntu-latest";
      settings.name = "Mirror";
    };

    jobs.mirror = {
      branches.main.triggers.onPush = true;
      checkout.fetchDepth = 0;
      github-actions.environment = "gitlab";
      env.GITLAB_MIRROR_TOKEN = "\${{ secrets.GITLAB_MIRROR_TOKEN }}";
      commands = [
        "git push \"https://oauth2:\${GITLAB_MIRROR_TOKEN}@gitlab.com/terlar/first-ci-kit-demo.git\" HEAD:refs/heads/main"
      ];
    };
  };
}
