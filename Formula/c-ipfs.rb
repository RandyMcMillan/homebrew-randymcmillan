class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.4.1"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.1/c-ipfs_0.4.1_darwin_arm64.tar.gz"
      sha256 "a12187929ce6cdffd46ab952d2698857a20a5199ed72ffd3af3e8c9456108752"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.1/c-ipfs_0.4.1_darwin_amd64.tar.gz"
      sha256 "9c968e843f920b2f5b6c5bf3e10a2a676a66fc732fcb73ad88d3102bfec395d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.1/c-ipfs_0.4.1_linux_amd64.tar.gz"
      sha256 "5801317b82da57dc6d14271d9ecc04c7a744e65de3ea3e84f889b16c73fb70c5"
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
