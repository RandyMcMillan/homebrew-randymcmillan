class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.3.0"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p is statically linked, no bundled
  # dylib, no rpath. Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++) — TLS is statically linked BoringSSL.
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.0/c-ipfs_0.3.0_darwin_arm64.tar.gz"
      sha256 "e4cd5355ee8e363ab653ba9404f45cec1d6ff1f026f09a18670a39a0fac11bab"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.0/c-ipfs_0.3.0_darwin_amd64.tar.gz"
      sha256 "802742b4d09bca6f30672c6481d2efa483abc4a5e0865cf94219babe7a37573c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.0/c-ipfs_0.3.0_linux_amd64.tar.gz"
      sha256 "0ec86e5d1ecbf59cf2e7c3a9d640303f7fb37fc12e4e1cd9d9da4101b1c9ff24"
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
