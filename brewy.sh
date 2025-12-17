#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: $0 <search-term>"
    exit 1
fi
selection=$(brew search --desc $1 | fzf)
echo -e "You've selected: \"$selection\"\n"

package_name=$(echo "$selection" | cut -d: -f1)

echo -e "Getting info for $package_name..."
brew info $package_name

echo -ne "\nDo you want to install $package_name? (Y/n) "
read answer
if [[ $answer == "Y" || $answer == "y" || $answer == "" ]]; then
    echo "Installing $package_name..."
    brew install $package_name
else
    echo Installation cancelled.
fi

