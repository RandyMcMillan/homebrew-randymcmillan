class CIpfs < Formula
  desc "C (GNU99) implementation of the IPFS node stack (Kubo-conformant)"
  homepage "https://github.com/RandyMcMillan/c-ipfs"
  version "0.2.4"
  license "MIT"

  # Binary formula: the release tarballs are Developer-ID signed + notarized
  # (macOS) and carry bin/ + lib/c-ipfs/ so the binaries' @loader_path /
  # $ORIGIN rpath finds the bundled libp2p. All other deps are system libs
  # (libcurl, libz, libresolv, libc++) — TLS is statically linked BoringSSL.
  on_macos do
    on_arm do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.4/c-ipfs_0.2.4_darwin_arm64.tar.gz"
      sha256 "fc9cdc788c95d9f1bd8e1e7c2d3424c3af871cfceba88b1e77a4bf23e359774a"
    end
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.4/c-ipfs_0.2.4_darwin_amd64.tar.gz"
      sha256 "b8d3353d134ffd2ff864470a77f561ad354f0c4c44afee7bc00c676e0bdd13ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RandyMcMillan/c-ipfs/releases/download/v0.2.4/c-ipfs_0.2.4_linux_amd64.tar.gz"
      sha256 "320423c6b69aabee186d7d66a6e05c7b1e05a1af8c920fd4a471b83c35d91da5"
    end
    depends_on "curl"
  end

  def install
    bin.install "bin/c-ipfs"
    bin.install "bin/c-ipfswatch"
    (lib/"c-ipfs").install Dir["lib/c-ipfs/*"]
    doc.install Dir["LICENSE", "README.md"]
  end

  def post_install
    # Homebrew's relocation rewrites the dylib's install name and re-signs
    # it ad-hoc; the still-Developer-ID executables then refuse to load it
    # (dyld: "mapping process and mapped file have different Team IDs").
    # Re-sign the trio ad-hoc so the keg is signature-consistent — Gatekeeper
    # is not in play for brew installs (no quarantine attribute), and ad-hoc
    # is exactly how Homebrew's own bottles ship.
    [bin/"c-ipfs", bin/"c-ipfswatch", lib/"c-ipfs/libp2p.dylib"].each do |f|
      system "codesign", "--force", "--sign", "-", f.to_s
    end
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
