# writer.sh
# Accepts the following arguments: the first argument is a full path to a file(including the file name) on the filesystem, referred to below as writefile; the second argument is a text string which will be written within this file, referred to below as writestr
# Exits with value 1 error and print statements if any of the arguments above were not specified
# Creates a new file with name and path writefile with content writestr, overwriting any existing file and creating the path if it doesn't exist. Exits with value 1 and error print statement if the file could not be created
#
#
# Example usage:
# ./writer.sh /tmp/aesd/assignment1/sample.txt ios
# This will create the file sample.txt in the path /tmp/aesd/assignment1/ with the content "ios". If the file already exists, it will be overwritten. If the path does not exist, it will be created.
#
#

#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Error: Two arguments required - writefile and writestr"
    exit 1
fi

# Assign arguments to variables
writefile="$1"
writestr="$2"

# Create the directory if it does not exist
dir=$(dirname "$writefile")
if [ ! -d "$dir" ]; then
    mkdir -p "$dir"
    if [ $? -ne 0 ]; then
	echo "Error: Could not create directory $dir"
	exit 1
    fi
fi

# Write the string to the file, overwriting if it already exists
echo "$writestr" > "$writefile"
if [ $? -ne 0 ]; then
    echo "Error: Could not write to file $writefile"
    exit 1
fi

exit 0
