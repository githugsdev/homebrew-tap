class Boop < Formula
  desc "Little zsh prompt with a heart that turns red when something breaks"
  homepage "https://githugs.dev/boop/"
  url "https://github.com/githugsdev/boop/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d2c4ccdf632002afeff3869d431aaecec41d59e64def4bcac54bc15b1bc6fe44"
  license "MIT"

  uses_from_macos "zsh" => :test

  def install
    pkgshare.install "boop.zsh"
  end

  def caveats
    <<~EOS
      Add this to the end of your ~/.zshrc and open a new terminal:
        source #{HOMEBREW_PREFIX}/share/boop/boop.zsh
    EOS
  end

  test do
    assert_match "♡", shell_output("zsh -fc 'source #{pkgshare}/boop.zsh; print -r -- $BOOP_HEART'")
  end
end
