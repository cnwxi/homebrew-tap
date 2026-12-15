cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.15"
  sha256 arm: "9c225eea4593d671575572e86778ed6a5bfffb3bb6f453c3154af8220a758141",
         intel: "d1695185263fbdb746d05d6fa84e5648fcd5b504ac2127b2da08fe3b23a0bfac"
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
