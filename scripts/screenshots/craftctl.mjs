#!/usr/bin/env node
// Sends JSON-line requests to a Craft app's control channel (the app's `--control <port>`) and
// prints one reply per line. Used by the per-app scripts in this folder to take wiki screenshots.
//
//   node craftctl.mjs --port 47878 --token-file <file> '{"method":"ui.screenshot","params":{"path":"/abs/x.png"}}'
//   node craftctl.mjs --port 47878 --token-file <file> --script steps.jsonl
//
// A script holds one request per line. Blank lines and lines starting with # are skipped, and
// {"sleep": 500} waits that many milliseconds. Exits 1 at the first reply that does not confirm
// success: a reply must hold "ok": true, or a "result" with no "error" for apps that send no "ok".
import net from 'node:net';
import { readFileSync, realpathSync } from 'node:fs';
import { fileURLToPath } from 'node:url';

export function parseArgs(argv) {
  const out = { host: '127.0.0.1', requests: [], timeout: 30000 };
  const value = (i, name) => {
    if (i >= argv.length || argv[i].startsWith('--')) throw new Error(`${name} needs a value`);
    return argv[i];
  };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--port') out.port = Number(value(++i, a));
    else if (a === '--token-file') out.tokenFile = value(++i, a);
    else if (a === '--timeout') out.timeout = Number(value(++i, a));
    else if (a === '--script') out.requests.push(...parseScript(readFileSync(value(++i, a), 'utf8')));
    else out.requests.push(JSON.parse(a));
  }
  if (!Number.isInteger(out.port) || out.port < 1 || out.port > 65535) throw new Error('--port <1-65535> is required');
  if (!Number.isFinite(out.timeout) || out.timeout <= 0) throw new Error('--timeout needs a number of milliseconds above 0');
  return out;
}

export function parseScript(text) {
  return text.split('\n').map((l) => l.trim()).filter((l) => l && !l.startsWith('#')).map((l) => JSON.parse(l));
}

// A reply confirms success with "ok": true, or, from an app that sends no "ok", a "result" and no "error".
export function succeeded(reply) {
  if (reply === null || typeof reply !== 'object' || reply.error) return false;
  return reply.ok === true || (reply.ok === undefined && 'result' in reply);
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
  await new Promise((resolve, reject) => {
    // --timeout covers the connection too: a listener that never accepts would hang it.
    const timer = setTimeout(() => { socket.destroy(); reject(new Error(`timed out connecting to port ${opts.port}`)); }, opts.timeout);
    socket.once('connect', () => { clearTimeout(timer); resolve(); }).once('error', (error) => { clearTimeout(timer); reject(error); });
  });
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
    if (!succeeded(reply)) { console.error(`${request.method} failed`); process.exit(1); }
  }
  socket.end();
}

// Runs only as a program, also when started through a symlink of another name: compare real paths.
const isMain = () => { try { return realpathSync(process.argv[1]) === fileURLToPath(import.meta.url); } catch { return false; } };
if (isMain()) {
  main().catch((error) => { console.error(error.message); process.exit(1); });
}
