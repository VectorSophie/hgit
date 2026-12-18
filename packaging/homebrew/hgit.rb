class Hgit < Formula
  desc "Version control for TempleOS, pre-loaded in a TempleOS VM (runs under QEMU)"
  homepage "https://github.com/VectorSophie/hgit"
  url "https://github.com/VectorSophie/hgit/releases/download/v1.9.0/hgit-bundle-1.9.0.tar.gz"
  sha256 "72d5c5fe110e61898d15b24e88b4ea3e1af8801eda5d79a6450555a5ad90debb"
  license "GPL-3.0-or-later"

  depends_on "python@3"
  depends_on "qemu"

  conflicts_with "hgit-native", because: "both install an `hgit` binary"

  def install
    libexec.install Dir["*"]
    (bin/"hgit").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/hgit-launch.py" "$@"
    SH
    (bin/"hgit-type").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/hgit-type.py" "$@"
    SH
  end

  test do
    assert_match "usage", shell_output("#{bin}/hgit --help")
    assert_match "hgit bundle 1.9.0", shell_output("#{bin}/hgit --version")
  end
end
