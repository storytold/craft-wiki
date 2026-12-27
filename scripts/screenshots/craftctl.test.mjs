import test from 'node:test';
import assert from 'node:assert/strict';
import { parseArgs, parseScript } from './craftctl.mjs';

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
