class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.1.0/openagentd-4.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "85d36a61f9bc1c98f4783a1178436b11f94c73c2c9fab89d10d2703c9f640f35"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.1.0/openagentd-4.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92583ea84a3a931096c3a1b202d5d5440826d924647e53ea433dd976bb2e7db5"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.1.0/openagentd-4.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f1a3e5d076e0cbd4cdd7871c1107c3f7ba2aefcd6bfda331430e1271077c7e6"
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
