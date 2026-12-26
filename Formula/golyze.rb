class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.6/golyze_darwin_arm64.tar.gz"
      sha256 "5c99e00bb5f5a196c1bc0a78ea8ba931be1a626d21ca53b0f320e8d0fce41039"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.6/golyze_darwin_amd64.tar.gz"
      sha256 "b1035dadecdb54b4834018fef3a21ffcc44def42f38e933e98053583a3334ed1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.6/golyze_linux_arm64.tar.gz"
      sha256 "f9001103f7123c8ab66621f68db0b4fc867e093624df16b4a6a7a9d2e5b15d14"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.6/golyze_linux_amd64.tar.gz"
      sha256 "5ea6193dd81e700e4bdd437a5163838556a34020415b4e2c10448d0d8f8dd33c"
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
