# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.31/graphicle-0.1.31-aarch64-apple-darwin.tar.gz"
      sha256 "0f9b72287c6da045dba47b31b70f6a05c58ed55dfb11292377643971bcd7c22f"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.31/graphicle-0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "2d6137629004a63db104212ff7f01ae05038eae263538ddddbb0efb039cbe2c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.31/graphicle-0.1.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "991eeb98eece5b58c21d617cad53651e99a47d74ddbce21e8634ce7244112031"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.31/graphicle-0.1.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a75297ef57436622b27c73c63e4856bf64f94a72d36dc9000b9d69eacec50ce6"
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
