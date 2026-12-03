# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.22/graphicle-0.1.22-aarch64-apple-darwin.tar.gz"
      sha256 "7ab85ecdaf65857daa67c685861e2764db36701e62d224beba9646eba2a2abf1"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.22/graphicle-0.1.22-x86_64-apple-darwin.tar.gz"
      sha256 "b5455e72b6b31dda48a4706ed2c1490a5819e136695f499ef570963adad5ae34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.22/graphicle-0.1.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87be21272744e8f73aeb3bf25b7112a4dc7ea38346d7b583fda500b08a126e68"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.22/graphicle-0.1.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b2f21c0aef17e7537ca54f6d2aee72e547277b1066d52bda521ab6243aa3df3"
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
