class Fuigo < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/FerroxLabs/fuigo"
  version "1.0.55"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.55/fuigo-1.0.55-macos-x86_64", using: :nounzip
      sha256 "ca39dc8b27ab1d95e50a1ac8f58b7c26d304e963153d15f5d6fbc05849ce9f7a"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.55/fuigo-1.0.55-macos-aarch64", using: :nounzip
      sha256 "9753d0323dc78d47f10448927bdc9b8f93cd395ec3d45c44f34b029f517fc57c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.55/fuigo-1.0.55-linux-x86_64", using: :nounzip
      sha256 "3c712adab6e28b1ec69364794a06854321538907ca67d3161346298088c61021"
    end
    on_arm do
      url "https://github.com/FerroxLabs/fuigo/releases/download/v1.0.55/fuigo-1.0.55-linux-aarch64", using: :nounzip
      sha256 "6aa196c3006dd0c532a8f7e76b199449e630c2d0dd7e3b0f39d7f08a1763c404"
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
