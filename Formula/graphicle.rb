# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.28/graphicle-0.1.28-aarch64-apple-darwin.tar.gz"
      sha256 "5a3fb35905115ca437f2f5c3afebcf096d23af022087d49915000b7e526f541d"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.28/graphicle-0.1.28-x86_64-apple-darwin.tar.gz"
      sha256 "fe2b5ad3672cab6ffec476a077ba67a54a6d8efe2b8741d08b4d8c080f6d4f8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.28/graphicle-0.1.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2f1ba54f09cb6ea58f926d8464cbb9a93edea46fe53e2e4577b9c72bca3ce82"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.28/graphicle-0.1.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1c22b65c6394562ea5ba0355ce67db885cdcd754cbbf0ade840b72eea5a97db"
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
