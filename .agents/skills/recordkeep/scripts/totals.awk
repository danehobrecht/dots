# Print one year's totals from a ledger. An empty business_percent counts as 0.
# Usage: awk -F, -f totals.awk 2026.csv
NR > 1 {
  if ($2 == "income") income += $3
  if ($2 == "expense") { spent += $3; deductible += $3 * $7 / 100 }
  if ($2 == "tax") tax += $3
} END {
  printf "income %.2f\nexpenses %.2f\ndeductible %.2f\nnet %.2f\ntax paid %.2f\n", income, spent, deductible, income - deductible, tax
}
