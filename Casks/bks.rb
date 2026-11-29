cask "bks" do
  arch arm: "arm64", intel: "universal"

  version "1.0.1"
  sha256 arm:   "29074c79f1db77be8aa8870a43c01a8c2c8d1747559bdec1c7100c03a74bcdea",
         intel: "7c6e2f370dc27a692b2f4ebdb8e5cfaeb0056f08320431f1f6767c3d70d12045"

  url "https://github.com/Zurlys/bks/releases/download/v#{version}/bks_#{version}_darwin_#{arch}.tar.gz"
  name "bks"
  desc "Terminal password manager: one GPG-encrypted file, Touch ID, fuzzy search"
  homepage "https://zurlys.github.io/bks/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  # bks trusts only the bks-mac next to its real path: both stay in the
  # Caskroom, and only bks is linked onto the PATH.
  binary "bks_#{version}_darwin_#{arch}/bks"

  caveats <<~EOS
    bks needs GnuPG: GPG Suite (https://gpgtools.org) or
      brew install gnupg pinentry-mac
    Start with: bks init
  EOS
end
