cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.6"
  sha256 arm: "60c82d49c713097cc54264e851cb47c1734d97c4e6ffeafc013173b5e1d0b782",
         intel: "e36f6ef3c3450a2e0036574d629bd82f493a0e15f0dce995c3f5d1c9e3c5226b"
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
