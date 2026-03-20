class Frm < Formula
  desc "CLI friend relationship manager backed by CardDAV"
  homepage "https://github.com/justinabrahms/frm"
  license "MIT"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/frm/releases/download/v0.5.0/frm_0.5.0_darwin_arm64.tar.gz"
      sha256 "93dfa5a771ee5b96afccd988ca26cb760904cb61633f5e8118431775f8951608"
    else
      url "https://github.com/justinabrahms/frm/releases/download/v0.5.0/frm_0.5.0_darwin_amd64.tar.gz"
      sha256 "0cfb31e01f0c94bac195a7e300af498c46ae98f069a4e168a32913e9e481a64c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/justinabrahms/frm/releases/download/v0.5.0/frm_0.5.0_linux_arm64.tar.gz"
      sha256 "18d8dc686ac487eb1228a1350d962b7a7fdeefc23f47dc173d784928c1de854f"
    else
      url "https://github.com/justinabrahms/frm/releases/download/v0.5.0/frm_0.5.0_linux_amd64.tar.gz"
      sha256 "1e1fbfebd4d8806c92e37503fe7e7531ac6a82e034a2980bd8b1a8fb8ed0f684"
    end
  end

  def install
    bin.install "frm"
  end

  test do
    system "#{bin}/frm", "--help"
  end
end
