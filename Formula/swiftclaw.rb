class Swiftclaw < Formula
  desc "AI agent and terminal companion tool"
  homepage "https://swiftclaw.online"
  version "1.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Anupam2005-tech/swiftClaw/releases/download/v#{version}/swiftclaw-macos-arm64"
      sha256 "26d9b58f26e245fc02461da3aa6c2d10e18b6ec943641dc541a9daf445886646"
    else
      url "https://github.com/Anupam2005-tech/swiftClaw/releases/download/v#{version}/swiftclaw-macos-x64"
      sha256 "2649a3ffaf11a6fa7a7b7ad50b398d3af1503203f20ff6a4f0c3a299599d2f09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Anupam2005-tech/swiftClaw/releases/download/v#{version}/swiftclaw-linux-arm64"
      sha256 "6d5d1de478572cf9b80b3060f38399d91454b0da3722bb762b26ee6ebf2904d6"
    else
      url "https://github.com/Anupam2005-tech/swiftClaw/releases/download/v#{version}/swiftclaw-linux-x64"
      sha256 "f2f6372e49b0292a127833fa25bdab09c4b5d95823404b2af2ca6fb55b3f180e"
    end
  end

  def install
    # Dynamically find the downloaded single binary asset file in the build directory
    binary = Dir["swiftclaw-*"].first
    
    # Install it cleanly into the Homebrew bin folder as 'swiftclaw'
    bin.install binary => "swiftclaw"
  end

  test do
    # Simple verification that the binary executes successfully
    assert_match "swiftclaw", shell_output("#{bin}/swiftclaw --help", 0)
  end
end
