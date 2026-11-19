# This file belongs in a separate tap repository:
#   github.com/sneeu/homebrew-tap/Formula/gift.rb
#
# Users install with:
#   brew install sneeu/tap/gift
#
# To update for a new release, run the update-formula workflow or edit
# the version and sha256 values below and push to the tap repo.

class Gift < Formula
  desc "Terminal UI for managing a GIF library stored in S3"
  homepage "https://github.com/sneeu/gift"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sneeu/gift/releases/download/v#{version}/gift-macos-aarch64.tar.gz"
      sha256 "4db3d63106f57a60914dcbc7ba883ceeebc18df7a71ddf7bf15651c1a90692ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sneeu/gift/releases/download/v#{version}/gift-linux-x86_64.tar.gz"
      sha256 "a4471b51921e6d8d3df7a55993da7c8129208e71e3bef4b59d57dfb30e732fe3"
    end
  end

  def install
    bin.install "gift"
  end

  test do
    assert_match "gift", shell_output("#{bin}/gift --version 2>&1", 1)
  end
end
