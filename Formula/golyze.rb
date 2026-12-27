class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.8/golyze_darwin_arm64.tar.gz"
      sha256 "3e99b56096272f619a8697693feef17b67823d86ff80382d0c6d84ec681f5a12"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.8/golyze_darwin_amd64.tar.gz"
      sha256 "63fb80c7965bb7d0efa361aa06f17180a56a1bf9e91503e3fb161a42412895b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.8/golyze_linux_arm64.tar.gz"
      sha256 "08a1ccbc0ba94ea2790a6bbbfe8cb3185ce90c2475a306aa70b46b8df51de5d4"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.8/golyze_linux_amd64.tar.gz"
      sha256 "094decf60854d903296b514daac10d24e11eee1a8ec063156189c7d7358ae09a"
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
