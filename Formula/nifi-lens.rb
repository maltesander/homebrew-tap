class NifiLens < Formula
  desc "A keyboard-driven TUI lens into Apache NiFi 2.x. Browse flows, trace flowfiles, tail bulletins, and debug across clusters and versions."
  homepage "https://github.com/maltesander/nifi-lens"
  version "0.12.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/maltesander/nifi-lens/releases/download/v0.12.2/nifi-lens-aarch64-apple-darwin.tar.xz"
      sha256 "7ad3edd78a71374c64888ba4c805314931e0749186ec7c2d409c8c07eaa0e164"
    end
    if Hardware::CPU.intel?
      url "https://github.com/maltesander/nifi-lens/releases/download/v0.12.2/nifi-lens-x86_64-apple-darwin.tar.xz"
      sha256 "a1cb03c4ae00d72c093e09b6af8dad0e54af6a7f64bf23a5d79d11b7cb61b61e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/maltesander/nifi-lens/releases/download/v0.12.2/nifi-lens-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6e196d487c5c115cab72566d3bc4171686eac0dec20f4f2a27438e29a1bbaa22"
    end
    if Hardware::CPU.intel?
      url "https://github.com/maltesander/nifi-lens/releases/download/v0.12.2/nifi-lens-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "24d8bdf440b1fa6c561e5ae10bbcdcfeb50df7f707356b0df5c68983bcd9d7e2"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "nifilens"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nifilens"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nifilens"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nifilens"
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
