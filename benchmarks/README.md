# Published KillerPDF benchmarks

This is the central index for completed KillerPDF benchmark reports and their measured run data.

| Version | Test date | Workload | Report |
| --- | --- | --- | --- |
| 1.9.10 | 2026-12-08 | Release candidate, full corpus and render sets, alternating with 1.9.9 | [Report and CSVs](killerpdf-v1.9.10.md) |
| 1.9.9 | 2026-12-05 | Release candidate, full corpus and render sets, alternating with 1.9.8 | [Report and CSVs](killerpdf-v1.9.9.md) |
| 1.9.8 | 2026-11-27 | Release candidate, full corpus and render sets, alternating with 1.9.7 | [Report and CSVs](killerpdf-v1.9.8.md) |
| 1.9.7 | 2026-11-26 | Release candidate, full corpus and render sets, alternating with 1.9.6 | [Report and CSVs](killerpdf-v1.9.7.md) |
| 1.9.6 | 2026-11-22 | Release candidate, full corpus and render sets, alternating with 1.9.5 | [Report and CSVs](killerpdf-v1.9.6.md) |
| 1.9.5 | 2026-11-21 | Tag build, full corpus and render sets, measured with 1.9.3 and 1.9.4 | [Report and CSVs](killerpdf-v1.9.5.md) |
| 1.9.4 | 2026-11-21 | Tag build, full corpus and render sets, measured with 1.9.3 and 1.9.5 | [Report and CSVs](killerpdf-v1.9.4.md) |
| 1.9.3 | 2026-11-13 | Release candidate, full corpus and render sets, alternating with 1.9.2 | [Report and CSVs](killerpdf-v1.9.3.md) |
| 1.9.2 | 2026-11-13 | Tag build, full corpus and render sets, alternating with 1.9.3 | [Report and CSVs](killerpdf-v1.9.2.md) |
| 1.9.1 | 2026-10-31 | Released build, full corpus, five measured passes | [Report and CSVs](killerpdf-v1.9.1.md) |
| 1.9.0 | 2026-10-13, 15, 28 | Development, follow-up and frozen candidate results; includes 1.8.91 baseline | [Report and CSVs](killerpdf-v1.9.0.md) |
| 1.8.90 | 2026-10-13 | Full corpus and separate same-session timing check | [Report and CSVs](killerpdf-v1.8.90.md) |
| 1.8.80 | 2026-10-04 | Full corpus, alternating with 1.8.71 | [Report and CSVs](killerpdf-v1.8.80.md) |
| 1.8.71 | 2026-10-04 | Full corpus, alternating with 1.8.80 | [Report and CSVs](killerpdf-v1.8.71.md) |
| 1.8.70 | 2026-09-24 | Full corpus | [Report and CSVs](killerpdf-v1.8.70.md) |
| 1.8.6 | 2026-09-22 | Full corpus | [Report and CSVs](killerpdf-v1.8.6.md) |
| 1.8.4 | 2026-09-07 | Full corpus | [Report and CSVs](killerpdf-v1.8.4.md) |
| 1.8.3 | 2026-09-02 | Full corpus | [Report and CSVs](killerpdf-v1.8.3.md) |
| 1.8.2 | 2026-08-30 | Full corpus | [Report and CSVs](killerpdf-v1.8.2.md) |
| 1.8.1 | See report | Full corpus | [Report and data](killerpdf-v1.8.1.md) |

The full gate contains 46,944 normal inputs and 80 damaged inputs. Separate historical performance comparisons of a 2,236-file subset are preserved under [shared-subset](shared-subset/README.md); they are not full-corpus runs.

1.8.71 and 1.8.80 were measured together with alternating run order. Older report timings came from separate sessions. Compare the recorded method and build before interpreting timing differences.

The test machine got a faster processor in November 2026. Reports up to and including 1.9.1 ran on an AMD Ryzen 5 3600 (6 cores, 12 threads); reports from 1.9.2 on run on an AMD Ryzen 7 5700X (8 cores, 16 threads). Timings from before and after the upgrade are not comparable: a release looks faster across that line because the computer is. Saved, skipped and failed counts still compare, and each report's own same-session pairs are the fair speed comparison.

The method changed with the processor. Through 1.9.1, each collection got one warmup and five measured passes. From the 1.9.2 and 1.9.3 reports on, outcomes come from one pass per build, since every pass gives the same per-file result, and timing comes from three measured passes, alternating between the builds being compared, after the same single warmup.

Reports for 1.8.3, 1.8.4, 1.8.6, 1.8.70, 1.8.90, and 1.9.0 were previously stored in the application repository. They are collected here with their original measurements and test dates. The old application copies remain as historical snapshots so existing links and Git history still work.

The [baselines directory](../baselines/) contains original-input checks and the earliest reference data. New application benchmark results belong here in `benchmarks/`.
