class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/golyze/golyze"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.2/golyze_darwin_arm64.tar.gz"
      sha256 "882843ec17491e457fde95bc7a994684fe31e8f0517b3ad8f829209c8591822b"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.2/golyze_darwin_amd64.tar.gz"
      sha256 "8a7b01a2fde8ee82d981ff58c00e8ed6df1e3563f24b36060e8c0f0081c08b57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.2/golyze_linux_arm64.tar.gz"
      sha256 "2b164deed5f58411fe39d52652e7285f1241cae6b1d1177fff13deb2b664a4d7"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.2/golyze_linux_amd64.tar.gz"
      sha256 "c37f2e786e05681ec67f8360a67288f868bdc76cf8ef50736ac6ffdd10e216e2"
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
