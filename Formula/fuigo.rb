class Fuigo < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/FerroxLabs/fuigo"
  version "1.0.58"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.58/fuigo-1.0.58-macos-x86_64", using: :nounzip
      sha256 "01b3d0660cef7f869f2676e36cb85dd3f19b29fb369a357be59a4ee9d7c19a34"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.58/fuigo-1.0.58-macos-aarch64", using: :nounzip
      sha256 "a575cc346b649dc91d3bcd282429423ab3aa7ed5c8aff19b0592c8ffe7db6b65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.58/fuigo-1.0.58-linux-x86_64", using: :nounzip
      sha256 "cc09598e20ce01e58a458dcd012a76fb4d2bc07671e3f1667deaa19511071ea2"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.58/fuigo-1.0.58-linux-aarch64", using: :nounzip
      sha256 "4818fc8c042a281223236b6555d168869930e11f62854a214be810d3c2a9988d"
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
