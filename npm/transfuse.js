#!/usr/bin/env node
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const targets = { "darwin arm64": "macos-arm64", "linux x64": "linux-x86_64", "linux arm64": "linux-aarch64" };
const target = targets[`${process.platform} ${process.arch}`];
if (!target) {
    console.error("transfuse runs on Apple silicon Macs and on Linux (x86_64 or arm64)");
    process.exit(1);
}
const binary = fileURLToPath(new URL(`bin/transfuse-${target}`, import.meta.url));
const ran = spawnSync(binary, process.argv.slice(2), { stdio: "inherit" });
if (ran.error) throw ran.error;
process.exit(ran.status ?? 1);
