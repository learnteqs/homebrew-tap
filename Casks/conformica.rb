cask "conformica" do
  version "0.1.0-alpha.1"
  sha256 "c185e8c3b5df2e78fb6648c23aaf0e8d06905c1d68d0684aef00a3b361924007"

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
    Conformica #{version} is an alpha pre-release, and the app is not signed or
    notarized. macOS blocks it the first time you open it. To allow it, open
    System Settings > Privacy & Security, click Open Anyway, then open
    Conformica again.
  EOS
end
