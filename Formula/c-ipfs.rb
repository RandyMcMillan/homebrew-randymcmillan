class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.3.7"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and self-contained — libp2p + BoringSSL statically linked, no
  # bundled dylib, no rpath, and the rust bins carry no dynamic OpenSSL dep
  # (release-gated). Remaining deps are system libs (libcurl, libz,
  # libresolv, libc++).
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.7/c-ipfs_0.3.7_darwin_arm64.tar.gz"
      sha256 "5ce8c8fd59b74a17602574d5a9f44af55a97a8d09d7338a6150edcf319c7af54"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.7/c-ipfs_0.3.7_darwin_amd64.tar.gz"
      sha256 "3fd158a45f50205bce7f3fa1cc1d6ba5d3902a20f0b509d88998cf1f75d4e6bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.3.7/c-ipfs_0.3.7_linux_amd64.tar.gz"
      sha256 "b281f170618d4a1e5f75b78d77efd105759c42f5009409e0593550749938dac6"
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
