#!/bin/sh
# Τρέχει πριν από κάθε commit που αλλάζει το data.js: γράφει νέα έκδοση στη διεύθυνσή του,
# ώστε ο browser να μη συνδυάζει νέα σελίδα με παλιά δεδομένα.
cd "$(dirname "$0")" || exit 1
v=$(sha256sum data.js | cut -c1-10)
sed -i "s|<script src=\"data\.js[^\"]*\">|<script src=\"data.js?v=$v\">|" index.html
grep -c "data.js?v=$v" index.html
