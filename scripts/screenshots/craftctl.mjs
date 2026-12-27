#!/usr/bin/env node
// Sends JSON-line requests to a Craft app's control channel (the app's `--control <port>`) and
// prints one reply per line. Used by the per-app scripts in this folder to take wiki screenshots.
//
//   node craftctl.mjs --port 47878 --token-file <file> '{"method":"ui.screenshot","params":{"path":"/abs/x.png"}}'
//   node craftctl.mjs --port 47878 --token-file <file> --script steps.jsonl
//
// A script holds one request per line. Blank lines and lines starting with # are skipped, and
// {"sleep": 500} waits that many milliseconds. Exits 1 at the first reply that is not ok.
import net from 'node:net';
import { readFileSync } from 'node:fs';

export function parseArgs(argv) {
  const out = { host: '127.0.0.1', requests: [], timeout: 30000 };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--port') out.port = Number(argv[++i]);
    else if (a === '--token-file') out.tokenFile = argv[++i];
    else if (a === '--timeout') out.timeout = Number(argv[++i]);
    else if (a === '--script') out.requests.push(...parseScript(readFileSync(argv[++i], 'utf8')));
    else out.requests.push(JSON.parse(a));
  }
  if (!Number.isInteger(out.port) || out.port < 1 || out.port > 65535) throw new Error('--port <1-65535> is required');
  return out;
}

export function parseScript(text) {
  return text.split('\n').map((l) => l.trim()).filter((l) => l && !l.startsWith('#')).map((l) => JSON.parse(l));
}

// Yields the socket's lines, split on \n only: readline also splits on U+2028, which a reply may hold.
export async function* splitLines(stream) {
  let rest = '';
  for await (const chunk of stream.setEncoding('utf8')) {
    const parts = (rest + chunk).split('\n');
    rest = parts.pop();
    yield* parts;
  }
  if (rest) yield rest;
}

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  const socket = net.connect(opts.port, opts.host);
  await new Promise((resolve, reject) => socket.once('connect', resolve).once('error', reject));
  const lines = splitLines(socket);
  let n = 0;
  const call = async (request) => {
    const id = request.id ?? `w${++n}`;
    socket.write(`${JSON.stringify({ ...request, id })}\n`);
    const timer = setTimeout(() => { console.error(`timed out waiting for ${request.method}`); process.exit(1); }, opts.timeout);
    // Apps may send event lines between replies: skip anything that is not this request's reply.
    for (;;) {
      const { value, done } = await lines.next();
      if (done) throw new Error(`connection closed before the reply to ${request.method}`);
      const reply = JSON.parse(value);
      if (reply.id === id) { clearTimeout(timer); return reply; }
    }
  };
  if (opts.tokenFile) {
    const reply = await call({ method: 'auth', params: { token: readFileSync(opts.tokenFile, 'utf8').trim() } });
    if (!reply.ok) throw new Error(`authentication failed: ${reply.error}`);
  }
  for (const request of opts.requests) {
    if (typeof request.sleep === 'number') { await new Promise((r) => setTimeout(r, request.sleep)); continue; }
    const reply = await call(request);
    console.log(JSON.stringify(reply));
    if (reply.ok === false || reply.error) { console.error(`${request.method} failed`); process.exit(1); }
  }
  socket.end();
}

if (process.argv[1] && import.meta.url.endsWith(process.argv[1].split('/').pop())) {
  main().catch((error) => { console.error(error.message); process.exit(1); });
}
