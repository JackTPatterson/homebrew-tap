cask "cratebar" do
  version "1.0"
  sha256 "cdaac35982e71c1d98a0b8dcbcb9dd3b1849abbe9f2420bd3d24b8a282a5c6e2"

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
