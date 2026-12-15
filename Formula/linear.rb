class Linear < Formula
  desc "Work with Linear issues, projects and teams from the command line"
  homepage "https://github.com/schpet/linear-cli"
  version "4.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.2.2/linear-aarch64-apple-darwin.tar.xz"
      sha256 "cde522a38da3516aec174184cf316003d53eeb2dbf07337e069d5abde6c18c17"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.2.2/linear-x86_64-apple-darwin.tar.xz"
      sha256 "aa4d2db7b919d9ca4c65fdfda711e344d344370c65e6d5b00e166e86d17c980c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.2.2/linear-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff1d1e681d52572cbe40f82ac4abc5c66aacf4752db68747005e6c83efaecff8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.2.2/linear-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b44da01b7a20d8d154b04cd50c425ba7ccdd82590074b81a78ea512fa81fe4f4"
    end
  end
  license "ISC"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "linear"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "linear"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "linear"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "linear"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
