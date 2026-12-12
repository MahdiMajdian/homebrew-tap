class SessionMover < Formula
  desc "Switch Claude desktop accounts without losing Claude Code sessions"
  homepage "https://github.com/MahdiMajdian/claude-session-mover"
  url "https://github.com/MahdiMajdian/claude-session-mover/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e51a763f8ee0e270534bad5162c0f93a7c068140364ec9d7f0a72e10819154d0"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "Claude Session Mover.app"
    (bin/"session-mover").write <<~EOS
      #!/bin/bash
      exec bash "#{opt_libexec}/Claude Session Mover.app/Contents/Resources/run.command" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Open Session Mover from the Terminal app (not a terminal inside Claude):
        session-mover
    EOS
  end

  test do
    script = libexec/"Claude Session Mover.app/Contents/Resources/session_mover.py"
    system "/usr/bin/python3", "-c", "import ast, sys; ast.parse(open(sys.argv[1]).read())", script
  end
end
