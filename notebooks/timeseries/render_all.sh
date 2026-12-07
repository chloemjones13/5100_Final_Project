#!/usr/bin/env bash
# Lives in notebooks/timeseries/. Renders all time-series notebooks in order, plus the FRED EDA.
# Works from any folder.

set -e
cd "$(dirname "$0")/../.."   # go from notebooks/timeseries up to the project root

notebooks=(
  notebooks/timeseries/data_collection.qmd
  notebooks/timeseries/cleaning.qmd
  notebooks/timeseries/eda.qmd
  notebooks/timeseries/models.qmd
  notebooks/timeseries/granger.qmd
  notebooks/EDA/FRED_eda.qmd
)

for nb in "${notebooks[@]}"; do
  echo "=== Rendering $nb ==="
  quarto render "$nb"
done

rm -f notebooks/timeseries/*.rmarkdown
echo "=== All done ==="
