class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "1baac48032ea722afe335e6a778ce352f76d5abf98d3c940452cd5f8799e3a2b"
  license "MIT"

  depends_on "go" => :build
  depends_on "chromaprint"
  depends_on "ffmpeg"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version} -X main.updateMode=managed -X main.packageManager=homebrew"), "./cmd/sonik"
    generate_completions_from_executable(bin/"sonik", "completions")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sonik version")
    assert_match "complete", shell_output("#{bin}/sonik completions bash")
  end
end
