#!/bin/bash

# Script to set up Emscripten CMake presets
# Compatible with macOS and Linux

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_error() {
    echo -e "${RED}ERROR: $1${NC}" >&2
}

print_success() {
    echo -e "${GREEN}SUCCESS: $1${NC}"
}

print_info() {
    echo -e "${YELLOW}INFO: $1${NC}"
}

# Step 1: Check for Emscripten SDK path in environment variables
print_info "Checking for Emscripten SDK path..."

if [ -n "$EMSDK" ]; then
    print_info "Found EMSDK environment variable: $EMSDK"
elif [ -n "$EMSCRIPTEN_ROOT" ]; then
    print_info "Found EMSCRIPTEN_ROOT environment variable: $EMSCRIPTEN_ROOT"
    EMSDK="$EMSCRIPTEN_ROOT"
else
    print_error "Neither EMSDK nor EMSCRIPTEN_ROOT environment variable is set."
    print_error "Please set one of these variables to your Emscripten SDK path."
    exit 1
fi

# Step 2: Validate the EMSDK path
print_info "Validating Emscripten SDK path..."

if [ ! -f "$EMSDK/emsdk" ]; then
    print_error "Invalid Emscripten SDK path: $EMSDK/emsdk not found"
    print_error "Please ensure EMSDK points to a valid Emscripten SDK installation"
    exit 1
fi

print_success "Valid Emscripten SDK found at: $EMSDK"

# Step 3: Generate CMakeUserPresets.json from template
TEMPLATE_FILE="CMakeUserPresets.json.template"
OUTPUT_FILE="CMakeUserPresets.json"

print_info "Generating $OUTPUT_FILE from $TEMPLATE_FILE..."

if [ ! -f "$TEMPLATE_FILE" ]; then
    print_error "Template file not found: $TEMPLATE_FILE"
    exit 1
fi

# Read template and replace ${EMSDK} with actual path
# Using sed with different delimiters to handle paths with slashes
sed "s|\${EMSDK}|$EMSDK|g" "$TEMPLATE_FILE" > "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    print_success "Generated $OUTPUT_FILE successfully"
    print_info "EMSDK path set to: $EMSDK"
else
    print_error "Failed to generate $OUTPUT_FILE"
    exit 1
fi

echo ""
print_success "Setup complete! You can now run CMake with the generated presets."
echo "Example: cmake --preset=default"