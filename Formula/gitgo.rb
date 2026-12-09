class Gitgo < Formula
  desc "Self-maintaining APIs: verified upgrade PRs, security gates, and merge train"
  homepage "https://gitgo.dev"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-aarch64-apple-darwin.tar.gz"
      sha256 "79933e6c143e9fb36ca04f9a60aff73a7a1b71f2215f56971d99488af511dd28"
    end

    on_intel do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-x86_64-apple-darwin.tar.gz"
      sha256 "28381b51d525c0122958da26a43b863fbaa7e41f02046b51189d6b4d977ece4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9752a3724a9192055c8b525c2160ec76e3b662879d8f52fa8747b93928b6257"
    end

    on_intel do
      url "https://github.com/gitgo-hq/gitgo/releases/download/v#{version}/gitgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "652e3bab61f3f8000231689bc576560d109bb84d6729e6733fa287cf2754b24a"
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
