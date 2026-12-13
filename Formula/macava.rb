class Macava < Formula
  desc "Cava-style terminal audio visualizer for macOS"
  homepage "https://github.com/loganvsyou/macava"
  url "https://github.com/loganvsyou/macava/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "63a955ac8dad73ab9b8f9d880b8bfde9a6a7d2abf66e57c157ff4cec2fc098fa"
  license "GPL-3.0-or-later"
  head "https://github.com/loganvsyou/macava.git", branch: "main"

  depends_on "rust" => :build
  # System audio capture uses CoreAudio process taps (macOS 14.2+).
  depends_on macos: :sonoma

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "terminal audio visualizer", shell_output("#{bin}/macava --help")

    ENV["XDG_CONFIG_HOME"] = testpath
    system bin/"macava", "--write-config"
    assert_path_exists testpath/"macava/config.toml"
  end
end
