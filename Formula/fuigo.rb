class Fuigo < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/FerroxLabs/fuigo"
  version "1.0.56"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.56/fuigo-1.0.56-macos-x86_64", using: :nounzip
      sha256 "436995c46e6819659187094acad8c17c960707ae2ab885ae567473f3458720c3"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.56/fuigo-1.0.56-macos-aarch64", using: :nounzip
      sha256 "8944782cd274f2ff8b4f16f857d3066793d2752fcb9b3735200bd9a2e86b5a7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.56/fuigo-1.0.56-linux-x86_64", using: :nounzip
      sha256 "19384d31cb70fed5e6a9e5595e099d628f7f206be6344ef9f04659beb39d707b"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.56/fuigo-1.0.56-linux-aarch64", using: :nounzip
      sha256 "b8622dd2963c285fa2ba215e7028967760121d561dbaf12d90e04debbfd60a8c"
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
