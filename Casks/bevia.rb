cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.92"
  sha256 arm:   "efe01f06bf7c88c29871062ebe88c5378ba97f62806a79e401eed7f5a81d729a",
         intel: "fbdb524cef1a2b1029320522c39ce6d17f71b7501885929a33863165af767f90"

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
