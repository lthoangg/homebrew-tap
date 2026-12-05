class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "3.67.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v3.67.0/openagentd-3.67.0-aarch64-apple-darwin.tar.gz"
    sha256 "bca1fb1d60d02b227be6fa87b8ab3f2154d92d9c2acbe94fd51b800cb101a679"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.67.0/openagentd-3.67.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92db8deda8bc2ad7abbe5a4b091ae87c9fcd36af7f9d258fc4a2faf76c86ba8e"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.67.0/openagentd-3.67.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01e0a85b9b0b2b6e0a1bb495892e251ed68d0824f0ce8f8ee09b0bbb04a42fcd"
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
