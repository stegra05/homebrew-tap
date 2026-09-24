cask "lectern" do
  arch arm: "aarch64", intel: "x64"

  version "2.16.0"
  sha256 arm:   "6c389e8a93d1e386ced9f11a2c12deaa680de7f839b60990741db804d5cfcf13",
         intel: "b12232dcaa6b0f0e01e60150cad6a1353df42fa8a14e0c0a2e0740d5d2843f2b"

  url "https://github.com/stegra05/Lectern/releases/download/v#{version}/Lectern_#{version}_#{arch}.dmg",
      verified: "github.com/stegra05/Lectern/"
  name "Lectern"
  desc "Turn lecture PDFs into Anki flashcards you can trust"
  homepage "https://stegra05.github.io/Lectern/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Lectern.app"

  zap trash: [
    "~/Library/Application Support/com.steffengrabert.lectern",
    "~/Library/Caches/com.steffengrabert.lectern",
    "~/Library/Preferences/com.steffengrabert.lectern.plist",
    "~/Library/Saved Application State/com.steffengrabert.lectern.savedState",
    "~/Library/WebKit/com.steffengrabert.lectern",
  ]

  caveats <<~EOS
    Lectern is not yet notarized with Apple. If macOS reports the app as
    damaged, clear the quarantine flag:

      xattr -cr "#{appdir}/Lectern.app"
  EOS
end
