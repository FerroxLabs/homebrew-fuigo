class Fuigo < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/FerroxLabs/fuigo"
  version "1.0.57"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.57/fuigo-1.0.57-macos-x86_64", using: :nounzip
      sha256 "e38e2301ce86dd207bf6c3b32cfcd82be4a16f6c9fd1c282b46f0d40891eda6e"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.57/fuigo-1.0.57-macos-aarch64", using: :nounzip
      sha256 "b871abd7b2577d3a16bac3c76a5599bcb474eb6982658881eb7c4fabeccc3373"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.57/fuigo-1.0.57-linux-x86_64", using: :nounzip
      sha256 "f2be02d25d7143d81b4807ff73f8c085ee9b482a23e177348426e4829b209398"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.57/fuigo-1.0.57-linux-aarch64", using: :nounzip
      sha256 "b472ba25d3363d4d4656e1d4d0754a0887cd07b71bb449953adfa1bcc27ee9cf"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    bin.install "fuigo-#{version}-#{os}-#{arch}" => "fuigo"
    chmod 0755, bin/"fuigo"
  end

  test do
    assert_match "fuigo #{version}", shell_output("#{bin}/fuigo --version")
  end
end
