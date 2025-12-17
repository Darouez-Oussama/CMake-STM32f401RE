# Location: stm32-workspace/Components/CMakeLists.txt

# --- STM32 HAL Driver Library ---
add_library(stm32_hal INTERFACE)

# Automatically find all HAL source files
file(GLOB HAL_SOURCES "${CMAKE_CURRENT_LIST_DIR}/Drivers/STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/stm32f4xx-hal-driver/Src/*.c")

# Exclude template files
list(FILTER HAL_SOURCES EXCLUDE REGEX ".*_template.c")

# Add all the HAL source files
target_sources(stm32_hal INTERFACE
    ${HAL_SOURCES}
)

# Add the necessary include directories - CORRECTED PATHS
target_include_directories(stm32_hal INTERFACE
    ${CMAKE_CURRENT_LIST_DIR}/Drivers/STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/stm32f4xx-hal-driver/Inc
    ${CMAKE_CURRENT_LIST_DIR}/Drivers/STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/stm32f4xx-hal-driver/Inc/Legacy
    ${CMAKE_CURRENT_LIST_DIR}/Drivers/STM32CubeF4/Drivers/CMSIS/Device/ST/STM32F4xx/cmsis-device-f4/Include
    ${CMAKE_CURRENT_LIST_DIR}/Drivers/STM32CubeF4/Drivers/CMSIS/Include
)


# --- FreeRTOS Kernel Library (Placeholder for your next project) ---
add_library(freertos_kernel INTERFACE)
target_sources(freertos_kernel INTERFACE
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/croutine.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/event_groups.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/list.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/queue.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/stream_buffer.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/tasks.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/timers.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/portable/MemMang/heap_4.c
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/portable/GCC/ARM_CM4F/port.c
)
target_include_directories(freertos_kernel INTERFACE
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/include
    ${CMAKE_CURRENT_LIST_DIR}/Middlewares/FreeRTOS-Kernel/portable/GCC/ARM_CM4F
)


# --- Unity Test Framework Library (Placeholder for your next project) ---
add_library(unity INTERFACE)
target_sources(unity INTERFACE ${CMAKE_CURRENT_LIST_DIR}/UnitTests/Unity/src/unity.c)
target_include_directories(unity INTERFACE ${CMAKE_CURRENT_LIST_DIR}/UnitTests/Unity/src/)