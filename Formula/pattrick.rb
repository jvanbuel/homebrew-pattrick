class Pattrick < Formula
  desc "Pattrick is a command line tool for managing Personal Access Tokens (PAT) in Azure DevOps."
  homepage "https://github.com/jvanbuel/pattrick"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.1/pattrick-cli-aarch64-apple-darwin.tar.gz"
      sha256 "4ead0defa777686cc36d935475bfd410e6b2b3c949741bd85670c1748c7efc36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.1/pattrick-cli-x86_64-apple-darwin.tar.gz"
      sha256 "c0798a6b8b0e06c92835592ff10011d707a7373b156a55371307f55365c9f905"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.1/pattrick-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a004a94ef0620074a852d0fcad0e737fb6e7a9880d5ecdcb94d24156c4084400"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.1/pattrick-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77899f616cd497025b6056380aa6c607ab7d632066a846400a0fcafac5c0095d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "pattrick"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pattrick"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pattrick"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pattrick"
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
