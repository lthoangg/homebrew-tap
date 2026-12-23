class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.6.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.6.0/openagentd-4.6.0-aarch64-apple-darwin.tar.gz"
    sha256 "7dd8e4913d2aaaec68d17ed8a39182c53f6b6ee687b6f3e7bb5f916aabb16b6a"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.6.0/openagentd-4.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a540b7606e1b2d60d3584fcd539bd7e55d31701cab16f4617beacff2709256e1"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.6.0/openagentd-4.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70ad3196b860901343944db43f84f5c8a59c87289ee872f5c1efacbec5ab4e8b"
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
