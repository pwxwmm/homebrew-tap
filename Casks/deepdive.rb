cask "deepdive" do
  version "0.1.0"
  sha256 "488c090d37ad254d3d88cf1ba0df3f85477a8ae5cdea3872714eb456578042d6"

  url "https://github.com/pwxwmm/DeepDive/releases/download/v#{version}/DeepDive-#{version}-arm64.dmg"
  name "DeepDive"
  desc "Open-source macOS voice + vision desktop copilot"
  homepage "https://github.com/pwxwmm/DeepDive"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "DeepDive.app"

  caveats <<~EOS
    DeepDive is currently ad-hoc signed (not notarized).
    If macOS blocks the first launch, right-click DeepDive.app -> Open, or run:
      xattr -dr com.apple.quarantine /Applications/DeepDive.app
    After launching, grant Screen Recording, Accessibility and Microphone permissions.
  EOS
end
