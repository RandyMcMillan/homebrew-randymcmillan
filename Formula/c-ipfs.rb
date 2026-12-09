class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.4.7"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.7/c-ipfs_0.4.7_darwin_arm64.tar.gz"
      sha256 "8efb8cc130440293e7aabb5c1666ad5e994724fc8dbcb6182b28da60a3dc53fa"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.7/c-ipfs_0.4.7_darwin_amd64.tar.gz"
      sha256 "8560a523026456e2713677636a48e33d791da6d5b81f82cf085761bbc9e13368"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.4.7/c-ipfs_0.4.7_linux_amd64.tar.gz"
      sha256 "b07a53ac59963b965f775c5021d89590f22dab46484cdbda5d64c0265bf8c69f"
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
