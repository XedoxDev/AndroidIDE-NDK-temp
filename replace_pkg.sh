#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <old_pkg> <new_pkg>"
    echo "Example: $0 org.xedox.ndktemp org.example.myapp"
    exit 1
fi

OLD_PKG="$1"
NEW_PKG="$2"

ESCAPED_OLD_PKG=$(echo "$OLD_PKG" | sed 's/\./\\./g')

find . -type f \( -name "*.kt" -o -name "*.java" -o -name "*.gradle" -o -name "*.xml" -o -name "*.properties" \) \
    -exec grep -l "$OLD_PKG" {} \; \
    | while read -r file; do
        echo "Updating $file..."
        sed -i "s/$ESCAPED_OLD_PKG/$NEW_PKG/g" "$file"
    done

echo "Replacing finished: oll '$OLD_PKG' chnage on '$NEW_PKG'"