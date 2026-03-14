class Frm < Formula
  desc "CLI friend relationship manager backed by CardDAV"
  homepage "https://github.com/justinabrahms/frm"
  license "MIT"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/frm/releases/download/v0.4.1/frm_0.4.1_darwin_arm64.tar.gz"
      sha256 "a213f91442eca3c2083655e291f9e13765ff5871db9a95626eccce7236aa1073"
    else
      url "https://github.com/justinabrahms/frm/releases/download/v0.4.1/frm_0.4.1_darwin_amd64.tar.gz"
      sha256 "f6bbbe9fa64ec5dc47b061e827b4771bc24b760034d1d921d9ab2736239bae34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/frm/releases/download/v0.4.1/frm_0.4.1_linux_arm64.tar.gz"
      sha256 "997762fafe8de2c5cab8886c6e97a5414ab590173e33b4b4cd4b6326cc971600"
    else
      url "https://github.com/justinabrahms/frm/releases/download/v0.4.1/frm_0.4.1_linux_amd64.tar.gz"
      sha256 "28fa134711abfd41b558cd9f0997cb6117d5b909e73ec310ec57b844e7d223db"
    end
  end

  def install
    bin.install "frm"
  end

  test do
    system "#{bin}/frm", "--help"
  end
end
