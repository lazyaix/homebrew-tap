class Lazyx < Formula
  desc "Deterministic AI Engineering CLI suite — audit, rules-as-code, skills, git/forge governance, worktrees, katas, evals, and lab verification"
  homepage "https://lazyx.ai"
  version "0.0.1"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.1/lazyx-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "3c8775f3864dd558cf39dd2381a4f75e01931181325da3b457f713dd34644b3a"
    end
    on_intel do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.1/lazyx-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "04b693a9524e9261b8401bf78d4c2a6b825502d03ecf9f29e6be9a8f50a3662c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.1/lazyx-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43574f5873487ff7522bf63265ba88bdf5a7aea4a1c4f44a28da49defe5efcb2"
    end
    on_intel do
      url "https://github.com/lazyaix/homebrew-tap/releases/download/lazyx-v0.0.1/lazyx-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d1f3809b560478ab4cb96cacb6fc56f38618a915fab1542f9433bfa30b2cc04"
    end
  end

  def install
    bin.install "lazyx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyx --version")
  end
end
