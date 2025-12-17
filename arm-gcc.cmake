# File: arm-gcc.cmake

set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(TOOLCHAIN_PREFIX arm-none-eabi-)
set(CMAKE_C_COMPILER   ${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_CXX_COMPILER ${TOOLCHAIN_PREFIX}g++)
set(CMAKE_ASM_COMPILER ${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_OBJCOPY      ${TOOLCHAIN_PREFIX}objcopy)
set(CMAKE_SIZE         ${TOOLCHAIN_PREFIX}size)
set(CMAKE_AR           ${TOOLCHAIN_PREFIX}ar)

# Define flags as a proper CMake list (semicolon-separated).
set(COMMON_FLAGS
    -g3
    -Wall
    -Wextra
    -ffunction-sections
    -fdata-sections
    -nostdlib
)

# Convert list to space-separated string
string(REPLACE ";" " " CMAKE_C_FLAGS_INIT "${COMMON_FLAGS}")
string(REPLACE ";" " " CMAKE_CXX_FLAGS_INIT "${COMMON_FLAGS}")

set(CMAKE_ASM_FLAGS_INIT "-x assembler-with-cpp ${CMAKE_C_FLAGS_INIT}")
set(CMAKE_EXE_LINKER_FLAGS_INIT "-Wl,--gc-sections")

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(CMAKE_C_COMPILER_WORKS 1)
set(CMAKE_CXX_COMPILER_WORKS 1)