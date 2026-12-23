class Pattrick < Formula
  desc "Pattrick is a command line tool for managing Personal Access Tokens (PAT) in Azure DevOps."
  homepage "https://github.com/jvanbuel/pattrick"
  version "0.8.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.2/pattrick-cli-aarch64-apple-darwin.tar.gz"
      sha256 "0c0a0a56c4355ff354388df43aacf002cb7fa2506048e43e55139f71bc755932"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.2/pattrick-cli-x86_64-apple-darwin.tar.gz"
      sha256 "4ccf6b628e690649395ca8143af9122e912b6edb79a57056c4042dd337d66f2d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.2/pattrick-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1815718d4d75d3a6eaec25c1e13b0940b225a8e084838e4840001d6613b1c1c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.2/pattrick-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "878bda8ee58ddb13839778059d9a50a479ba0fb4f141f2dbef5b8c41fab16eea"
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
