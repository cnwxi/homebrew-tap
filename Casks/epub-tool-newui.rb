cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.8"
  sha256 arm: "adbdb84c1e9b33c5f456b92a7a0cf843cda98a44364bb8b56b6291c4dcb16933",
         intel: "146c6fca520b90668a4e141dd0e64348e346eca0bf09f880c90d298054692785"
  url "https://github.com/cnwxi/epub_tool_rust/releases/download/v#{version}/Epub.Tool.NewUI_#{version}_macos_#{arch}_small.dmg"
  name "Epub Tool NewUI"
  desc "EPUB 批量处理桌面工具"
  homepage "https://github.com/cnwxi/epub_tool_rust"

  app "Epub Tool NewUI.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Epub Tool NewUI.app"]
  end
end
