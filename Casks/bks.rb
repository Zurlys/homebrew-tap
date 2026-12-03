cask "bks" do
  arch arm: "arm64", intel: "universal"

  version "1.0.2"
  sha256 arm:   "65183c49878a37284d2943873c79c33fe0ed9fe096a7556c06bca028b531ffd1",
         intel: "b61d1e2db14ce52782a1c978e42ee0e2906bf9c11284e5ed9122047c8398c4fd"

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
