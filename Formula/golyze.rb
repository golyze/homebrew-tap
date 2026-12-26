class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.4/golyze_darwin_arm64.tar.gz"
      sha256 "e2714e7c86c76a4314a330e8142bccc65365781d0db2b782a3cffb73790c2c27"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.4/golyze_darwin_amd64.tar.gz"
      sha256 "ab8badc6377b29feecabf86b976d5530cdac422ed85a7b814b34c5c15bdf4f32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.4/golyze_linux_arm64.tar.gz"
      sha256 "8984f5cf8be44349da9207211c34ee294b1988fe181b444eedc41e3732c37291"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.4/golyze_linux_amd64.tar.gz"
      sha256 "7c43ad8c7aed1179759ccc470e749d9355e7e0a707d1cd980272c26236b5d1f5"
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
