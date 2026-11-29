cask "bks" do
  arch arm: "arm64", intel: "universal"

  version "1.0.0"
  sha256 arm:   "9e283ae477008748cc85e12cba5bc51c1202180db87359008c57a5139a6c8734",
         intel: "446fb0049db7788e90eb5b70b4881ef0ec793414ea742f401c6f28de16daef3f"

  url "https://github.com/Zurlys/bks/releases/download/v#{version}/bks_#{version}_darwin_#{arch}.tar.gz"
  name "bks"
  desc "Terminal password manager: one GPG-encrypted file, Touch ID, fuzzy search"
  homepage "https://zurlys.github.io/bks/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  # bks trusts only the bks-mac next to its real path: both stay in the
  # Caskroom, and only bks is linked onto the PATH.
  binary "bks_#{version}_darwin_#{arch}/bks"

  caveats <<~EOS
    bks needs GnuPG: GPG Suite (https://gpgtools.org) or
      brew install gnupg pinentry-mac
    Start with: bks init
  EOS
end
