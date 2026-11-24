import test from 'node:test';
import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { createHash } from 'node:crypto';
import { catalogSnapshot } from '../src/catalog.js';

test('pinned private task fixture cannot enter the public catalog', async () => {
  const raw = await readFile(new URL('./fixtures/task-observations.v1.json', import.meta.url));
  const provenance = JSON.parse(await readFile(new URL('./fixtures/task-observations.provenance.json', import.meta.url)));
  assert.match(provenance.source_commit, /^[a-f0-9]{40}$/);
  assert.equal(createHash('sha256').update(raw).digest('hex'), provenance.sha256);
  const fixture = JSON.parse(raw);
  assert.equal(fixture.schema, 'ragbaz.task-observation-fixtures/v1');
  for (const state of fixture.statuses) {
    const projection = structuredClone(fixture.private_projection);
    projection.cards[0].status = state.status;
    projection.cards[0].lane = state.frog_lane;
    await assert.rejects(() => catalogSnapshot(projection), /Invalid catalog schema/);
  }
});
