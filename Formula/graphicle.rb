# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.24/graphicle-0.1.24-aarch64-apple-darwin.tar.gz"
      sha256 "f8ae22da66ede9eeaa5fbc59f6a83da73f8b91b7270744b6d3f795b81718bf8c"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.24/graphicle-0.1.24-x86_64-apple-darwin.tar.gz"
      sha256 "699e74d800334d639d0821fd840895858c69df800c55ff31f23a6bff04a5afa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.24/graphicle-0.1.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43964d43291318ab29af7ab8e2b77f2f5068d6527d8404a6321ca10c6c5d57b3"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.24/graphicle-0.1.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a5a39cd488236bf939014e0e4327c0c1af3daad10f09ce187f91e20fb250cff"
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
