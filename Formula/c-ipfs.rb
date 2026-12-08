class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.4.0"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.0/c-ipfs_0.4.0_darwin_arm64.tar.gz"
      sha256 "b8941c99edb943b4145117b781e8e2d056b8f66cb302da0abdf88b45e32da0a1"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.0/c-ipfs_0.4.0_darwin_amd64.tar.gz"
      sha256 "3b2f2c9f7c42a1ed3aa2725b3ad3636068fb0eff6af491b5b1e0fd07375404e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.0/c-ipfs_0.4.0_linux_amd64.tar.gz"
      sha256 "3de65b54d1c35fc3288a7bc84261e0a3c1cb05b477c5310dfe2cb1884479f315"
    end
    depends_on "curl"
  end

  def install
    bin.install "bin/c-ipfs"
    bin.install "bin/c-ipfswatch"
    bin.install "bin/c-gnostr"
    # Rust bins ride the same tarball (workspace version tracks the tag).
    bin.install "bin/cipfs"
    bin.install "bin/cipfswatch"
    bin.install "bin/cgnostr"
    doc.install Dir["LICENSE", "README.md"]
  end

  def caveats
    <<~EOS
      The FFI embed archive (libipfs.a + headers) ships on the release page
      as libipfs_#{version}_<os>_<arch>.tar.gz — see docs/EMBEDDING.md there.
      A musl build (c-ipfs_#{version}_linux_musl_amd64.tar.gz) serves Alpine.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/c-ipfs version")
    assert_match "c-gnostr #{version}", shell_output("#{bin}/c-gnostr --version")
    assert_match version.to_s, shell_output("#{bin}/cipfs version")
    assert_match "cipfswatch #{version}", shell_output("#{bin}/cipfswatch --version")
    assert_match "cgnostr #{version}", shell_output("#{bin}/cgnostr --version")
  end
end
