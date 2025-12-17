#!/bin/bash

echo "--- Checking STM32 Development Environment ---"

# Function to check for a command
check_command() {
    if command -v $1 &> /dev/null; then
        echo "[ OK ] $1 is installed."
        return 0
    else
        echo "[FAIL] $1 is NOT installed."
        return 1
    fi
}

# 1. ARM GCC Toolchain
if check_command arm-none-eabi-gcc; then
    :
else
    echo "       -> Please install the ARM GCC Toolchain."
    echo "       On Ubuntu/Debian: sudo apt-get install gcc-arm-none-eabi binutils-arm-none-eabi gdb-arm-none-eabi"
    echo "       From Arm Website: https://developer.arm.com/downloads/-/gnu-rm"
    exit 1
fi

# 2. CMake
if check_command cmake; then
    :
else
    echo "       -> Please install CMake."
    echo "       On Ubuntu/Debian: sudo apt-get install cmake"
    exit 1
fi

# 3. Git
if check_command git; then
    :
else
    echo "       -> Please install Git."
    echo "       On Ubuntu/Debian: sudo apt-get install git"
    exit 1
fi

# 4. OpenOCD (for flashing and debugging)
if check_command openocd; then
    :
else
    echo "       -> Please install OpenOCD."
    echo "       On Ubuntu/Debian: sudo apt-get install openocd"
    exit 1
fi

echo ""
echo "--- Environment looks good! You're ready to start. ---"