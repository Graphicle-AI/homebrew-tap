# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.26/graphicle-0.1.26-aarch64-apple-darwin.tar.gz"
      sha256 "17632b27d224e1a414fe805fec1c048051961e0da5343316c38af9e1a326e522"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.26/graphicle-0.1.26-x86_64-apple-darwin.tar.gz"
      sha256 "5f7fe94713bed1efd4f7cacf177139e4ad13b41ced46e519908324428306f28f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.26/graphicle-0.1.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ff4394b334c9b0e0a5a58e07e726b34810569ab776b02d12e26b7424f841118"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.26/graphicle-0.1.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e6a641cbd51046c221d46fa0db3c5a748f87949d933b27e80db1d7ed0f790c0"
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
