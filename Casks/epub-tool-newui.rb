cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.10.17"
  sha256 arm: "e9e8e6f0388bc5417ba9a7df9bea076ee6f37489798d8cbb06a8bc7fe637f542",
         intel: "cea93a9f14375b3aa921b4c68ea4322299ed607cf806d8cf43b8ced73210b728"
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
