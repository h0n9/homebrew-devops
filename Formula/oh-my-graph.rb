class OhMyGraph < Formula
  desc "MCP-compatible knowledge graph server with HTTP transport and in-memory caching"
  homepage "https://github.com/h0n9/oh-my-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.23.0/oh-my-graph_darwin_arm64.tar.gz"
      sha256 "c82ef41d85d58766368c39d94c891c0e9d5949de1341784d8314682881378afa" # darwin_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.23.0/oh-my-graph_darwin_amd64.tar.gz"
      sha256 "cc391e9c5121b419b57979d7f5fdf3b599c3c5cb9c3783d6d5e6ffb9b549f618" # darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.23.0/oh-my-graph_linux_arm64.tar.gz"
      sha256 "a3f722b991197fe79263b9f2e1389c3fdaeb4922de9cfe6af7b1d1ff3e8edbdd" # linux_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.23.0/oh-my-graph_linux_amd64.tar.gz"
      sha256 "68e538537bf8620d58bb0a4664a511eb7e2d3cf903cf7e30d84bcd3d31ccce97" # linux_amd64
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
