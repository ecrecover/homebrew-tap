class Sidely < Formula
  desc "Inspect, sign, install and refresh iOS apps from the terminal"
  homepage "https://side.ly/"
  url "https://side.ly/downloads/sidely-0.6.15-macos-arm64.tar.gz"
  version "0.6.15"
  sha256 "99dc11ac782982b5ea6ae95c9dfc02c62e3df1f6549ca5af699319c76727b343"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install "sidely", "sidely-engine"
    bin.install_symlink libexec/"sidely"
    doc.install "ThirdPartyNotices.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sidely --version")
    assert_match '"standalone":true', shell_output("#{bin}/sidely status")
    assert_match "sidely login", shell_output("#{bin}/sidely --help")
  end
end
