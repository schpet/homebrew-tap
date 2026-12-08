class Linear < Formula
  desc "Work with Linear issues, projects and teams from the command line"
  homepage "https://github.com/schpet/linear-cli"
  version "4.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.1.0/linear-aarch64-apple-darwin.tar.xz"
      sha256 "d9c6df712e5a60bcaef7e17236e7f1669270aee660d3d8ec4a0c24ffe97f0239"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.1.0/linear-x86_64-apple-darwin.tar.xz"
      sha256 "ee36937fac9394850d3bc79620e71d060e2266c6c21f7455d566bae391ae2a52"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.1.0/linear-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6f85f3bc4a277ad62330b5ce82a13263d6e1af994333971f1968a4dbcac23267"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.1.0/linear-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "adef06a1bd7735f964561ac74a3a53f2478d82af7302c45e47f871821a347d9a"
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
