import test from 'node:test';
import assert from 'node:assert/strict';
import { Readable } from 'node:stream';
import { parseArgs, parseScript, splitLines, succeeded } from './craftctl.mjs';

test('a script skips blank lines and comments and keeps sleeps', () => {
  assert.deepEqual(parseScript('# open\n\n{"method":"ui.key","params":{"key":"F"}}\n{"sleep":200}\n'), [
    { method: 'ui.key', params: { key: 'F' } }, { sleep: 200 },
  ]);
});

test('arguments need a valid port and collect requests in order', () => {
  assert.throws(() => parseArgs(['{"method":"x"}']), /--port/);
  const opts = parseArgs(['--port', '4000', '--token-file', 't', '{"method":"a"}', '{"method":"b"}']);
  assert.equal(opts.port, 4000);
  assert.equal(opts.tokenFile, 't');
  assert.deepEqual(opts.requests.map((r) => r.method), ['a', 'b']);
});

test('replies split on newlines only, across chunks and around U+2028', async () => {
  const lines = [];
  for await (const line of splitLines(Readable.from(['{"a":"x\u2028y"}\n{"b"', ':1}\n']))) lines.push(JSON.parse(line));
  assert.deepEqual(lines, [{ a: 'x\u2028y' }, { b: 1 }]);
});

test('only a reply that confirms success counts as one', () => {
  assert.equal(succeeded({ id: 'w1', ok: true }), true);
  assert.equal(succeeded({ id: 'w1', result: {} }), true);
  assert.equal(succeeded({ id: 'w1' }), false);
  assert.equal(succeeded({ id: 'w1', ok: false }), false);
  assert.equal(succeeded({ id: 'w1', result: {}, error: 'no' }), false);
  assert.equal(succeeded(null), false);
});

test('an option without its value, or a timeout that is not a positive number, is refused', () => {
  assert.throws(() => parseArgs(['--port', '4000', '--token-file']), /--token-file needs a value/);
  assert.throws(() => parseArgs(['--port', '4000', '--token-file', '--script', 'x']), /--token-file needs a value/);
  assert.throws(() => parseArgs(['--port', '4000', '--timeout', 'soon']), /--timeout/);
  assert.throws(() => parseArgs(['--port', '4000', '--timeout', '0']), /--timeout/);
});
