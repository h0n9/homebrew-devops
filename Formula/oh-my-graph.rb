class OhMyGraph < Formula
  desc "MCP-compatible knowledge graph server with HTTP transport and in-memory caching"
  homepage "https://github.com/h0n9/oh-my-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.22.0/oh-my-graph_darwin_arm64.tar.gz"
      sha256 "5722b5bd7e1a5c6986d3711fdbeb987574557a9ae7ab7a93a868d901aede0b66" # darwin_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.22.0/oh-my-graph_darwin_amd64.tar.gz"
      sha256 "b709adc7b8d5b953c140f2aed3b95582b452308ce7ba35e8d2903e6b290d56a2" # darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.22.0/oh-my-graph_linux_arm64.tar.gz"
      sha256 "0a8b6635e20d264535273f9321c90f14e7f9dd863c397bb8d9796afc119fb974" # linux_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.22.0/oh-my-graph_linux_amd64.tar.gz"
      sha256 "d7088adaf59a306a66319cb8b73867bbe5bd01a51c995d6ea9067ae712a5cdbe" # linux_amd64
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
