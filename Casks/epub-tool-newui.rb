cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.11.30"
  sha256 arm: "4ab0bc18b004050a8dce8e182383809d226d197b4c9a12caff550cb3b634f246",
         intel: "01e6b07dfbf5b1a0f05a5930c5a5e0b4a059496d82b0042f40856bfd2c374e14"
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
