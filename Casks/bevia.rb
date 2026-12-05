cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.74"
  sha256 arm:   "c59dccd3b0c4840ab1d99656b1695ee51719b0c14744bc3cca92f92e14b693f4",
         intel: "833476b7bfa99ae285be2eb8cd736a42d11ec17e48a191ccbd0bf65875fb0954"

  url "https://github.com/NeuroverseOS/bevia-releases/releases/download/desktop-v#{version}/Bevia-#{arch}.dmg",
      verified: "github.com/NeuroverseOS/bevia-releases/"
  name "Bevia"
  desc "Keeps the meaning of your notes, chats and files on your computer, for any AI"
  homepage "https://bevia.co/"

  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Bevia.app"

  # Your Worlds live in ~/Library/Application Support/com.bevia.capture and are never removed here.
  zap trash: [
    "~/Library/Caches/com.bevia.capture",
    "~/Library/Preferences/com.bevia.capture.plist",
    "~/Library/WebKit/com.bevia.capture",
  ]
end
