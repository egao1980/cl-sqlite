# cl-sqlite (egao1980 fork)

Fork of [TeMPOraL/cl-sqlite](https://github.com/TeMPOraL/cl-sqlite) used by cl-stack. Docs: `index.html`.

- Branch `cl-stack` = upstream `master` `be2fcc1` (0.2.1) + two fixes and the packaged library. Version **0.2.1.3**.
- Fix: `prepare-statement` on SQL with more than one statement finalizes the statement it made before it signals, so `disconnect` no longer fails with BUSY.
- Fix: statement cache eviction accepts large internal times (ABCL).
- Library: `libsqlite3` comes from [cl-stack-sqlite](https://github.com/egao1980/cl-stack-sqlite) on every platform, not from the operating system (0.2.1.3; egao1980/cl-stack-systems#205). Fork only.
- Upstream: issue [TeMPOraL/cl-sqlite#25](https://github.com/TeMPOraL/cl-sqlite/issues/25), PR [TeMPOraL/cl-sqlite#26](https://github.com/TeMPOraL/cl-sqlite/pull/26) (posted 2026-12-17). Branch `finalize-on-multi-statement` is that PR's head.
- Tests: upstream FiveAM suite (`sqlite-tests`) + fork-only Rove system `sqlite-tests/finalize` (CI: `.github/workflows/test.yml`).
- Published to `ghcr.io/egao1980/cl-systems/sqlite` through the `imports/sqlite` pin in egao1980/cl-stack-systems.
- When upstream merges TeMPOraL/cl-sqlite#26: pin upstream there again and drop this fork (archive it).
