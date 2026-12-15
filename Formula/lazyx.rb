class Lazyx < Formula
  desc "Deterministic AI Engineering CLI suite — audit, rules-as-code, skills, git/forge governance, worktrees, katas, evals, and lab verification"
  homepage "https://lazyx.ai"
  version "0.0.2"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.2/lazyx-v0.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "8ed5fe003f42ce8f14572ef260e5a0d4fe886c4ce4b8d5555612825b2bef47dd"
    end
    on_intel do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.2/lazyx-v0.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "9f3287b6c1fae9d4dfd3f705188f0cc1e6053cf9f74835b46d193bffca85b2b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.2/lazyx-v0.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "989dc52a113487b0401b76cebb0e3cce2b0dcc473de944db4ebfda36fadefc5e"
    end
    on_intel do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.2/lazyx-v0.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6994e786654c6fe586f85efb417d1982ccd6c94aeedc6ebf0af3a6034095f20"
    end
  end

  def install
    bin.install "lazyx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyx --version")
  end
end
