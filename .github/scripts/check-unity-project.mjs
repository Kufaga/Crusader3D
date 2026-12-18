#!/usr/bin/env node

import { existsSync, readFileSync } from 'node:fs';

const required = [
  'ProjectSettings/ProjectVersion.txt',
  'Packages/manifest.json',
  'Packages/packages-lock.json',
  'Assets/Scenes/SampleScene.unity',
  'Assets/Scenes/SampleScene.unity.meta',
  'Assets/Settings/PC_RPAsset.asset',
  'Assets/Settings/PC_RPAsset.asset.meta',
  'Assets/Tests.meta',
  'Assets/Tests/EditMode.meta',
  'Assets/Tests/EditMode/Crusader3D.Tests.EditMode.asmdef',
  'Assets/Tests/EditMode/Crusader3D.Tests.EditMode.asmdef.meta',
  'Assets/Tests/EditMode/ProjectSmokeTests.cs',
  'Assets/Tests/EditMode/ProjectSmokeTests.cs.meta',
  'Assets/Tests/PlayMode.meta',
  'Assets/Tests/PlayMode/Crusader3D.Tests.PlayMode.asmdef',
  'Assets/Tests/PlayMode/Crusader3D.Tests.PlayMode.asmdef.meta',
  'Assets/Tests/PlayMode/PlayerLoopSmokeTests.cs',
  'Assets/Tests/PlayMode/PlayerLoopSmokeTests.cs.meta',
];

const missing = required.filter((file) => !existsSync(file));
const version = existsSync(required[0]) ? readFileSync(required[0], 'utf8') : '';
const manifest = existsSync(required[1]) ? JSON.parse(readFileSync(required[1], 'utf8')) : {};

if (!/^m_EditorVersion: 6000\.7\.0f1$/m.test(version)) {
  console.error('Unity Editor version is not pinned to 6000.7.0f1.');
  process.exitCode = 1;
}
if (!manifest.dependencies?.['com.unity.render-pipelines.universal'] ||
    !manifest.dependencies?.['com.unity.test-framework']) {
  console.error('URP or Unity Test Framework is missing from Packages/manifest.json.');
  process.exitCode = 1;
}
if (missing.length) {
  console.error(`Incomplete Unity project; missing: ${missing.join(', ')}`);
  process.exitCode = 1;
}
if (!process.exitCode) console.log('Unity project preflight passed.');
