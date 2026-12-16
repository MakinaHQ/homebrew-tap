class Transpiler < Formula
  desc "transpiles Makina instructions into executable weiroll scripts"
  homepage "https://operators.makina.finance/"
  version "0.4.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/MakinaHQ/transpiler/releases/download/v0.4.0/transpiler-aarch64-apple-darwin.tar.xz"
    sha256 "d0da366d4f7411d04df992df3fda7c8cf521ae768ab16c0c218616346075fe9e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/MakinaHQ/transpiler/releases/download/v0.4.0/transpiler-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "75c0f29a23366e93b1a42a4a338564945bce4debe6e1e5be4916df6f746d41e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/MakinaHQ/transpiler/releases/download/v0.4.0/transpiler-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "35e4661ac62351cb526f74682e0971d975c16b2b999da162303be8744d724684"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "transpiler"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "transpiler"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "transpiler"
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
