class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.3.2"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p is statically linked, no bundled
  # dylib, no rpath. Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++) — TLS is statically linked BoringSSL.
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.2/c-ipfs_0.3.2_darwin_arm64.tar.gz"
      sha256 "8a0dfdf4e1ecaf783b76f1c1770a5df9294ff0593eacf59f054bd191990c0640"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.2/c-ipfs_0.3.2_darwin_amd64.tar.gz"
      sha256 "1230767f03ab238b3fedbe9ee241335a990d36f8153894bdb5598699fc8f96e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.2/c-ipfs_0.3.2_linux_amd64.tar.gz"
      sha256 "9552c580609546f2661447b74ba673cae47e76a3031d0f0680c4ac80c678c323"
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
