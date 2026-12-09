<p align="center">
  <img src="assets/logo.png" alt="" width="72" height="72">
</p>

<h1 align="center">DashElectrify</h1>

<p align="center">The 35 by 35 pledge, tested end use by end use.</p>

<p align="center">
  <a href="https://electrifysimon.github.io/dashelectrify/"><img alt="live" src="https://img.shields.io/badge/live-open-FFB020?style=flat-square&labelColor=3A434E"></a>
  <img alt="licence" src="https://img.shields.io/badge/licence-MIT-2A323C?style=flat-square&labelColor=3A434E">
  <img alt="stack" src="https://img.shields.io/badge/static%20%2B%20ECharts-2A323C?style=flat-square&labelColor=3A434E">
  <img alt="last commit" src="https://img.shields.io/github/last-commit/ElectrifySimon/dashelectrify?style=flat-square&color=2A323C&labelColor=3A434E">
</p>

<p align="center">
  <img src="assets/screenshot.png" alt="DashElectrify country view" width="900">
</p>

DashElectrify tests the 35 percent electrification target against the services that would have to carry it, end use by end use. A scrolling argument in four beats opens the page, which then hands over to a dashboard where the same claim can be checked country by country. Each service is treated as a case, and the page shows where electrifying it removes the waste at the point of use and where the target meets a service that carries no such waste.

## Summary

| Field | Value |
|---|---|
| What it is | Static dashboard testing a 35 percent electrification target against end-use demand |
| Views | A four-beat scrolling argument, then the dashboard with country tabs |
| Country data | National data behind the story, carried by country tabs |
| Live page | https://electrifysimon.github.io/dashelectrify/ |
| Stack | Build-time Python, Apache ECharts, one self-contained HTML page |
| Build | `python3 build_data.py`, then `python3 build.py` |
| Server | None; every figure is written into the page at build time |

## Interface

Four consecutive screens carry the argument, each one step of it, and the reader reaches the dashboard by scrolling. Country tabs then carry the national data behind that argument, with the end-use comparison redrawn for the selected country. Charts follow the same selection, so one country can be read against the aggregate without leaving the page.

## Data sources

Country figures are built into `data/dashboard.json`, with the end-use mix files `data/owid_mix.json` and `data/weto.json` beside it. Boundaries come from `data/countries.geo.json`, `build_data.py` regenerates the bundle from those inputs, and the map tiles are vendored, so the page requests no data when it loads.

## Local build

```bash
python3 build_data.py    # regenerate the data bundle
python3 build.py         # build the page
bash publish.sh          # publish the built page
```

## Constraints

Coverage follows the published source data, so a country absent from the sources is absent from the tabs. End-use figures describe services through the published consumption data, not through metered use by appliance. Figures belong to the source vintage recorded in the data bundle, which makes the page a comparison across countries at one point in time.

## Licence

The code in this repository is MIT licensed; see LICENSE. Third-party data republished here remains subject to the terms of its original publisher, and those terms, not the MIT licence, govern its reuse.
