cask "prorab" do
  version "0.4.0"
  sha256 "030687c925a964a36b00be90dc77e7558ca29c8ce26c85e43292a2d2c5a3fd7b"

  url "https://github.com/s-mage/prorab/releases/download/v#{version}/Prorab-v#{version}-macos-arm64.zip"
  name "Prorab"
  desc "Native macOS Foreman Procfile GUI powered by libghostty-vt"
  homepage "https://github.com/s-mage/prorab"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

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
