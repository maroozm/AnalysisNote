#!/bin/bash

# Loop through all .gif files in the current directory
for f in *.gif; do
    # Check if files exist to avoid errors in empty folders
    [ -e "$f" ] || continue
    
    # Define the output name by replacing .gif with .png
    output="${f%.gif}.png"
    
    echo "Converting $f to $output..."
    
    # Use -coalesce to ensure static GIFs with transparency 
    # or multiple layers are flattened correctly.
    # [0] ensures only the first frame is taken.
    magick "$f[0]" -coalesce "$output"
done

echo "Conversion complete!"
