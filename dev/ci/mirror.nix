{
  # Keeps the GitLab copy of this repository in sync with GitHub.
  # Needs the secret GITLAB_MIRROR_SSH_KEY in the gitlab environment: the private half of a
  # GitLab deploy key with write access, allowed to push to main.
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
      env.GITLAB_MIRROR_SSH_KEY = "\${{ secrets.GITLAB_MIRROR_SSH_KEY }}";
      commands = [
        ''
          install -d -m 700 ~/.ssh
          echo 'gitlab.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAfuCHKVTjquxvt6CM6tdG4SLp1Btn/nOeHHE5UOzRdf' > ~/.ssh/known_hosts
          printf '%s\n' "$GITLAB_MIRROR_SSH_KEY" > ~/.ssh/mirror_key
          chmod 600 ~/.ssh/mirror_key
          GIT_SSH_COMMAND='ssh -i ~/.ssh/mirror_key -o IdentitiesOnly=yes' \
            git push git@gitlab.com:terlar/first-ci-kit-demo.git HEAD:refs/heads/main
        ''
      ];
    };
  };
}
