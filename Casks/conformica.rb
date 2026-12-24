cask "conformica" do
  version "0.1.0-alpha.2"
  sha256 "b5dce2d687b7dbb338b12bdb3d7d4eeb2f96632acf0de01ef8bd56ee97743705"

  url "https://github.com/learnteqs/conformica/releases/download/v#{version}/Conformica_#{version}_universal.dmg",
      verified: "github.com/learnteqs/conformica/"
  name "Conformica"
  desc "Local-first conformance lab for SCORM 1.2 and SCORM 2004 packages"
  homepage "https://learnteqs.github.io/conformica/"

  # Follows the newest published release, pre-releases included.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9.]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  # The app's minimum is macOS 10.13, older than any macOS Homebrew runs on.
  depends_on :macos

  app "Conformica.app"

  zap trash: [
    "~/Library/Application Support/com.learnteq.conformica",
    "~/Library/Caches/com.learnteq.conformica",
    "~/Library/Logs/com.learnteq.conformica",
    "~/Library/Preferences/com.learnteq.conformica.plist",
    "~/Library/Saved Application State/com.learnteq.conformica.savedState",
    "~/Library/WebKit/com.learnteq.conformica",
  ]

  caveats <<~EOS
    The Conformica app is signed with a Developer ID certificate and notarized
    by Apple, so macOS asks once to confirm you want to open an app downloaded
    from the internet. On-device testing is still under way: please report
    anything that misbehaves at https://github.com/learnteqs/conformica/issues
  EOS
end
