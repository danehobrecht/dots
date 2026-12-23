#!/bin/sh
# Print the Etymology sections of a word's Wiktionary page, each under its language.
# Tries the word as given, then capitalized, since names are capitalized there.
# Usage: lookup.sh word
raw() {
	curl -fsSG -A 'etymology-skill/1.0' --data-urlencode "title=$1" \
		--data action=raw https://en.wiktionary.org/w/index.php 2>/dev/null
}
page=$(raw "$1") || page=$(raw "$(printf %s "$1" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }')") || { echo "not on Wiktionary: $1"; exit 1; }
printf '%s\n' "$page" | awk '
	/^==[^=]/            { lang = $0 }
	/^===+ *Etymology/   { print lang; on = found = 1; print; next }
	/^==/                { on = 0 }
	on
	END                  { if (!found) print "no etymology on this Wiktionary page" }'
