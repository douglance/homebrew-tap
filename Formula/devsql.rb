class Devsql < Formula
  desc "Code Mode across AI coding history, shell history, Git, and source code"
  homepage "https://github.com/douglance/devsql"
  version "0.8.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.2/devsql-aarch64-apple-darwin.tar.xz"
      sha256 "9d6705d892f7c1f8d439dea6a3352c69f3a87429f831ec54385b726533f474d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.2/devsql-x86_64-apple-darwin.tar.xz"
      sha256 "40763fd7edb9378ff61bd3d55d145d7fff449e853a6831ee122186d40dcacd79"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.2/devsql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3404f6cf6613a1bad66837b45116914008b5a31d4d9cb50d5404fae00184c2c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.2/devsql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e8b79b0b4583be95b1ce7e7e2a622f75ff3cd4bded5ae89b09cf44b640c7ae4"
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
      bin.install "devsql"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "devsql"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "devsql"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "devsql"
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
