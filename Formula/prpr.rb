class Prpr < Formula
  desc "Review GitHub PRs and local Jujutsu changes"
  homepage "https://github.com/omihirofumi/prpr"
  url "https://github.com/omihirofumi/prpr/archive/refs/tags/v0.35.0.tar.gz"
  sha256 "50b7f84ba7e91d2c42da78932c15822edd2e9341262e01ad04905457123c1417"
  license "MIT"

  depends_on "rust" => :build

  link_overwrite "bin/prpr"

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "prpr #{version}", shell_output("#{bin}/prpr --version")
    assert_match "Usage: prpr", shell_output("#{bin}/prpr --help")
    assert_match "PR URL or number", shell_output("#{bin}/prpr --help")
    assert_match "--agent", shell_output("#{bin}/prpr --help")
    assert_match "--revision", shell_output("#{bin}/prpr diff --help")
    assert_match "--reply-to", shell_output("#{bin}/prpr session comment add --help")
    assert_match "prpr/config.toml", shell_output("#{bin}/prpr --config-path")
    assert_match "[keybindings]", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "Show AI Guide", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "--start-column", shell_output("#{bin}/prpr session mark add --help")
    assert_match "Reload the review", shell_output("#{bin}/prpr session --help")
    assert_match "ai_review", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "toggle_split", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "toggle_chat", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "Check out the PR", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "--watch", shell_output("#{bin}/prpr diff --help")
    assert_match "--notes", shell_output("#{bin}/prpr diff --help")
    assert_match "toggle_wrap", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "stop_ai", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "search_next", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "file_picker", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "Next change", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "reply_thread", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "ready_for_review", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "next_comment", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "workspace_shell", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    assert_match "agy", shell_output("#{bin}/prpr --help")
    (testpath/"config.toml").write "[workspace]\nroot = \"..\"\n"
    assert_match "[keybindings]", shell_output("#{bin}/prpr --config config.toml --print-keybindings")
    assert_match "latest commit", shell_output("#{bin}/prpr sync --help")
    (testpath/"shared.toml").write "[workspace]\nrepository = \"current\"\n"
    assert_match "[keybindings]", shell_output("#{bin}/prpr --config shared.toml --print-keybindings")
    assert_match "Quit to a shell", shell_output("#{bin}/prpr --config /dev/null --print-keybindings")
    (testpath/"theme.toml").write "[theme]\naddition = \"#24442e\"\n"
    assert_match "[keybindings]", shell_output("#{bin}/prpr --config theme.toml --print-keybindings")
    assert_match "--cwd-file", shell_output("#{bin}/prpr init zsh")
  end
end
