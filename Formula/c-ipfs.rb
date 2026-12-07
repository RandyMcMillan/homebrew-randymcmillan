class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.3.3"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p is statically linked, no bundled
  # dylib, no rpath. Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++) — TLS is statically linked BoringSSL.
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.3/c-ipfs_0.3.3_darwin_arm64.tar.gz"
      sha256 "d916a1faa9e078afd4f08e45c2384679747e0dcd507e1d6a8034c6530c6668c4"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.3/c-ipfs_0.3.3_darwin_amd64.tar.gz"
      sha256 "324449e4f7d1b2fe4e80b21c08e0387a653afdfba0c4dae01d67377ec2437dc3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.3/c-ipfs_0.3.3_linux_amd64.tar.gz"
      sha256 "bb2ab68e96d73d2a37e0169a8f9135f308370e197c47973e0657fb12a94fd093"
    end
    depends_on "curl"
  end

  def install
    bin.install "bin/c-ipfs"
    bin.install "bin/c-ipfswatch"
    bin.install "bin/c-gnostr"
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
    assert_match "c-gnostr #{version}", shell_output("#{bin}/c-gnostr --version")
  end
end
