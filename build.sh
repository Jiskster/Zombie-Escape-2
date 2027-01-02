DIR=src # Addon directory
ADDON_NAME="ze2_build" # Name
DATE_TAG="$(LC_ALL=C date -u +'%b-%d-%Y')" # Date example: Jan-02-2027
SHORT_SHA="$(git rev-parse --short=7 HEAD)" # Commit
PK3_PATH="$(pwd)/bin/${ADDON_NAME}-${DATE_TAG}-${SHORT_SHA}.pk3" # Output PK3

(
    cd "$DIR" # Go to the main addon directory
    git ls-files --cached --others --exclude-standard | # Ignore the files from .gitignore
    LC_ALL=C sort -u | # Sort the files correctly
    zip -9 -@ "$PK3_PATH" # Build with max compression.
)