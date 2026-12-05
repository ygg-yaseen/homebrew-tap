class ShiftWidget < Formula
  desc "Menu bar 8-hour shift countdown with checkout time and leave hours (IST)"
  homepage "https://github.com/ygg-yaseen/shift-widget"
  url "https://github.com/ygg-yaseen/shift-widget/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2faf4800d635d4e3cf30011c7282b74dd1683a4ac3255dc8233d8276d3fd7f87"

  depends_on macos: :ventura

  def install
    # Built from source with the system Swift compiler (Xcode Command Line Tools).
    system "./build.sh", buildpath/"out"
    prefix.install "out/ShiftWidget.app"

    (bin/"shift-widget").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/ShiftWidget.app" "$@"
    SH
    chmod 0755, bin/"shift-widget"
  end

  def caveats
    <<~EOS
      ShiftWidget lives in the menu bar (clock icon). Open it with:
        shift-widget

      Start it automatically at login:
        brew services start shift-widget

      To find it in Spotlight and Launchpad too:
        ln -sf "#{opt_prefix}/ShiftWidget.app" ~/Applications/
    EOS
  end

  service do
    run [opt_prefix/"ShiftWidget.app/Contents/MacOS/ShiftWidget"]
    process_type :interactive
  end

  test do
    assert_predicate prefix/"ShiftWidget.app/Contents/MacOS/ShiftWidget", :executable?
    assert_match "local.shiftwidget", (prefix/"ShiftWidget.app/Contents/Info.plist").read
  end
end
