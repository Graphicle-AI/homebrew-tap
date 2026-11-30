# Formula/graphicle.rb of the graphicle-ai/homebrew-tap repository:
#   brew install graphicle-ai/tap/graphicle
# Written by packaging/homebrew/fill_formula.py from graphicle.rb.in in
# https://github.com/graphicle-ai/graphicle; edit the template, not the tap.
class Graphicle < Formula
  desc "Persistent source-backed memory and code knowledge graphs for your work"
  homepage "https://github.com/graphicle-ai/graphicle"
  version "0.1.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.20/graphicle-0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "4d943f9d2e13f960d9a0ec806d6f3fbf8f44f5d9d21faca743c6d4fbf1e56181"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.20/graphicle-0.1.20-x86_64-apple-darwin.tar.gz"
      sha256 "4a7d3ea2ad842e53e1196df4ba5838fe8a6efa9f507fc74be9153d6b26f3931d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.20/graphicle-0.1.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e30110306662386e144baec9db32fc6e756b2f41c251a4113cb4a0cbb4cf04c"
    end
    on_intel do
      url "https://github.com/graphicle-ai/graphicle/releases/download/v0.1.20/graphicle-0.1.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a55d4b2f285485a648f13270816e6add340b83ae470ac7f339083f3580f89ea"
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
