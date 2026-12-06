class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.2.5"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p is statically linked, no bundled
  # dylib, no rpath. Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++) — TLS is statically linked BoringSSL.
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.5/c-ipfs_0.2.5_darwin_arm64.tar.gz"
      sha256 "2168211c3b1db595f24cbfeefea9aa471efc210c407f9256247c6eeb606ee574"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.5/c-ipfs_0.2.5_darwin_amd64.tar.gz"
      sha256 "54cc8c4e55dc1a32c8ee40c93cca79e9351627ae9e2ed71f79c6c38031f87251"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.5/c-ipfs_0.2.5_linux_amd64.tar.gz"
      sha256 "0cbdaab45f830307d84a1f5427617b900d047e99fd880e7d50ede2a2c3a6243a"
    end
    depends_on "curl"
  end

  def install
    bin.install "bin/c-ipfs"
    bin.install "bin/c-ipfswatch"
    doc.install Dir["LICENSE", "README.md"]
  end

  def caveats
    <<~EOS
      The FFI embed archive (libipfs.a + headers) ships on the release page
      as libipfs_#{version}_<os>_<arch>.tar.gz — see docs/EMBEDDING.md there.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/c-ipfs version")
  end
end
