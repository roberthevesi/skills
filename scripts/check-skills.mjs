#!/usr/bin/env node
// Checks every skill against the Agent Skills specification and this repository's
// own rules (AGENTS.md). Run: node scripts/check-skills.mjs
import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { join } from "node:path";
import { isDeepStrictEqual } from "node:util";

const root = new URL("..", import.meta.url).pathname;
const pluginDir = join(root, "plugins/wright");
const skillsDir = join(pluginDir, "skills");
const COMMANDS = ["start", "ask", "plan", "design", "build", "audit", "deploy", "done"];
const MAX_LINES = 200;
const TRIGGER_WINDOW = 150;
const errors = [];
const fail = (where, message) => errors.push(`${where}: ${message}`);

function frontmatter(text) {
  const match = text.match(/^---\n([\s\S]*?)\n---\n/);
  if (!match) return null;
  const fields = {};
  for (const line of match[1].split("\n")) {
    const pair = line.match(/^([a-z-]+):\s*(.*)$/);
    if (!pair) continue;
    const quoted = pair[2].match(/^"(.*)"$/);
    fields[pair[1]] = quoted ? quoted[1].replace(/\\(["\\])/g, "$1") : pair[2];
  }
  return fields;
}

const names = readdirSync(skillsDir).filter((entry) =>
  statSync(join(skillsDir, entry)).isDirectory(),
);
const template = readFileSync(join(skillsDir, "setup/assets/profile-template.md"), "utf8");
const profileSections = new Set(
  [...template.matchAll(/^## (.+)$/gm)].map((heading) => heading[1].trim()),
);

for (const name of names) {
  const where = `plugins/wright/skills/${name}`;
  const file = join(skillsDir, name, "SKILL.md");
  if (!existsSync(file)) {
    fail(where, "missing SKILL.md");
    continue;
  }
  const text = readFileSync(file, "utf8");
  const fields = frontmatter(text);
  if (!fields) {
    fail(where, "missing YAML frontmatter");
    continue;
  }

  // Agent Skills specification.
  if (fields.name !== name) fail(where, `name "${fields.name}" must equal the folder name`);
  if (!/^[a-z0-9]+(-[a-z0-9]+)*$/.test(fields.name ?? "") || fields.name.length > 64)
    fail(where, "name must be lowercase letters, digits and single hyphens, at most 64 characters");
  if (!fields.description) fail(where, "description is required");
  if (!/^description: ".*"$/m.test(text))
    fail(where, 'description must be in double quotes (a " #" would otherwise start a YAML comment)');
  else if (fields.description.length > 1024) fail(where, "description is longer than 1024 characters");

  // Commands versus agent skills.
  const isCommand = COMMANDS.includes(name);
  const userOnly = fields["disable-model-invocation"] === "true";
  const yamlPath = join(skillsDir, name, "agents/openai.yaml");
  const explicitOnly =
    existsSync(yamlPath) && /allow_implicit_invocation:\s*false/.test(readFileSync(yamlPath, "utf8"));
  if (isCommand && !userOnly) fail(where, "a command needs disable-model-invocation: true");
  if (isCommand && !explicitOnly)
    fail(where, "a command needs agents/openai.yaml with policy.allow_implicit_invocation: false");
  if (!isCommand && (userOnly || explicitOnly))
    fail(where, "an agent skill must stay model-invoked (it is not in the command list)");
  // Agents with many skills installed see only the start of each description, so the
  // phrases that should start an agent skill must come first.
  if (!isCommand && !(fields.description ?? "").slice(0, TRIGGER_WINDOW).includes("Use when"))
    fail(where, `description must say "Use when…" within its first ${TRIGGER_WINDOW} characters`);

  // Size.
  const lines = text.split("\n").length;
  if (lines > MAX_LINES) fail(where, `${lines} lines; move detail into references/ (limit ${MAX_LINES})`);

  // References to other skills and to profile sections must resolve.
  for (const [, skill] of text.matchAll(/the `([a-z0-9-]+)` skill/g))
    if (!names.includes(skill)) fail(where, `refers to unknown skill "${skill}"`);
  for (const [, skill] of text.matchAll(/Run `([a-z0-9-]+)`/g))
    if (!names.includes(skill)) fail(where, `runs unknown skill "${skill}"`);
  for (const [, section] of text.matchAll(/\*\*([A-Z][A-Za-z ]+)\*\* section/g))
    if (!profileSections.has(section)) fail(where, `refers to unknown profile section "${section}"`);
  if (!isCommand)
    for (const [, command] of text.matchAll(/the `([a-z0-9-]+)` command/g))
      if (!COMMANDS.includes(command)) fail(where, `refers to unknown command "${command}"`);
}

for (const command of COMMANDS)
  if (!names.includes(command)) fail(`plugins/wright/skills/${command}`, "command folder is missing");

// Every skill is listed in the README.
const readme = readFileSync(join(root, "README.md"), "utf8");
for (const name of names)
  if (!readme.includes(`| \`${name}\` |`)) fail("README.md", `skill "${name}" is not listed`);

// Every agent skill has a trigger test, so a description that stops starting it is caught.
for (const name of names.filter((name) => !COMMANDS.includes(name))) {
  const test = `evals/${name}-triggers`;
  const grader = join(root, test, "graders/skill-fired.md");
  if (!existsSync(join(root, test, "prompt.md")) || !existsSync(grader))
    fail(test, `agent skill "${name}" needs a trigger test (prompt.md and graders/skill-fired.md)`);
  else if (!readFileSync(grader, "utf8").includes(`(?:wright:)?${name}"`))
    fail(test, `the grader must look for the "${name}" skill`);
}

// Plugin and marketplace versions match.
const plugin = JSON.parse(readFileSync(join(pluginDir, ".claude-plugin/plugin.json"), "utf8"));
const marketplace = JSON.parse(readFileSync(join(root, ".claude-plugin/marketplace.json"), "utf8"));
const entry = marketplace.plugins.find((item) => item.name === plugin.name);
if (!entry) fail(".claude-plugin/marketplace.json", `no entry for plugin "${plugin.name}"`);
else if (entry.version !== plugin.version)
  fail(".claude-plugin", `plugin.json ${plugin.version} and marketplace.json ${entry.version} differ`);

// The profile reference and the example cover exactly the template's sections.
for (const file of ["docs/profile.md", "examples/wright.md"]) {
  const headings = new Set(
    [...readFileSync(join(root, file), "utf8").matchAll(/^## (.+)$/gm)].map((h) => h[1].trim()),
  );
  for (const section of profileSections)
    if (!headings.has(section)) fail(file, `missing profile section "${section}"`);
  for (const heading of headings)
    if (!profileSections.has(heading)) fail(file, `section "${heading}" is not in the template`);
}

// Every issue comment a skill posts has a template in the scope skill.
const templates = readFileSync(join(skillsDir, "scope/assets/comments.md"), "utf8");
for (const name of names) {
  const text = readFileSync(join(skillsDir, name, "SKILL.md"), "utf8");
  for (const [, kind] of text.matchAll(/`wright: ([a-z-]+)` (?:comment|progress)/g))
    if (!new RegExp(`^## wright: ${kind}$`, "m").test(templates))
      fail(`plugins/wright/skills/${name}`, `posts a "wright: ${kind}" comment with no template in scope/assets/comments.md`);
}

// The Claude directory refuses hooks of every type, and every file other than Markdown,
// text, JSON, YAML and images, from publishers that aren't a Verified organization.
// Hooks and servers can come from a folder, a manifest key, or a configuration file that
// Claude Code loads on its own; refuse all of them.
if (existsSync(join(pluginDir, "hooks"))) fail("plugins/wright/hooks", "the directory refuses plugin hooks");
for (const key of ["hooks", "mcpServers", "lspServers"]) {
  if (key in plugin) fail("plugins/wright/.claude-plugin/plugin.json", `declares "${key}", which the directory refuses`);
  if (entry && key in entry) fail(".claude-plugin/marketplace.json", `the wright entry declares "${key}", which the directory refuses`);
}
for (const file of [".mcp.json", ".lsp.json"])
  if (existsSync(join(pluginDir, file))) fail(`plugins/wright/${file}`, "the directory refuses plugin servers");

// The Claude directory refuses an update whose name, displayName or author differs from the
// live version's. Change these only together with a listing change the directory accepts.
const LIVE_IDENTITY = {
  name: "wright",
  displayName: undefined,
  author: { name: "Robert Hevesi", url: "https://github.com/roberthevesi" },
};
for (const [key, live] of Object.entries(LIVE_IDENTITY))
  if (!isDeepStrictEqual(plugin[key], live))
    fail("plugins/wright/.claude-plugin/plugin.json", `"${key}" must match the live listing: ${JSON.stringify(live) ?? "not set"}`);

// The changelog has an entry for the current version.
const changelog = readFileSync(join(root, "CHANGELOG.md"), "utf8");
if (!changelog.includes(`## [${plugin.version}]`))
  fail("CHANGELOG.md", `no entry for version ${plugin.version}`);

// The Claude plugin directory refuses plugin text that names agent instruction files,
// shell or package-manager commands, settings or credentials files, $VARIABLES,
// command-line options, or steps that start another AI agent. It matches words, so
// keep every text file inside the plugin free of them.
const forbidden = [
  [/\b(AGENTS|CLAUDE|GEMINI)\.md\b/i, "names an agent instruction file"],
  [/\b(npm|npx|pnpm|yarn|pip|pipx|uvx|brew|bunx)\b/, "names a package manager"],
  [/`(git|gh|curl|wget|bash|sh|set|source|cd|sudo)\s[^`]*`/, "contains a shell command"],
  [/(^|[\s(`])\.env\b|\.mcp\.json|settings(\.local)?\.json|\.npmrc/, "names a settings or credentials file"],
  [/\$[A-Z_{][A-Z0-9_}]*/, "contains a $VARIABLE"],
  [/(^|[\s(`[])--[a-z][a-z-]+/, "contains a command-line option"],
  [/\b(sub-?agents?|helper agents?|Skill tool|Claude Code)\b/i, "names an agent tool or starts another agent"],
];
function walk(dir) {
  return readdirSync(dir).flatMap((entry) => {
    const path = join(dir, entry);
    return statSync(path).isDirectory() ? walk(path) : [path];
  });
}
// Once the plugin is live, the directory refuses any update to a plugin that holds web
// addresses or code blocks anywhere, even in files the update leaves unchanged. The one
// exception is the author's address in the manifest, which must match the live version.
// Only the first "url" field holding exactly that address is exempt, however it is formatted.
const webAddress = /https?:(\/|\\\/){2}|www\./;
const manifestFile = join(pluginDir, ".claude-plugin/plugin.json");
const withoutAuthorUrl = (text) =>
  text.replace(/"url"\s*:\s*"([^"]*)"/, (field, url) =>
    url === LIVE_IDENTITY.author.url ? '"url": ""' : field,
  );
const textFile = /\.(md|markdown|txt|json|ya?ml)$/i;
const imageFile = /\.(png|jpe?g|gif|webp|ico)$/i;
const markdownFile = /\.(md|markdown)$/i;
for (const file of walk(pluginDir).filter((f) => !textFile.test(f) && !imageFile.test(f) && !f.endsWith(".DS_Store")))
  fail(file.slice(root.length), "the directory refuses this file type (only Markdown, text, JSON, YAML and images)");

// A line opens a fenced code block, also inside block quotes ("> ```").
const fence = /^\s*(>\s*)*(```|~~~)/;
// A line indented four spaces or a tab after a blank line is an indented code block in
// Markdown, unless it continues a list item.
const listItem = /^\s*([-*+]|\d+[.)])\s/;
for (const file of walk(pluginDir).filter((f) => textFile.test(f))) {
  const markdown = markdownFile.test(file);
  let previousBlank = true;
  let inList = false;
  let inComment = false; // inside an HTML comment, where indentation means nothing
  const raw = readFileSync(file, "utf8");
  (file === manifestFile ? withoutAuthorUrl(raw) : raw)
    .split("\n")
    .forEach((line, i) => {
      const where = `${file.slice(root.length)}:${i + 1}`;
      for (const [pattern, why] of forbidden)
        if (pattern.test(line)) fail(where, `${why}: ${line.trim().slice(0, 80)}`);
      if (webAddress.test(line)) fail(where, `contains a web address: ${line.trim().slice(0, 80)}`);
      if (fence.test(line)) fail(where, "contains a code block");
      const blank = line.trim() === "";
      const commentBefore = inComment;
      if (markdown) {
        const opens = line.lastIndexOf("<!--");
        const closes = line.lastIndexOf("-->");
        if (opens > closes) inComment = true;
        else if (closes > -1) inComment = false;
      }
      if (markdown && !blank && !commentBefore) {
        if (previousBlank && !inList && /^( {4,}|\t)\S/.test(line)) fail(where, "contains an indented code block");
        if (listItem.test(line)) inList = true;
        else if (!/^\s/.test(line)) inList = false;
      }
      previousBlank = blank;
    });
}

if (errors.length) {
  console.error(errors.join("\n"));
  console.error(`\n${errors.length} problem(s) in ${names.length} skills.`);
  process.exit(1);
}
console.log(`${names.length} skills OK (${COMMANDS.length} commands, ${names.length - COMMANDS.length} agent skills).`);
