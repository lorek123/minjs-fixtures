const fs = require("node:fs"), path = require("node:path");
const comps = JSON.parse(fs.readFileSync(process.argv[2], "utf8")).components ?? [];
const files = (c) => (c.properties ?? []).filter((p) => /SrcFile/.test(p.name)).flatMap((p) => p.value.split(/[\\/]/).slice(-2, -1));
const count = {}, list = {};
const add = (k, line) => { count[k] = (count[k] ?? 0) + 1; (list[k] ??= []).push(line); };
for (const row of fs.readFileSync("expected.tsv", "utf8").trim().split("\n").slice(1)) {
  const [purl, file] = row.split("\t"), spec = decodeURIComponent(purl.slice(8)), dir = spec.replace(/[@/]/g, "_");
  const got = comps.filter((c) => files(c).includes(dir)).map((c) => c.purl);
  const head = fs.readFileSync(path.join("fixtures", dir, path.basename(file)), "utf8").slice(0, 600);
  const stated = head.includes(spec.slice(spec.lastIndexOf("@") + 1));
  if (got.length === 1 && got[0] === purl) add("right", purl);
  else if (got.length) add("wrong", `${purl}  got ${got.join(", ")}`);
  else add(stated ? "missed, version is in the banner" : "missed, version is not in the banner", purl);
}
for (const c of comps.filter((c) => files(c).includes("no-package"))) add("false, banner names no package", c.purl);
for (const k in list) console.log(`\n${k}: ${count[k]}\n  ${list[k].join("\n  ")}`);
console.log("\n", count);
