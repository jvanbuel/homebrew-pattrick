class Pattrick < Formula
  desc "Pattrick is a command line tool for managing Personal Access Tokens (PAT) in Azure DevOps."
  homepage "https://github.com/jvanbuel/pattrick"
  version "0.8.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.4/pattrick-cli-aarch64-apple-darwin.tar.gz"
      sha256 "3fa6c8cc59f3d69ad7492fc4b434a6b2af69549a6040361b731312438788b406"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.4/pattrick-cli-x86_64-apple-darwin.tar.gz"
      sha256 "1c374177e699034a5e178822af6cbd6fb5b668dad6d2f168402b6c4b3d772e82"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.4/pattrick-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2972160bfff24a1433f428076bd20f596074007cadb4df9172e7f36f9e183a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/pattrick/releases/download/v0.8.4/pattrick-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aaf48e0912ad68ffcab0b99d37e6f7a017b0bc280a7b9e3203114f584083fa20"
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
