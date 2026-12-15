class OhMyGraph < Formula
  desc "MCP-compatible knowledge graph server with HTTP transport and in-memory caching"
  homepage "https://github.com/h0n9/oh-my-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.24.0/oh-my-graph_darwin_arm64.tar.gz"
      sha256 "05a258bcd271e0f481084ce88cecb408e4203ff2019921b9cab7056ea10eae2a" # darwin_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.24.0/oh-my-graph_darwin_amd64.tar.gz"
      sha256 "4226d1a25834789db1c38d24a6d157474a6ea6517c4b5c7ec8201f7cf64e3158" # darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.24.0/oh-my-graph_linux_arm64.tar.gz"
      sha256 "7d4d0f017417eb4ab492e34db03672e787b353f21685c7f4609c6206b102ce70" # linux_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.24.0/oh-my-graph_linux_amd64.tar.gz"
      sha256 "3c782770404a16e92d17101552b76f7dcded9baf40a5aaaca475d694742fdcd4" # linux_amd64
    end
  end

  def install
    bin.install "oh-my-graph"
  end

  service do
    run [opt_bin/"oh-my-graph", "--port", "7780"]
    keep_alive true
    log_path var/"log/oh-my-graph.log"
    error_log_path var/"log/oh-my-graph.log"
  end

  test do
    port = free_port
    pid = fork { exec bin/"oh-my-graph", "--port", port.to_s, "--data", testpath.to_s }
    sleep 1
    assert_match "oh-my-graph", shell_output("curl -sf http://localhost:#{port}/")
  ensure
    Process.kill("TERM", pid)
    Process.wait(pid)
  end
end
