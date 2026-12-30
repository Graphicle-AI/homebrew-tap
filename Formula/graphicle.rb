# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.30/graphicle-0.1.30-aarch64-apple-darwin.tar.gz"
      sha256 "67676c2056415b40c9abc994da88bbe32771e745133adf97b4d19008790656a0"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.30/graphicle-0.1.30-x86_64-apple-darwin.tar.gz"
      sha256 "cf6eade607b46d676eec9471834340ea4e1b70c6b0e61f206bc12c688dbf4624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.30/graphicle-0.1.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c87e3e829d1174bf0367ca10b7bbe91daf28f3f6bb7d839cec2b8d4cddfa87c4"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.30/graphicle-0.1.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bbc31bdf107f34cfba21feb07f09c28ca55bc9c6627e19d897cb84f9afd2a0f"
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
