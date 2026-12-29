class GitHug < Formula
  desc "Tells you what went wrong when git yells at you and how to fix it"
  homepage "https://github.com/githugsdev/git-hug"
  url "https://github.com/githugsdev/git-hug/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "fd5f773bd4ca844f0492bd08ce0d8b4562fa7769ab9bd7556ab57ea89b40160a"
  license "MIT"

  def install
    bin.install "git-hug"
  end

  test do
    assert_match "how to fix it", shell_output("#{bin}/git-hug -h")
  end
end
