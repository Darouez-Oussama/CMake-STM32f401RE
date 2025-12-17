# File: Projects/Blinky/CMakeLists.txt

project(Blinky C ASM)

# Use GLOB to find all .c and .s source files automatically.
file(GLOB PROJECT_SOURCES "src/*.c")
file(GLOB STARTUP_SOURCES "startup/*.s")

add_executable(Blinky.elf
    ${PROJECT_SOURCES}
    ${STARTUP_SOURCES}
)

# Include local project headers
target_include_directories(Blinky.elf PRIVATE inc)

# CPU and FPU settings
set(CPU "-mcpu=cortex-m4")
set(FPU "-mfpu=fpv4-sp-d16")
set(FLOAT_ABI "-mfloat-abi=hard")
target_compile_options(Blinky.elf PRIVATE ${CPU} ${FPU} ${FLOAT_ABI} "-mthumb")

# Compiler definitions
target_compile_definitions(Blinky.elf PRIVATE
    USE_HAL_DRIVER
    STM32F401xE
)

# Link the HAL library
target_link_libraries(Blinky.elf PRIVATE stm32_hal)

# Linker options - UPDATED
target_link_options(Blinky.elf PRIVATE
    ${CPU}
    ${FPU}
    ${FLOAT_ABI}
    "-mthumb"
    -T${CMAKE_CURRENT_LIST_DIR}/flash.ld
    -specs=nano.specs
    -specs=nosys.specs
    -Wl,-Map=${CMAKE_CURRENT_BINARY_DIR}/Blinky.map
)

# Generate hex and bin files
add_custom_command(TARGET Blinky.elf POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} -O ihex $<TARGET_FILE:Blinky.elf> Blinky.hex
    COMMAND ${CMAKE_OBJCOPY} -O binary $<TARGET_FILE:Blinky.elf> Blinky.bin
    COMMAND ${CMAKE_SIZE} $<TARGET_FILE:Blinky.elf>
    COMMENT "Generating .hex and .bin files"
)