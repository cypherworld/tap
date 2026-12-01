cask "sevenz" do
  version "26.6.11"
  sha256 "086263e18b033ab3553500384fe327c732806146f9fcb3877c02f4c28c0a92a0"

  url "https://github.com/cypherworld/SevenZ/releases/download/v#{version}/SevenZ-#{version}-arm64.zip"
  name "SevenZ"
  desc "Native pure-Rust macOS AppKit archive manager (7z, RAR, ZIP, TAR)"
  homepage "https://github.com/cypherworld/SevenZ"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "SevenZ.app"

  postflight do
    system_command "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
                   args: ["-f", "#{appdir}/SevenZ.app"]
  end

  zap trash: [
    "~/Library/Application Support/SevenZ",
    "~/Library/Preferences/com.sevenz.macos.plist",
  ]
end
