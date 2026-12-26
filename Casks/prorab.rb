cask "prorab" do
  version "0.3.0"
  sha256 "776bb38654d4913bc962984125681d0807f46de17ea4a9af3cd6b767bda4a2dd"

  url "https://github.com/s-mage/prorab/releases/download/v#{version}/Prorab-v#{version}-macos-universal.zip"
  name "Prorab"
  desc "Native macOS Foreman Procfile GUI powered by libghostty-vt"
  homepage "https://github.com/s-mage/prorab"

  depends_on macos: ">= :sonoma"

  app "Prorab.app"
  binary "#{appdir}/Prorab.app/Contents/MacOS/prorab"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Prorab.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    To install the optional coding-agent skill:
      prorab skill --install
  EOS

  zap trash: [
    "~/Library/Application Support/Prorab",
    "~/Library/Logs/Prorab",
  ]
end
