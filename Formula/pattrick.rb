class Pattrick < Formula
  desc "Pattrick is a command line tool for managing Personal Access Tokens (PAT) in Azure DevOps."
  homepage "https://github.com/jvanbuel/pattrick"
  version "0.8.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.6/pattrick-cli-aarch64-apple-darwin.tar.gz"
      sha256 "da15e0134a2828dcb5f24e7183f56675ffd64f3420bd984708081d1cec1e65d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.6/pattrick-cli-x86_64-apple-darwin.tar.gz"
      sha256 "2b0a9f2e983ef3fd9ea4e0c53e0b87e87194d3b62a77f95aa9e160c41590cdd8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.6/pattrick-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "625403bec850245be441b28574d97c04964d62b491bcd1cf9298eab381272feb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.6/pattrick-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d02d65e89f59c30644bd6aec4034cc667e7dd33229df2a336c5d7ab7ab8e827e"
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
