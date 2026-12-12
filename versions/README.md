# Numbered Huss WindUI downloads

Use `versions/1.0.0.lua` for the frozen 1.0.0 snapshot. For the changing latest build, use `dist/main.lua` on `review/huss-theme`.

| Version | Source commit | SHA-256 | Status |
| --- | --- | --- | --- |
| 1.0.0 | 3dcd1bde4f9c8893d06a3ddb86fb653a12891a67 | 7cc2a046c2a0a7838208dc55abad99216ce082da0a20287749ac9fa0254f89a8 | Review snapshot; existing testing limits apply |

Maintainer policy: numbered files are write-once. Never edit, rebuild in place, or redirect an existing number. Publish the exact checked bundle under a new number for an update. The existing CI job stages only the changing dist bundle, its checksum and build/package.lua, so it leaves numbered copies unchanged. Full commit URLs remain available for Git-level immutable pinning. Creating a numbered file does not create a Git tag, GitHub release or merge. Preserve MIT license and upstream credits.
