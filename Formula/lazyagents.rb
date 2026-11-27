class Lazyagents < Formula
  desc "Multi-Agent Project Configuration Studio, Engineering Governance Compiler, and Hook Policy Engine"
  homepage "https://github.com/lazyaix/lazyagents"
  version "0.1.1"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/lazyaix/lazyagents/releases/download/v0.1.1/lazyagents-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "9fd604c5a36bb63c0d2bac489b721f78e39ec3b05f41b2348e7337611184b82a"
    end
    on_intel do
      url "https://github.com/lazyaix/lazyagents/releases/download/v0.1.1/lazyagents-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "006774e1613bed39462d19bcd4e749e7fff835b6e698d82f795ed76bfd61c34b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lazyaix/lazyagents/releases/download/v0.1.1/lazyagents-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "569fc80ec3d93ae51d0ce5f9a3d80743063ef8318a8783e489163bc54fd99a1e"
    end
    on_intel do
      url "https://github.com/lazyaix/lazyagents/releases/download/v0.1.1/lazyagents-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fea13fcaf151e4c981b2e7452f8d3023b7c802e452fd233928fed3d3a50db558"
    end
  end

  def install
    bin.install "lazyagents"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyagents --version")
  end
end
