cask "cratebar" do
  version "1.0.2"
  sha256 "7f5fcf423324e96d87dc5453ac3756929358ffa95dff691301ec006756e17ac1"

  url "https://github.com/JackTPatterson/cratebar/releases/download/v#{version}/Cratebar-#{version}.zip"
  name "Cratebar"
  desc "Menu bar app to search SoundCloud and download tracks into your DJ crate"
  homepage "https://github.com/JackTPatterson/cratebar"

  depends_on formula: ["yt-dlp", "ffmpeg"]
  depends_on macos: :sonoma

  app "Cratebar.app"

  zap trash: "~/Library/Preferences/com.jackpatterson.cratebar.plist"

  caveats <<~CAVEATS
    Cratebar uses yt-dlp and ffmpeg (installed automatically) to download and
    convert audio. Set your library folder and format in Settings.
  CAVEATS
end
