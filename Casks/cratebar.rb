cask "cratebar" do
  version "1.0"
  sha256 "3161f1ac0c6a8653e464af6dccb89501a366613e95eba9b149937660eed73384"

  url "https://github.com/JackTPatterson/cratebar/releases/download/v#{version}/Cratebar-#{version}.zip"
  name "Cratebar"
  desc "Menu bar app to search SoundCloud and download tracks into your DJ crate"
  homepage "https://github.com/JackTPatterson/cratebar"

  depends_on formula: ["yt-dlp", "ffmpeg"]
  depends_on macos: ">= :sonoma"

  app "Cratebar.app"

  caveats <<~CAVEATS
    Cratebar is ad-hoc signed (not notarized). On first launch:
      - right-click Cratebar.app -> Open, or
      - run: xattr -dr com.apple.quarantine "#{appdir}/Cratebar.app"

    It uses yt-dlp and ffmpeg (installed automatically) to download and
    convert audio. Set your library folder and format in Settings.
  CAVEATS

  zap trash: [
    "~/Library/Preferences/com.jackpatterson.cratebar.plist",
  ]
end
