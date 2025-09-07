class Z390 < Formula
  desc "Portable Mainframe Assembler and Emulator"
  homepage "https://z390development.github.io/z390/"
  url "https://github.com/z390development/z390/releases/download/v1.8.3/z390_1.8.3.zip"
  sha256 "7632173b3a80a7a0c34bc225a5575de55fcdb251c4970bf09bd9519fdeac648b"
  license "GPL-2.0-or-later"

  version "1.8.3"

  depends_on "openjdk"

  def install
    # Remove Windows batch files
    rm_rf "bat"
    
    # Install everything to libexec
    libexec.install Dir["*"]
    
    # Make bash scripts executable
    Dir["#{libexec}/bash/*"].each do |script|
      chmod 0755, script if File.file?(script)
    end

    # Create symlinks to scripts in bin
    # Add wrappers because the scripts need Z390_HOME to find z390.jar
    Dir["#{libexec}/bash/*"].each do |script|
      script_name = File.basename(script)
      next unless File.file?(script) && File.executable?(script)
      
      # Create minimal wrapper that just sets Z390_HOME
      (bin/script_name).write <<~EOS
        #!/bin/bash
        export Z390_HOME="#{libexec}"
        exec "#{libexec}/bash/#{script_name}" "$@"
      EOS
      chmod 0755, bin/script_name
    end
  end
end
