# Intent: Time-Series Metric Cards & Multi-Card Picker on Factory Pages

Based on [OpenHands #20912](https://github.com/OpenHands/OpenHands/issues/20912).

The automation backend can now return `time_series` metric card read results (`points` with `time`, `value`, `state`, `reported`/`expected`, and `day`/`week` bucket units) without a top-level scalar `value`, and the Factory Overview edit-layout picker currently only surfaces the first installed card.

Extend Factory metric cards across `src/components/features/factories/metric-card/`, `src/utils/factory-cards/format-metric.ts`, and `src/mocks/`:

- Parse `time_series` bucket payloads and compute headline aggregations (`window_total`, `last_full_bucket`, `latest`) cleanly without breaking existing scalar metric cards.
- Render the time-series chart in `metric-chart.tsx` with clear handling of empty/partial/expected buckets.
- Update the Factory Overview edit-layout picker so users can select among all installed cards rather than only the first.
- Add MSW mock fixtures so the full flow works in `npm run dev:mock`, plus unit tests in `__tests__/components/features/factories/metric-card.test.tsx`.

*(Alternative smaller single-story starter: [OpenHands #20472](https://github.com/OpenHands/OpenHands/issues/20472) — hide workspace tabs `Files`, `Commits`, `Planner`, `Terminal` in project conversations under `src/components/features/conversation/conversation-tabs/`.)*
