class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "3.64.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v3.64.0/openagentd-3.64.0-aarch64-apple-darwin.tar.gz"
    sha256 "2579cd5aa4893ce3bc1679e447e659d71f80e11273f5391f28e76195e5da27d3"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.64.0/openagentd-3.64.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a96300fa28b1e06197856f1d1cc93a88bbed163fe4c61c29bf7b0ef4e5bc3cd0"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.64.0/openagentd-3.64.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f545d7a9d9fe78463284660cc77cbc26df65e9fa5d49c064a360db6be73bccde"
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
