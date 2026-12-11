cask "earmatch" do
  version "0.1.5"
  sha256 "39e64f476c625438bd84570ab8661a8ceef82e0ad01c4d057a27f0e97e8a1075"

  url "https://github.com/GastonDalla/earmatch/releases/download/v#{version}/Earmatch-#{version}.dmg"
  name "Earmatch"
  desc "Practise beatmatching by ear on rekordbox"
  homepage "https://earmatch.gastondalla.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Earmatch.app"

  uninstall quit: "local.earmatch"

  zap trash: [
    "~/Library/Application Support/Earmatch",
    "~/Library/Caches/local.earmatch",
    "~/Library/HTTPStorages/local.earmatch",
    "~/Library/Preferences/local.earmatch.plist",
  ]
end
