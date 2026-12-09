<p align="center">
  <img src="assets/logo.png" alt="" width="72" height="72">
</p>

<h1 align="center">DashElectrify</h1>

<p align="center">The 35 by 35 pledge, tested against what electrification can actually deliver.</p>

<p align="center">
  <a href="https://electrifysimon.github.io/dashelectrify/"><img alt="live" src="https://img.shields.io/badge/live-open-FFB020?style=flat-square&labelColor=3A434E"></a>
  <img alt="licence" src="https://img.shields.io/badge/licence-MIT-2A323C?style=flat-square&labelColor=3A434E">
  <img alt="stack" src="https://img.shields.io/badge/static%20%2B%20ECharts-2A323C?style=flat-square&labelColor=3A434E">
  <img alt="last commit" src="https://img.shields.io/github/last-commit/ElectrifySimon/dashelectrify?style=flat-square&color=2A323C&labelColor=3A434E">
</p>

<p align="center">
  <img src="assets/screenshot.png" alt="Screenshot of DashElectrify" width="900">
</p>

## What the page shows

A single scrolling story in four beats, then the dashboard. It tests the 35 percent electrification target against end-use by end-use, and shows where electrifying a service removes the waste at the point of use and where it does not.

Country tabs carry the national data behind the story.

## Build

```bash
python3 build_data.py    # regenerate data.js
python3 build.py         # single encrypted page
```

## Limits

- Country coverage follows the published data.
- The published site is passphrase gated.

## Licence

MIT. See `LICENSE`.
