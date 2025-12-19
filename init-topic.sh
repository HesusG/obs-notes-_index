#!/bin/bash

# Initialize a new learning topic vault
# Usage: ./init-topic.sh <topic-name>
# Example: ./init-topic.sh Docker

set -e

# Config
SKILLS_DIR="$(dirname "$0")/../_skills"
TOPICS_DIR="$(dirname "$0")/.."

# Validate input
if [ -z "$1" ]; then
    echo "Usage: ./init-topic.sh <topic-name>"
    echo "Example: ./init-topic.sh Docker"
    exit 1
fi

TOPIC_NAME="$1"
TOPIC_DIR="$TOPICS_DIR/$TOPIC_NAME"

# Check if topic already exists
if [ -d "$TOPIC_DIR" ]; then
    echo "Error: Topic '$TOPIC_NAME' already exists at $TOPIC_DIR"
    exit 1
fi

echo "Creating learning vault for: $TOPIC_NAME"

# Create topic directory
mkdir -p "$TOPIC_DIR"

# Create .claude directory and symlink to shared skills
mkdir -p "$TOPIC_DIR/.claude"
ln -s "../../_skills/commands" "$TOPIC_DIR/.claude/commands"

# Initialize git repo
cd "$TOPIC_DIR"
git init

# Create initial README
cat > README.md << EOF
# $TOPIC_NAME Learning Notes

Personal learning vault for $TOPIC_NAME.

## Structure

- Notes are markdown files in the root
- Skills are symlinked from \`../_skills/commands/\`
- Use Obsidian for viewing/editing

## Skills Available

- \`/notes\` - Obsidian workflow
- \`/explain\` - Break down complex topics
- \`/quiz\` - Generate test questions
- \`/test-me\` - Interactive CLI quiz
- \`/review\` - Review notes for gaps
- \`/link\` - Find connections between notes
- \`/prerequisites\` - Map learning dependencies
- \`/simplify\` - Condense dense content
- \`/frontmatter\` - Standardize note metadata
- \`/writing\` - Human-sounding prose
EOF

# Initial commit
git add -A
git commit -m "init: $TOPIC_NAME learning vault"

echo ""
echo "Done! Created: $TOPIC_DIR"
echo ""
echo "Next steps:"
echo "  cd $TOPIC_DIR"
echo "  # Start creating notes!"
echo ""
echo "Don't forget to update _index/topics.md with this new topic."
