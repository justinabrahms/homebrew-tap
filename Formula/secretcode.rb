class Secretcode < Formula
  desc "Animated Vigenere cipher machine for kids"
  homepage "https://github.com/justinabrahms/kid-secret-codes"
  license "MIT"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.3.0/secretcode_0.3.0_darwin_arm64.tar.gz"
      sha256 "4f18b12e1fc2c4f38a56fa8fb066e6b2bc11ac36fdee5e76f98e180643da213c"
    else
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.3.0/secretcode_0.3.0_darwin_amd64.tar.gz"
      sha256 "73fd3e667dd632946211f36af6f4876f395117ab9aab96caa90674a07543f070"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.3.0/secretcode_0.3.0_linux_arm64.tar.gz"
      sha256 "51f2591c61fbc84a9e99f69d6db62c001cb5cb6900e760ee617fe0c6ad044f5a"
    else
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.3.0/secretcode_0.3.0_linux_amd64.tar.gz"
      sha256 "b49c3658d160faf3a7625f7c0af5df11f3f84ba546614d1955bee5b1ef1388ae"
    end
  end

  def install
    bin.install "secretcode"
  end

  test do
    assert_equal "v0.3.0", shell_output("#{bin}/secretcode --version").split.last
    assert_equal "TEWOC", shell_output("#{bin}/secretcode --parent --key MALDON HELLO").strip
  end
end
