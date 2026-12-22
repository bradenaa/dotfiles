// ccstatusline custom-command widget: shows running subagents, e.g.
// "⚙ 2 agents", or nothing when none are running (the widget then hides).
// Claude Code passes the session JSON on stdin; each subagent writes
// <session>/subagents/agent-<id>.jsonl plus a .meta.json with "finished".
import fs from "node:fs";
import path from "node:path";

// A crashed or killed agent never gets finished: true; ignore it once its
// transcript has been idle this long.
const STALE_MS = 10 * 60 * 1000;

let transcript;
try {
  transcript = JSON.parse(fs.readFileSync(0, "utf8")).transcript_path;
} catch {}
if (!transcript) process.exit(0);

const { dir, name } = path.parse(transcript);
const running = [];
for (const subDir of [
  path.join(dir, name, "subagents"),
  path.join(dir, "subagents"),
]) {
  let entries;
  try {
    entries = fs.readdirSync(subDir);
  } catch {
    continue;
  }
  for (const entry of entries) {
    if (!entry.endsWith(".meta.json")) continue;
    try {
      const meta = JSON.parse(
        fs.readFileSync(path.join(subDir, entry), "utf8"),
      );
      if (meta.finished === true) continue;
      const log = path.join(subDir, entry.replace(/\.meta\.json$/, ".jsonl"));
      const lastWrite = fs.statSync(
        fs.existsSync(log) ? log : path.join(subDir, entry),
      ).mtimeMs;
      if (Date.now() - lastWrite > STALE_MS) continue;
      running.push(meta);
    } catch {}
  }
}

if (running.length === 1) {
  const label = running[0].description || running[0].agentType || "agent";
  process.stdout.write(
    `⚙ ${label.length > 30 ? `${label.slice(0, 29)}…` : label}`,
  );
} else if (running.length > 1) {
  process.stdout.write(`⚙ ${running.length} agents`);
}
