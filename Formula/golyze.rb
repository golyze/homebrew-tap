class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.5/golyze_darwin_arm64.tar.gz"
      sha256 "98693814863b908c919ac8704e7af21b216332898bfc74d8653ca90ac476efda"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.5/golyze_darwin_amd64.tar.gz"
      sha256 "3f262b1458c6b92b818fbf5a1c200a440559731e25e01bfe18efc5bc06fc704c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.5/golyze_linux_arm64.tar.gz"
      sha256 "181f00f972c41b198f7ee8e49e45a0bcb3cab7bc396d9e30406bc999674f3dec"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.5/golyze_linux_amd64.tar.gz"
      sha256 "daa354293400ce3ece2d43356c0b5e394c99d3972e40010b1a5d00e4a6bcf089"
    end
  end

  def install
    bin.install "golyze"
    doc.install "third-party-licenses.md"
  end

  def caveats
    <<~EOS
      golyze needs the go command, which this formula does not install.
    EOS
  end

  test do
    assert_equal "golyze v#{version}", shell_output("#{bin}/golyze version").strip
    (testpath/"go.mod").write "module example.com/m\n\ngo 1.25\n"
    (testpath/"m.go").write <<~GO
      package m

      import "fmt"

      func F() { fmt.Printf("%d", "x") }
    GO
    assert_match "govet/printf", shell_output("#{bin}/golyze run ./...", 1)
  end
end
