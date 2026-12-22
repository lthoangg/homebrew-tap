class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.5.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.5.0/openagentd-4.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "fb62f0bfed001ff6f42b120e5cd5bca88585aaba93522c2b22d40ebc49ae90e4"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.5.0/openagentd-4.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f85bc4ba6a57f67c70d6db00dd3860a3ccd7b48c3150a4ac68bf145c5a86bd2"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.5.0/openagentd-4.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5d0ef7b8c736407f876553c407109b30e3107c4f01aaf6b46b0c0e0a827651b"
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
