cask "bks" do
  arch arm: "arm64", intel: "universal"

  version "1.1.0"
  sha256 arm:   "6c407107da56755a55d3d6849ee600a5cfab7c57cd6ba7988ebe0e2a86604fed",
         intel: "91ff025fe6b9561cbbb483e2ad454309cb01f426d2e6abe981ab955ab9c7a3a8"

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
