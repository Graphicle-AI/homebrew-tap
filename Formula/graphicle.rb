# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.21/graphicle-0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "fa226f9e31689f37d7d063716204a793e9d224af572fb8e97137142dadb9f110"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.21/graphicle-0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "e72009ae93109c2d92e542bdbf0dca7a65e2696e9b70a0d410b93be1637899dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.21/graphicle-0.1.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83f3606bbf125a9074824f94b1593ff472698d1ab5f6140804979bfeddaa2dae"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.21/graphicle-0.1.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c507806baf194d81150453fedcc96cea3beb34d8216dd3eef6a35d36f0ba299b"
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
