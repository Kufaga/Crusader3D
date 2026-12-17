#!/usr/bin/env node

import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';

const markdownPaths = execFileSync('git', ['ls-files', '-z', '--', '*.md'], {
  encoding: 'utf8',
}).split('\0').filter(Boolean);

let failures = 0;
for (const file of markdownPaths) {
  const contents = readFileSync(file, 'utf8');
  const links = contents.matchAll(/!?\[[^\]\n]*\]\((<[^>]+>|[^)\s]+)(?:\s+['"][^'"]*['"])?\)/g);
  for (const match of links) {
    const target = match[1].replace(/^<|>$/g, '');
    if (target.startsWith('#') || target.startsWith('//') || /^[a-z][a-z\d+.-]*:/i.test(target)) {
      continue;
    }
    const path = decodeURIComponent(target.split(/[?#]/, 1)[0]);
    const line = contents.slice(0, match.index).split('\n').length;
    if (!path || !existsSync(resolve(dirname(file), path))) {
      // Do not echo target text: a malformed link could contain a credential.
      console.error(`Broken relative link: ${file}:${line}`);
      failures++;
    }
  }
}

console.log(`Checked relative links in ${markdownPaths.length} Markdown files; broken: ${failures}.`);
process.exitCode = failures ? 1 : 0;
