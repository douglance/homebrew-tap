class Devsql < Formula
  desc "Code Mode across AI coding history, shell history, Git, and source code"
  homepage "https://github.com/douglance/devsql"
  version "0.8.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.5/devsql-aarch64-apple-darwin.tar.xz"
      sha256 "818008731e26582d8a183028396d4c6f1041ed256ab4acd97cb9278855f028b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.5/devsql-x86_64-apple-darwin.tar.xz"
      sha256 "807cdb38aeff5f8adeb6228883f30b4eb6d8a2dfd5753a32dd8d324d9eaed020"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/douglance/devsql/releases/download/v0.8.5/devsql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "efa029af70d50e9f668ad1b8134eacf1a8157792b1e25eb9547537c24fe7fd5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/douglance/devsql/releases/download/v0.8.5/devsql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9acaf9eca5b86df8611f3afd73b5e3f656a42e23fa3fd901e84cb64982e56e2b"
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
