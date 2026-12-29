class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.8.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.8.1/openagentd-4.8.1-aarch64-apple-darwin.tar.gz"
    sha256 "eb0c5e3cec153d908c361895f8cbcc0b37c2d5998c16143cb5cb5895cce3aa64"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.8.1/openagentd-4.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "500332badb89fc4ffd77ef889454199e35cd2ecab34c23049f299e54ce57e82d"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.8.1/openagentd-4.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ded00d928c898f8d2bbd5d56234a49ef89537dca4da6b2ec34af14c94dd687c9"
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
