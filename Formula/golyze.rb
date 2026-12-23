class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/golyze/golyze"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.1/golyze_darwin_arm64.tar.gz"
      sha256 "548d33dcf96701b5915baf6ba8e7ab60a48f270079f9898f450ae69f54188a1c"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.1/golyze_darwin_amd64.tar.gz"
      sha256 "2b04652efaecf28b853836ead776b2e7d62cc1a9c50b6a7c50bc8f8bbacc2bfa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.1/golyze_linux_arm64.tar.gz"
      sha256 "690dcc591f9c80d736891f0b2da29e4e14a4133fb025b7d7c7f14bc7acacce10"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.1/golyze_linux_amd64.tar.gz"
      sha256 "0d94617b85b6619741212f03f32336c96c2c5b930f9d5583cd7a1014eda07ffb"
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
