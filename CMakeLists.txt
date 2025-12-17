# Location: stm32-workspace/CMakeLists.txt

cmake_minimum_required(VERSION 3.15)
project(CMake-STM32f401RE C ASM)

# This command tells CMake to go into the 'Components' directory
# and process its CMakeLists.txt file. This is crucial because
# it defines the shared libraries (like stm32_hal) BEFORE any
# project tries to use them.
add_subdirectory(Components)


# Now that the libraries are defined, we tell CMake to go into the
# 'Projects/Blinky' directory and process its CMakeLists.txt file,
# which defines our executable application.
add_subdirectory(Projects/Blinky)

# When you add your next projects, you will add them here:
# add_subdirectory(Projects/UnitTest_MyLogic)
# add_subdirectory(Projects/Blinky_FreeRTOS)