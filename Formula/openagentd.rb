class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "3.65.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v3.65.0/openagentd-3.65.0-aarch64-apple-darwin.tar.gz"
    sha256 "c8944682aaeedbf09deb0e7b5f4241d03380be933697910e619a8dd8a78ba509"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.65.0/openagentd-3.65.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ae5cdd09e483f30b4a6bbd84cd6b3ca8447a6c7b4ec131db3904914ba45d142"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.65.0/openagentd-3.65.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7de715d17f3e3c3a1908de0892e12645ed5c0a7d5270e5e7fb9c0c7c83b97c8"
    end
  end

  def install
    # Every executable at the archive root (agentd, the openagentd
    # alias, plus any future companion binary).
    Dir["*"].each { |f| bin.install f if File.file?(f) && File.executable?(f) }
  end

  def caveats
    <<~EOS
      Run `agentd --help` to get started, or see
      https://openagentd.dev for setup guides.
      Upgrade with `brew upgrade openagentd` (`agentd upgrade` does this too).
    EOS
  end

  test do
    assert_match "agentd v#{version}", shell_output("#{bin}/agentd --version")
  end
end
