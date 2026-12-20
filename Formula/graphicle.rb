# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.27/graphicle-0.1.27-aarch64-apple-darwin.tar.gz"
      sha256 "3a2d37a02fffe328c3cb08af0d8db6807367f13e3fc8262c5bb9ec71b9ce2bee"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.27/graphicle-0.1.27-x86_64-apple-darwin.tar.gz"
      sha256 "5f8e5de94ba703c5b017de90982b1b7ea6b1f22ef0b0e1f3f668612e59f85e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.27/graphicle-0.1.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1211f9cc3ac79b1580064c1bf88af13de6749419e787fdf7a11b6d3207c0328"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.27/graphicle-0.1.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1117e1b376e9642838fce60cfb25551628f41eb686a1e1718ba533ebede195b"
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
