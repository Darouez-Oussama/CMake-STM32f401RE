#!/bin/bash

# ==============================================================================
# Master Build, Flash, and Debug Script for STM32 Projects
# ==============================================================================
# This script automates the entire workflow for your CMake-based STM32 projects.
#
# USAGE: ./build.sh <ProjectName> [Action]
#   - ProjectName: The name of the project folder in 'Projects/' (e.g., Blinky)
#   - Action: build | flash | debug | clean (default is 'build')
# ==============================================================================

# --- USER CONFIGURATION ---
# Using interface and target files instead of board config
INTERFACE_CONFIG="interface/stlink.cfg"
TARGET_CONFIG="target/stm32f4x.cfg"
# --------------------------

# Exit immediately if any command fails, making the script safer.
set -e

# --- Helper Function for Usage Instructions ---
function show_usage() {
    echo "Usage: ./build.sh <ProjectName> [Action]"
    echo "--------------------------------------------------"
    echo "  <ProjectName>: The name of the project to act on."
    echo "  [Action]:      Optional. Can be one of:"
    echo "                 - build (default): Configures and builds the project."
    echo "                 - flash: Builds the project and flashes it to the target."
    echo "                 - debug: Builds, starts a debug server, and connects GDB."
    echo "                 - clean: Removes all build files for the project."
    echo ""
    echo "Available Projects:"
    # This command finds all subdirectories in the 'Projects' folder and prints them.
    ls -d Projects/*/ | xargs -n 1 basename
    exit 1
}

# --- Script Main Logic ---

# 1. Check for required arguments
if [ -z "$1" ]; then
    echo "Error: No Project Name specified."
    show_usage
fi

PROJECT_NAME=$1
ACTION=${2:-build} # If no action is given, default to 'build'
BUILD_DIR="Build/${PROJECT_NAME}"

# 2. Check if the specified project directory actually exists
if [ ! -d "Projects/${PROJECT_NAME}" ]; then
    echo "Error: Project '${PROJECT_NAME}' not found in the 'Projects/' directory."
    show_usage
fi

# 3. Main action handler using a 'case' statement
case "$ACTION" in
  build)
    echo "--- [1/2] Configuring CMake for ${PROJECT_NAME} ---"
    # Configure CMake, telling it where the source is (-S .) and where to put the build files (-B).
    # Critically, we pass the toolchain file to enable cross-compilation.
    cmake -B "${BUILD_DIR}" -S . -DCMAKE_TOOLCHAIN_FILE=arm-gcc.cmake

    echo "--- [2/2] Building ${PROJECT_NAME} ---"
    # Tell CMake to run the actual build process (e.g., call make or ninja).
    cmake --build "${BUILD_DIR}"

    echo ""
    echo "--- Build successful! ---"
    echo "Firmware located at: ${BUILD_DIR}/${PROJECT_NAME}.elf"
    ;;

  flash)
    echo "--- Preparing to Flash ${PROJECT_NAME} ---"
    # First, ensure the project is built with the latest code.
    # We call this script itself to run the 'build' action.
    "$0" "$PROJECT_NAME" build

    echo "--- [Flashing] Connecting to target via OpenOCD... ---"
    # Use OpenOCD with interface and target configs to program the firmware.
    openocd -f "${INTERFACE_CONFIG}" -f "${TARGET_CONFIG}" \
            -c "program ${BUILD_DIR}/Projects/${PROJECT_NAME}/${PROJECT_NAME}.elf verify reset exit"

    echo ""
    echo "--- Flashing complete! ---"
    ;;

  debug)
    echo "--- Preparing Debug Session for ${PROJECT_NAME} ---"
    # First, ensure the project is built with the latest debug symbols.
    "$0" "$PROJECT_NAME" build

    # This 'trap' is a powerful shell feature. It ensures that when this script exits
    # (i.e., when you quit GDB), it will automatically kill any background jobs,
    # preventing a zombie OpenOCD process from being left running.
    trap 'kill $(jobs -p)' EXIT

    echo "--- [1/2] Starting OpenOCD GDB Server in the background... ---"
    # Start OpenOCD with interface and target configs.
    # The '&' at the end runs the command as a background job.
    openocd -f "${INTERFACE_CONFIG}" -f "${TARGET_CONFIG}" &

    # Give OpenOCD a moment to start
    sleep 2

    echo "--- [2/2] Starting GDB Client and connecting... ---"
    # Start the GDB client for ARM.
    # The '-ex' flags execute GDB commands on startup, automating the connection process.
    arm-none-eabi-gdb "${BUILD_DIR}/Projects/${PROJECT_NAME}/${PROJECT_NAME}.elf" \
      -ex "target extended-remote localhost:3333" \
      -ex "monitor reset halt" \
      -ex "load" \
      -ex "tui enable" \
      -ex "layout split" \
      -ex "break main"

    echo ""
    echo "--- Debug session closed. ---"
    ;;

  clean)
    echo "--- Cleaning build files for ${PROJECT_NAME} ---"
    # A simple and safe clean: just remove the project's entire build directory.
    rm -rf "${BUILD_DIR}"
    echo "Clean complete."
    ;;

  *)
    echo "Error: Unknown action '${ACTION}'"
    show_usage
    ;;
esac