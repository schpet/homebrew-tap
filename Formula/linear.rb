class Linear < Formula
  desc "Work with Linear issues, projects and teams from the command line"
  homepage "https://github.com/schpet/linear-cli"
  version "4.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.0.0/linear-aarch64-apple-darwin.tar.xz"
      sha256 "8066583114a5f98a14395efa8d2bce01ebf5ee87fd5f817da1d22f4a3729bb35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.0.0/linear-x86_64-apple-darwin.tar.xz"
      sha256 "9efd6151e4309ad17a312bdc54064c4920bca564d25c54c34908de8612455109"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/schpet/linear-cli/releases/download/v4.0.0/linear-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "93f54f0c4f6167538a5b47808cbad56a27dd2872fea40c1a948450b35376212e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/schpet/linear-cli/releases/download/v4.0.0/linear-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e18939429e57de9a2d8cf5f450a384aba02df264fe94b7e4d981484afd218032"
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
