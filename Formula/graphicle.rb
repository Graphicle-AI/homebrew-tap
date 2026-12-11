# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.25/graphicle-0.1.25-aarch64-apple-darwin.tar.gz"
      sha256 "fa92f42fdbe16cde90990d6b55f3190b296bffb01a53072a08407bc139940858"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.25/graphicle-0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "a13a8c7a4ba0bc4f85c156c591916220ae8bb0b4ab189557ebc1ea78c39404e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.25/graphicle-0.1.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7289c7c37ee584e1eecf2a47ff99d1aec4c100000b1fa8d82df9602b693fb3e"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.25/graphicle-0.1.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b82660a256a52367636d1db9e6bf32fe74fda770e3b2d5bd88030e56ac8a5eb7"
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
