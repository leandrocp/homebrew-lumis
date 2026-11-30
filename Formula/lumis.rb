class Lumis < Formula
  desc "Syntax highlighter powered by Tree-sitter and Neovim themes"
  homepage "https://lumis.sh"
  version "0.8.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.10/lumis-aarch64-apple-darwin.tar.gz"
      sha256 "d4ac93c32f41ada3957763eb4f3f29681dd87a71ba7a62a977446a8189924bc6"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.10/lumis-x86_64-apple-darwin.tar.gz"
      sha256 "2bf308734b0d51963566f96661157dc2dae7f34cfe1d85d26f8982836f0974a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.10/lumis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76718eab208e42e1778b93e06bd8092988fdc60509cb627b20d1311e32bdd2dd"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.10/lumis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61ea3da482fe07fef8013094240e3589f610003aba14d0166c8e59d8465d9384"
    end
  end

  def install
    bin.install "lumis"
  end

  test do
    assert_match "lumis-cli #{version}", shell_output("#{bin}/lumis --version")
  end
end
