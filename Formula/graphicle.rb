# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.23/graphicle-0.1.23-aarch64-apple-darwin.tar.gz"
      sha256 "0f1dd574d55b3d7a5966b51b09b47770767316acf50e11b1b57ffd12b922c65f"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.23/graphicle-0.1.23-x86_64-apple-darwin.tar.gz"
      sha256 "b8773bf2cbb2623a8ed2835c97d3b6acb30a370fb220e6d4ae75decdb8e1c630"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.23/graphicle-0.1.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90c048949e04ea57c7a2446e3f19292ae68d8027abca44af4b7652546e0fe790"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.23/graphicle-0.1.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cc3b2b74c37b6b5abee8ccbd3378ffac5b4dc0a6ba11e357cd8e7067ab0bd9e"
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
