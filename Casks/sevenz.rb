cask "sevenz" do
  version "26.6.11"
  sha256 "cad8d3057a4a234f8e61c1bdaa4544839b5a140a0ed38cd172c619e812a0a43f"

  url "https://github.com/cypherworld/tap/releases/download/sevenz-v#{version}/SevenZ-#{version}-arm64.zip"
  name "SevenZ"
  desc "Native pure-Rust macOS AppKit archive manager (7z, RAR, ZIP, TAR)"
  homepage "https://github.com/cypherworld/SevenZ"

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
