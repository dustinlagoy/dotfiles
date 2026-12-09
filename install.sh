#!/bin/bash
# Get list of directories
export PATH="$HOME/.local/bin:$PATH"
directories=$(ls -d */)
for directory in $directories
do
    # Run the install for each
    (cd $directory; ./install.sh) || echo "error running install.sh in $directory"
done
