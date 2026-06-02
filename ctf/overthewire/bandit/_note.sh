#!/bin/bash
if [ -z "$1" ]; then
  echo "Usage: ./_note.sh <level>"
  exit 1
fi

LEVEL=$1
FILE="level${LEVEL}.md"

cat > "$FILE" << EOF
## Bandit Level ${LEVEL}

### Level Goal
> 

### What I Did


The password for the next level was displayed:

### What I Learned
EOF

echo "Created: $FILE"