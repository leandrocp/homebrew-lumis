class Lumis < Formula
  desc "Syntax highlighter powered by Tree-sitter and Neovim themes"
  homepage "https://lumis.sh"
  version "0.8.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.12/lumis-aarch64-apple-darwin.tar.gz"
      sha256 "f57e53dd63b2148f941b0b2f915530a87ae45c46a2a169080dca45823826dcd9"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.12/lumis-x86_64-apple-darwin.tar.gz"
      sha256 "22f1aa3d4c590a22c8b7f50ff38cca6642b9a6c065a25c07f0f0ed4469af7d9c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.12/lumis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9651d516a10fbaadc391d4c9c2a0de83e0d5889fc7459ad35f91b15654644f5c"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.12/lumis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbc6e8da12e4ea384505bca50a1ef5934997c2e6bb4612122a91e29588712901"
    end
  end

  def install
    bin.install "lumis"
  end

  test do
    assert_match "lumis-cli #{version}", shell_output("#{bin}/lumis --version")
  end
end
