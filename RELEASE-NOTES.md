# Demo release notes

- Release the demo using DotNetFence component version `1.2.0`, and verify the release builds and runs.
- The release destination is `C:\MyShare\Projects\Release\Demos\SemanticKernel`. Clear only the contents of this project-specific subfolder before copying the release files, then verify the copied files. Do not clear the parent release directory.
- Push the demo release to `main` on `https://github.com/GF-Rails/DotNetFence.Demo.SemanticKernel.git`, and verify the remote commit.
- Use `DotNetFence` as the commit author name. The user prefers the release commit to show DotNetFence without a Copilot co-author reference.
- Do not rewrite published history or force-push without explicit approval.
- `Release.ps1` currently stages all changes and does not implement the destination cleanup above. Inspect it and the worktree before using it; do not stage unrelated files or user settings.
