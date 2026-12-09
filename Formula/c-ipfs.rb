class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.4.5"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.5/c-ipfs_0.4.5_darwin_arm64.tar.gz"
      sha256 "9e38510980993ec84f7ff5e6c7bacdc36f535248aaf179d66af2d2aed3f3d2e1"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.5/c-ipfs_0.4.5_darwin_amd64.tar.gz"
      sha256 "a9a422bc28fc4c1a2b909584e7bebf251ce11687f332d6f59568efc225a587c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.5/c-ipfs_0.4.5_linux_amd64.tar.gz"
      sha256 "604b5f5fb86b87e58ddc03f7a8651a3709868893a095ccc34d5e0f8ea098e5df"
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
