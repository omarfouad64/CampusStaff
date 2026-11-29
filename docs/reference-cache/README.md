# CampusStaff reference PDF cache

The local cache mirrors the `ref/` PDF paths under this directory and changes `.pdf` to `.md`. The original course handouts, local conversions, and extracted images stay in the supplied archive and this ignored cache. The public [reference guide](../reference-guide.md) summarizes the requirements and links them to the runnable code.

Nutrient PDF to Markdown 1.4.3 converted all 13 PDFs in Standard mode. All outputs were nonempty. The two administrative records also have local conversions and a separate local inventory. The table lists the other 11 PDFs. Paths in the first column are relative to `ref/` and paths in the second are relative to this directory.

| Source PDF | Local Markdown | Source SHA-256 | Conversion notes |
| --- | --- | --- | --- |
| `AI policy.pdf` | `AI policy.md` | `0adc45fcbd052c4a854e30bd6e4af9b42adb2e0715d71fcf10bb022d4e62ea7f` | Opening text has fragments. The policy bullets are readable. |
| `Prompting guidelines.pdf` | `Prompting guidelines.md` | `622106468168fce96bbb4ef14a0803c95b9aeeb69795ddb61b4ea00514a27331` | Course guidance and examples. |
| `MS1/Milestone 1 Project Description.pdf` | `MS1/Milestone 1 Project Description.md` | `e9320eea3dd91212b4c1e499755e209dca35ca438740b87c92d5dd9fcac2d05b` | Domain and modeling requirements. |
| `MS1/Files/DB EERD.pdf` | `MS1/Files/DB EERD.md` | `c2f2c0b99f9d2e4439d173b9b75ccef2b0e7670c0c56c3d431a3889b4165f65e` | Image export captures diagram fragments. Read the full diagram in the original. |
| `MS1/Files/Submission/EERD Final.pdf` | `MS1/Files/Submission/EERD Final.md` | `1335c8f83571654971ff3a0cf48ba3f3755a5235ae013ec97dff48216a19e9ba` | Image export captures diagram fragments. Read cardinalities in the original. |
| `MS1/Files/Submission/Relational Schema Final.pdf` | `MS1/Files/Submission/Relational Schema Final.md` | `18edbfe1d7f3881421d05de7ace0349f406e9d2d707405382eb52de570ec1ba2` | Relation lists and key references are searchable. |
| `MS2/Milestone 2 Q and A.pdf` | `MS2/Milestone 2 Q and A.md` | `98f83d27f13c8d00c8edc8f1d3ad10fec30c839e5d966573a8103d2125d9e6db` | Clarifies leave, approval, replacement and deduction rules. |
| `MS2/Milestone 2 schema to work with.pdf` | `MS2/Milestone 2 schema to work with.md` | `b619524e14660739bfde990450c54c5f5fae6eb41c08ba60fc6e159cfcda9b74` | Schema text is searchable. Check the PDF for formatting and keys. |
| `MS2/Milestone 2 Updated Description.pdf` | `MS2/Milestone 2 Updated Description.md` | `49e14b23de952c537451e7835deda70bfbf405290e6ac8462a5c4f94b078d95c` | Includes SQL signatures and table contracts. |
| `MS3/Milestone 3 ASP.net Guide.pdf` | `MS3/Milestone 3 ASP.net Guide.md` | `6113f44d857e2f9bdb5b1a0e94e098c2404924672e89c2221a0282b7ba49a7af` | Connection-string and Visual Studio setup text. |
| `MS3/Milestone 3 Description.pdf` | `MS3/Milestone 3 Description.md` | `bd69c9f92b254bce6d755bc358b87f80abc7c4f02b1d46741fffcdd99de8650d` | Academic part 1 wraps out of order. Consult the original for the exact wording. |

## Refresh a cached source

1. With the original PDFs available locally, compare each source to its recorded hash using `Get-FileHash -Algorithm SHA256` or `sha256sum`. Reuse the cache while the source hash matches and the Markdown is nonempty.
2. Reconvert a missing or changed source with the PDF to Markdown skill. Use `"$SKILL_DIR/bin/pdf-to-markdown" INPUT.pdf OUTPUT.md` where the wrapper is available, or `nutrient-windows-amd64.exe pdf-to-markdown INPUT.pdf OUTPUT.md` with the installed Windows CLI. Quote paths with spaces.
3. Add `--enable-image-export` for the two EERD sources. Keep any generated resource directories beside their Markdown. Verify the new output and update the source hash and affected references.
