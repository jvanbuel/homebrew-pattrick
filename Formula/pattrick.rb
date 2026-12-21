class Pattrick < Formula
  desc "Pattrick is a command line tool for managing Personal Access Tokens (PAT) in Azure DevOps."
  homepage "https://github.com/jvanbuel/pattrick"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.0/pattrick-cli-aarch64-apple-darwin.tar.gz"
      sha256 "467193e273f296960a500ed14eb2baf94b35f2ac02b8a5c78504f8ffde1be6cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.0/pattrick-cli-x86_64-apple-darwin.tar.gz"
      sha256 "4ab0271c5145da1ff820d8b8502c6a43a2e1ce0afaf1e3d86ee6f499698ea975"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.0/pattrick-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42ff5ec298a27da9669345e90ea60a819912e82f830c509245f2a9970325d4e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.0/pattrick-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0edb66f30c957c01596c7b4e9904f90b455d4ce7d89ef6d0c3ab53f872fa55e"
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
