class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/golyze/golyze"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.3/golyze_darwin_arm64.tar.gz"
      sha256 "dae6f997f4daaabc956e67e67a6cf7c89fa7813717cb329db8d70945964ceb17"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.3/golyze_darwin_amd64.tar.gz"
      sha256 "5d3103dc952b548fdc3b2f1e91b042c6a707a4babf1c20c0b4fd659077405ee5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.3/golyze_linux_arm64.tar.gz"
      sha256 "3dd279f627314570f33b117b7b398ef2291c2a44d06b15906075ab259c1870f3"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.3/golyze_linux_amd64.tar.gz"
      sha256 "ee5f43e350aa493c23a68890deeab0bc3235aaebebb5adcfd59cd26a47c09358"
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
