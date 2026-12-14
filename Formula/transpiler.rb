class Transpiler < Formula
  desc "transpiles Makina instructions into executable weiroll scripts"
  homepage "https://operators.makina.finance/"
  version "0.3.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/MakinaHQ/transpiler/releases/download/v0.3.0/transpiler-aarch64-apple-darwin.tar.xz"
    sha256 "b090bd7bdb33fac8d44c13d113652b9ca45fa8da3bae84af195c369ed92e9e87"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/MakinaHQ/transpiler/releases/download/v0.3.0/transpiler-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4d532e5356cfb19c6e42a9b3d79dce9715995e8311b6e3df2c67a6151a28d90f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/MakinaHQ/transpiler/releases/download/v0.3.0/transpiler-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7a2980ea28ba5651a0a77babdb4f7682dfd0e1d856861df32641d8d1ce017689"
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
