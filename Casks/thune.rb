cask "thune" do
  version "0.1.0"
  sha256 "75d6d12c83b81ab05b5e99efab8fdfe68194ba6cb161dd486d56e35b09968229"

  url "https://github.com/paulchiu/thune/releases/download/v#{version}/Thune-#{version}.zip"
  name "Thune"
  desc "Menu bar app that plays synthesised keyboard sounds"
  homepage "https://github.com/paulchiu/thune"

  depends_on macos: :sonoma

  app "Thune.app"

  zap trash: "~/Library/Application Support/Thune"

  caveats <<~EOS
    Thune needs macOS 14.2 or later.

    It is not notarised by Apple, so macOS stops it the first time you open it.
    To allow it, try to open Thune, then go to System Settings > Privacy & Security
    and click Open Anyway.

    Thune then needs Input Monitoring, in the same part of System Settings.
    You may have to do both again after an upgrade.
  EOS
end
