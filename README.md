# cl-sqlite (egao1980 fork)

Fork of [TeMPOraL/cl-sqlite](https://github.com/TeMPOraL/cl-sqlite) used by cl-stack. Docs: `index.html`.

- Branch `cl-stack` = upstream `master` `be2fcc1` (0.2.1) + one fix. Version **0.2.1.1**.
- Fix: `prepare-statement` on SQL with more than one statement finalizes the statement it made before it signals, so `disconnect` no longer fails with BUSY.
- Upstream: UPSTREAM-LINK-PENDING (issue and PR not posted yet). Branch `finalize-on-multi-statement` is the clean upstream PR head.
- Tests: upstream FiveAM suite (`sqlite-tests`) + fork-only Rove system `sqlite-tests/finalize` (CI: `.github/workflows/test.yml`).
- Published to `ghcr.io/egao1980/cl-systems/sqlite` through the `imports/sqlite` pin in egao1980/cl-stack-systems.
- When upstream merges the fix: pin upstream there again and archive this fork.
