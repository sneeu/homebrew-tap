class Hardie < Formula
  desc "Deploy tiny apps to Cloudflare Workers by convention"
  homepage "https://github.com/sneeu/hardie"
  url "https://github.com/sneeu/hardie/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f768ce6e5d2848242e010d3a9a8dc61a5bb7e295ed8e41bd7f052cf87cb8ca19"
  head "https://github.com/sneeu/hardie.git", branch: "main"

  depends_on "cloudflare-wrangler"
  depends_on "jq"

  def install
    bin.install "hardie.sh" => "hardie"
    generate_completions_from_executable(bin/"hardie", "completions")
  end

  test do
    assert_equal "hardie #{version}", shell_output("#{bin}/hardie version").strip
  end
end
