class Devsql < Formula
  desc "Code Mode across AI coding history, shell history, Git, and source code"
  homepage "https://github.com/douglance/devsql"
  version "0.8.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.3/devsql-aarch64-apple-darwin.tar.xz"
      sha256 "33cc7b74f3c4d7f0b9fc9efc9407504325cd6dfccf028f10eeed704f8ad40821"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.3/devsql-x86_64-apple-darwin.tar.xz"
      sha256 "f363007da2e11a755296f6aab5f10b52582d440780e6a7ebf4ca580467a0417b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.3/devsql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c2a5c4980e841c5faf824d29f4a6fbdec1b19db61cd5eea4eefec13be2356b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.3/devsql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bbbaca5853cbb474cd353e2a851ab7bbec646f142ac188685eab8ed6717e9ca1"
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
