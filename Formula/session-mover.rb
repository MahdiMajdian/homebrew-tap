class SessionMover < Formula
  desc "Switch Claude desktop accounts without losing Claude Code sessions"
  homepage "https://github.com/MahdiMajdian/claude-session-mover"
  url "https://github.com/MahdiMajdian/claude-session-mover/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "cf6cc92275137229ed60a24a236fbedc13143f558895209c9267af51af5599db"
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
