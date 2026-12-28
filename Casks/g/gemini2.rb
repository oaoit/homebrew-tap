cask "gemini2" do
  version "2.10.2,407,1788524594"
  sha256 "15d016426fc5ad2af34fc2fc3b8f84ad45e083f4d7b32888b475cfb68a93753c"

  url "https://dl.devmate.com/com.macpaw.site.Gemini#{version.major}/#{version.csv.second}/#{version.csv.third}/Gemini#{version.major}-#{version.csv.second}.zip"
  name "Gemini"
  desc "Disk space cleaner that finds and deletes duplicated and similar files"
  homepage "https://macpaw.com/gemini"

  livecheck do
    url "https://updates.devmate.com/com.macpaw.site.Gemini#{version.major}.xml"
    regex(%r{/(\d+)/Gemini\d*?[_-]v?(\d+(?:\.\d+)*)\.(?:dmg|zip)}i)
    strategy :sparkle do |item, regex|
      match = item.url.match(regex)
      next if match.blank?

      "#{item.short_version},#{match[2]},#{match[1]}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Gemini #{version.major}.app"

  zap trash: [
        "/Users/Shared/Gemini #{version.major}",
        "~/Library/Application Support/Gemini*",
        "~/Library/Caches/com.macpaw.site.Gemini*",
        "~/Library/Cookies/com.macpaw.site.Gemini*.binarycookies",
        "~/Library/Logs/com.macpaw.site.Gemini*",
        "~/Library/Preferences/com.macpaw.site.Gemini*",
        "~/Library/Saved Application State/com.macpaw.site.Gemini*",
      ],
      rmdir: "~/.gemini"
end
