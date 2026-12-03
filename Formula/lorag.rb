class Lorag < Formula
  desc "Local memory and search for AI agents, over MCP"
  homepage "https://github.com/raucheacho/lorag"
  license "MIT"

  # Local extraction: PDF pages, audio and video transcription, OCR.
  depends_on "ffmpeg"
  depends_on "poppler"
  depends_on "tesseract"
  depends_on "whisper.cpp"

  on_macos do
    on_arm do
      url "https://github.com/raucheacho/lorag/releases/download/v0.1.10/lorag_0.1.10_darwin_arm64.tar.gz"
      sha256 "35b9d56724c721351c770fc3e45d40d617d9b034a601e0bfc00ab97e93c001dd"
    end
    on_intel do
      url "https://github.com/raucheacho/lorag/releases/download/v0.1.10/lorag_0.1.10_darwin_amd64.tar.gz"
      sha256 "2568dc132ada135fe4bdaa999facc4c63ddd97d5487db3124bcea5a0f3c8ada9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raucheacho/lorag/releases/download/v0.1.10/lorag_0.1.10_linux_arm64.tar.gz"
      sha256 "bc173885a7af78179e5598fc3279652ea9d73d33e796f81d18aefafbfa896213"
    end
    on_intel do
      url "https://github.com/raucheacho/lorag/releases/download/v0.1.10/lorag_0.1.10_linux_amd64.tar.gz"
      sha256 "28fdd5812042ec8ecae5972047750e3f9365f97ce3b550e04c0f036805a0ef62"
    end
  end

  def install
    bin.install "lorag", "loragctl"
    prefix.install_metafiles
    # install_metafiles already took LICENSE.vectixdb; NOTICE.vectixdb is left.
    prefix.install Dir["*.vectixdb"]
  end

  service do
    run [opt_bin/"lorag", "server"]
    keep_alive true
    # pdftotext, ffmpeg, whisper-cli and tesseract are found on this PATH.
    environment_variables PATH: std_service_path_env
    log_path var/"log/lorag.log"
    error_log_path var/"log/lorag.log"
  end

  def caveats
    <<~TEXT
      Lorag needs Ollama for embeddings (https://ollama.com):
        ollama pull bge-m3

      Data is stored in ~/.lorag/data. The Studio is on http://localhost:7411:
        lorag open
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lorag version")
    assert_match version.to_s, shell_output("#{bin}/loragctl version")
  end
end
