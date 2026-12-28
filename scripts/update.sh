#!/usr/bin/env bash
# Writes Formula/golyze.rb for the latest release of golyze, after verifying
# that golyze's own workflow built its files. Never goes back to an older
# version. With --rewrite, writes the formula of the current version again.
set -euo pipefail
src=golyze/golyze
formula=Formula/golyze.rb

tag=$(gh release list --repo "$src" --exclude-drafts --json tagName,isLatest --jq '.[] | select(.isLatest).tagName')
if [ -z "$tag" ]; then
  echo "golyze has no release yet"
  exit 0
fi
if [[ ! $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "unexpected tag: $tag" >&2
  exit 1
fi
version=${tag#v}
current=
if [ -e "$formula" ]; then
  current=$(sed -n 's#.*/download/v\([^/]*\)/.*#\1#p' "$formula" | head -n 1)
fi
if [ "$current" = "$version" ] && [ "${1:-}" != --rewrite ]; then
  echo "golyze $current is current"
  exit 0
fi
if [ "$(printf '%s\n' "$current" "$version" | sort -V | tail -n 1)" != "$version" ]; then
  echo "golyze $current is newer than $version"
  exit 0
fi

dir=$(mktemp -d)
gh release download "$tag" --repo "$src" --pattern '*.tar.gz' --dir "$dir"
for f in "$dir"/*.tar.gz; do
  gh release verify-asset "$tag" "$f" --repo "$src"
  gh attestation verify "$f" --repo "$src" --signer-workflow "$src/.github/workflows/publish.yaml" \
    --source-ref "refs/tags/$tag" --deny-self-hosted-runners
done
sum() { shasum -a 256 "$dir/golyze_$1.tar.gz" | cut -d' ' -f1; }
url="https://github.com/$src/releases/download/$tag/golyze"
# Only the last command substitution of a line stops the script when its file
# is missing.
darwin_arm64=$(sum darwin_arm64)
darwin_amd64=$(sum darwin_amd64)
linux_arm64=$(sum linux_arm64)
linux_amd64=$(sum linux_amd64)

mkdir -p Formula
cat > "$formula" <<RUBY
class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/$src"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "${url}_darwin_arm64.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "${url}_darwin_amd64.tar.gz"
      sha256 "$darwin_amd64"
    end
  end
  on_linux do
    on_arm do
      url "${url}_linux_arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "${url}_linux_amd64.tar.gz"
      sha256 "$linux_amd64"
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
    # Named here, so that the test does not depend on what the default preset holds.
    (testpath/".golyze.yaml").write "rules:\n  govet/printf: error\n"
    (testpath/"m.go").write <<~GO
      package m

      import "fmt"

      func F() { fmt.Printf("%d", "x") }
    GO
    assert_match "govet/printf", shell_output("#{bin}/golyze run ./...", 1)
  end
end
RUBY
echo "golyze ${current:-none} -> $version"
