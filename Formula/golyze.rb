class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.7/golyze_darwin_arm64.tar.gz"
      sha256 "fb8cc8503efee113a5a7ff0b8dd08c349cad6003a0d38ea633f30a86b7a17f9b"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.7/golyze_darwin_amd64.tar.gz"
      sha256 "5e6683740dc2c3f1ab15cd6f4f8d8802e888e8b2b44e15e682c8c54545688282"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.7/golyze_linux_arm64.tar.gz"
      sha256 "ec12f046f398cfdee7c0773aedaf5fdfbd4702c62222225337630af176727b88"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.7/golyze_linux_amd64.tar.gz"
      sha256 "64710580fbfc299eedd1be8803787c1f59a43bc7a214c75b101f7a177c2e2a08"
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
