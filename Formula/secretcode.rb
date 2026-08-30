class Secretcode < Formula
  desc "Animated Vigenere cipher machine for kids"
  homepage "https://github.com/justinabrahms/kid-secret-codes"
  license "MIT"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.4.0/secretcode_0.4.0_darwin_arm64.tar.gz"
      sha256 "e5e5799bc334c67c8318f0ae4546c5ddf1ec43723a8aea9220a6827fdef153dd"
    else
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.4.0/secretcode_0.4.0_darwin_amd64.tar.gz"
      sha256 "43e256cbccfe6278ce7ade7b91d752a314685eaf561d76ced9c807154d0e4df9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.4.0/secretcode_0.4.0_linux_arm64.tar.gz"
      sha256 "0767907e5b0a20f5ff247d9a93a910c4a057f82c87fc0edeca4646fd8dae1a2f"
    else
      url "https://github.com/justinabrahms/kid-secret-codes/releases/download/v0.4.0/secretcode_0.4.0_linux_amd64.tar.gz"
      sha256 "97867ba240d1098ddf688c0c65a844bbb10d50391e680845b1c30ca95b15a884"
    end
  end

  def install
    bin.install "secretcode"
  end

  test do
    assert_equal "v0.4.0", shell_output("#{bin}/secretcode --version").split.last
    assert_equal "TEWOC", shell_output("#{bin}/secretcode --parent --key MALDON HELLO").strip
  end
end
