# finder.sh - A simple file finder script.
# Accepts the following runtime arguments: the first argument is a path to a directory on the filesystem, referred to below as filesdir; the second argument is a text string which will be searched within these files, referred to below as searchstr.
# Exits with return value 1 error and print statements if any of the parameters above were not specified.
# Exits with return value 1 error and print statements if filesdir does not represent a directory on the filesystem.
# Prints a message "The number of files are X and the number of matching lines are Y" where X is the number of files in the directory and all subdirectories and Y is the number of matching lines found in respective files, where a matching line refers to a line which contains searchstr (and may also contain additional content).
# Example invocation: finder.sh /tmp/aesd/assignment1 linux

#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Error: Two arguments required - directory path and search string."
    exit 1
fi

# Assign arguments to variables
filesdir="$1"
searchstr="$2"

# Check if the provided directory exists and is a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: The provided path is not a directory."
    exit 1
fi

# Initialize counters
file_count=0
matching_lines_count=0

# Find all files in the directory and subdirectories
while IFS= read -r -d '' file; do
    file_count=$((file_count + 1))
    # Count matching lines in the current file
    matches=$(grep -c "$searchstr" "$file")
    matching_lines_count=$((matching_lines_count + matches))
done < <(find "$filesdir" -type f -print0)

# Print the results
echo "The number of files are $file_count and the number of matching lines are $matching_lines_count"


