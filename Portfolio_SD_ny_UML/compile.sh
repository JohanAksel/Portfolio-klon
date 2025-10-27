#!/bin/bash

echo "Compiling Java files..."

# Create target directory if it doesn't exist
mkdir -p target/classes

# Create classpath with all JAR files
CLASSPATH="lib/*"
JAVAFX_PATH="javafx-sdk-17.0.2/lib"

# Compile all Java files
javac -cp "$CLASSPATH:$JAVAFX_PATH/*" src/main/java/*.java -d target/classes

# Check if compilation was successful
if [ $? -eq 0 ]; then
    echo "Compilation successful!"
else
    echo "Compilation failed!"
    exit 1
fi
