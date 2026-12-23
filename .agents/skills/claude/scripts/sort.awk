# Sort the "- " lines under each heading by length, shortest first.
# Ties keep their order. Headings and other lines stay where they are.
# Usage: awk -f sort.awk CLAUDE.md
function flush(   i, j, t) {
	for (i = 2; i <= n; i++)
		for (j = i; j > 1 && length(b[j-1]) > length(b[j]); j--) {
			t = b[j]; b[j] = b[j-1]; b[j-1] = t
		}
	for (i = 1; i <= n; i++)
		print b[i]
	n = 0
}
/^- / { b[++n] = $0; next }
{ flush(); print }
END { flush() }
