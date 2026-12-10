class Gitgo < Formula
  desc "Self-maintaining APIs: verified upgrade PRs, security gates, and merge train"
  homepage "https://gitgo.dev"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-aarch64-apple-darwin.tar.gz"
      sha256 "ac5cbb90fffbbdda424b2ee86029a8cb3165eba6d4faddeb40419b56a9ae8389"
    end

    on_intel do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-x86_64-apple-darwin.tar.gz"
      sha256 "749ed9b81b4d5c4efb646d2da2f329c65406141659beb4a118de78ef89da83fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c1bb0c23aa2e785b3bc157a5e0a96d8eac2be33dfd3a9598c6509370f2466b3"
    end

    on_intel do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60efdc41385a19a44582dcb3ebdcf575565f3485ead4b449af32b37fdb02fb4b"
    end
  end

  def install
    bin.install "gitgo"
    bin.install "gitgo-mcp"
  end

  test do
    assert_match "gitgo", shell_output("#{bin}/gitgo --version")
    assert_match "gitgo-mcp", shell_output("#{bin}/gitgo-mcp --version")
  end
end
