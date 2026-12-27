# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.29/graphicle-0.1.29-aarch64-apple-darwin.tar.gz"
      sha256 "269e05f5a98587338f6721f17954becba650a6575ae9bf6610095d5c4c3a24d2"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.29/graphicle-0.1.29-x86_64-apple-darwin.tar.gz"
      sha256 "119d2b8ab3120b7a68604a84690001227a0af9ba89e249caffa821951961b7fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.29/graphicle-0.1.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66bacfb00adc3f5315fef7e4ddd9032b679b34332d04ee3bc59bc172f737f96b"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.29/graphicle-0.1.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a72a61f61d38de224b12cee6d4bb9f207733360b00d3936bcf7dff270ce83664"
    end
  end

  def install
    bin.install "graphicle", "graphicle-graph"
    # LICENSE, NOTICE, README.md and CHANGELOG.md are installed with the
    # formula's metadata.
    prefix.install Dir["NOTICE.md", "licenses"]
  end

  def caveats
    <<~EOS
      After an upgrade, run graphicle doctor --fix: it repairs agent entries
      that still start the previous version.

      By default, graphicle checks GitHub for a newer release at most once a
      day; to turn this off, run: graphicle config set update_notifier false

      Next: cd your-repo && graphicle setup
    EOS
  end

  test do
    assert_match "graphicle #{version}", shell_output("#{bin}/graphicle --version")
    assert_match "graphicle-graph #{version}", shell_output("#{bin}/graphicle-graph --version")
    assert_match "graphicle-graph #{version}", shell_output("#{bin}/graphicle graph --version")
  end
end
