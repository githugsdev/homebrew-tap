class Githugs < Formula
  desc "Zsh prompt with a heart and help for when git yells at you"
  homepage "https://githugs.dev/terminal/"
  url "https://github.com/githugsdev/githugs/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "fadb264012b68709fa9fb8af33da2ad87e48190acce6cbab91d92632e7dba89b"
  license "MIT"

  uses_from_macos "zsh" => :test

  def install
    bin.install "git-hug", "git-bye"
    pkgshare.install "githugs.zsh"
  end

  def caveats
    <<~EOS
      Add this to the end of your ~/.zshrc and open a new terminal:
        source #{HOMEBREW_PREFIX}/share/githugs/githugs.zsh
    EOS
  end

  test do
    assert_match "how to fix it", shell_output("#{bin}/git-hug -h")
    assert_match "forgot to commit", shell_output("#{bin}/git-bye -h")
    assert_match "♡", shell_output("zsh -fc 'source #{pkgshare}/githugs.zsh; print -r -- $GITHUGS_HEART'")
  end
end
