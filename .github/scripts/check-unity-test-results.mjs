#!/usr/bin/env node

import { existsSync, readFileSync, readdirSync, statSync } from 'node:fs';
import { join } from 'node:path';

const root = process.argv[2];
if (!root || !existsSync(root)) {
  console.error('Unity test artifacts directory is missing.');
  process.exit(1);
}

function resultFiles(directory) {
  return readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const path = join(directory, entry.name);
    if (entry.isDirectory()) return resultFiles(path);
    return /results\.xml$/i.test(entry.name) ? [path] : [];
  });
}

const files = statSync(root).isFile() ? [root] : resultFiles(root);
if (files.length !== 1) {
  console.error(`Expected one Unity results XML, found ${files.length}.`);
  process.exit(1);
}

const xml = readFileSync(files[0], 'utf8');
const run = xml.match(/<test-run\b[^>]*>/);
const total = run?.[0].match(/\btotal="(\d+)"/);
const passed = run?.[0].match(/\bpassed="(\d+)"/);
const result = run?.[0].match(/\bresult="([^"]+)"/);
if (!total || Number(total[1]) < 1 || !passed || Number(passed[1]) !== Number(total[1]) || result?.[1] !== 'Passed') {
  console.error('Unity tests did not produce a nonempty, fully passing result.');
  process.exit(1);
}
console.log(`Unity tests passed: ${passed[1]}/${total[1]}.`);
