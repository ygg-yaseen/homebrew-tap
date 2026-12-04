class ShiftScheduler < Formula
  desc "24/7 employee shift scheduler with teams, roles and two-step verification"
  homepage "https://github.com/ygg-yaseen/shift-scheduler"
  # Private repository: downloaded over SSH, so it needs a GitHub account with access.
  url "git@github.com:ygg-yaseen/shift-scheduler.git",
      using:    :git,
      tag:      "v1.0.0",
      revision: "fef0d69fb497e68914997c651dd183f2f3b9ccf9"
  license :cannot_represent

  depends_on "node"

  def install
    libexec.install Dir["*"]
    # Keep the database outside the Cellar so upgrades and reinstalls never touch it.
    (bin/"shift-scheduler").write_env_script libexec/"bin/shift-scheduler.js",
      PATH:    "#{Formula["node"].opt_bin}:$PATH",
      DB_PATH: "${DB_PATH:-#{var}/shift-scheduler/shifts.db}"
  end

  def post_install
    (var/"shift-scheduler").mkpath
    (var/"log").mkpath
  end

  def caveats
    <<~EOS
      Data is stored in:
        #{var}/shift-scheduler/shifts.db

      Open http://localhost:3000 after starting it to create the first super admin.
      Serve it over HTTPS (and set COOKIE_SECURE=1) before inviting other people.
      Run `shift-scheduler help` for commands and settings.
    EOS
  end

  service do
    run [opt_bin/"shift-scheduler", "start"]
    keep_alive true
    working_dir var/"shift-scheduler"
    environment_variables PORT: "3000", DB_PATH: var/"shift-scheduler/shifts.db"
    log_path var/"log/shift-scheduler.log"
    error_log_path var/"log/shift-scheduler.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/shift-scheduler version").strip
    port = free_port
    pid = spawn({ "PORT" => port.to_s, "DB_PATH" => (testpath/"test.db").to_s }, bin/"shift-scheduler")
    begin
      sleep 2
      assert_match "\"needsSetup\":true", shell_output("curl -s http://127.0.0.1:#{port}/api/setup-status")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
