class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.4.16"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.16/c-ipfs_0.4.16_darwin_arm64.tar.gz"
      sha256 "69409ccf12607160244d31309fdd5ea123925e4eda358b18f90b9e3fb019f97f"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.16/c-ipfs_0.4.16_darwin_amd64.tar.gz"
      sha256 "814ccf918e3bc54a6cbb89b51013ecb6721f55bcced75253cd7e1f02fcdd3d64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.16/c-ipfs_0.4.16_linux_amd64.tar.gz"
      sha256 "329e0901a716e6506e08fbf13cc18280ed4bfc8513fa7b69da52e2b910af3a69"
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
    # git remote helpers: ipfs:// (fetch) + ipns:// (fetch/push); the -rs
    # pair is the rust-dogfood variant (same protocol, in-process cipfs crate)
    bin.install "bin/git-remote-ipfs"
    bin.install "bin/git-remote-ipns"
    bin.install "bin/git-remote-ipfs-rs"
    bin.install "bin/git-remote-ipns-rs"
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
