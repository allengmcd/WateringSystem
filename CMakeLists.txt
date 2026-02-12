# CMakeLists.txt for TM4C129XL project

cmake_minimum_required(VERSION 3.15)

# Project name
project(WateringSystem C ASM)

# Set language standards
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)


# Set the paths for the source, include, and third-party directories
set(APP_DIR ${CMAKE_SOURCE_DIR}/app)
set(CFG_DIR ${CMAKE_SOURCE_DIR}/cfg)
set(STARTUP_DIR ${CMAKE_SOURCE_DIR}/platform/Device/Source/GNU)
set(CMSIS_DIR ${CMAKE_SOURCE_DIR}/platform/CMSIS/Core)
set(TIVA_DIR ${CMAKE_SOURCE_DIR}/platform/TI)
set(DEVICE_DIR ${CMAKE_SOURCE_DIR}/platform/Device)
set(UCOS_DIR ${CMAKE_SOURCE_DIR}/third_party/weston-embedded)
set(UCOS_OS_DIR ${UCOS_DIR}/uC-OS2)
set(UCOS_CPU_DIR ${UCOS_DIR}/uC-CPU)
set(UCOS_LIB_DIR ${UCOS_DIR}/uC-LIB)


# Include directories
include_directories(
    ${CMSIS_DIR}
    ${TIVA_DIR}/inc
)

# add startup file
file(GLOB STARTUP_FILES
    "${STARTUP_DIR}/tm4c123_startup_gcc.c"
    "${DEVICE_DIR}/Source/system_TM4C123.c"
)


# add executables 
file(GLOB SRC_FILES 
    "${APP_DIR}/*.c"
    "${CFG_DIR}/*.c"
)


# define the uC-OS2 source files
file(GLOB_RECURSE  UCOS_SOURCES
    "${UCOS_CPU_DIR}/ARM-Cortex-M/ARMv7-M/cpu_c.c"
    "${UCOS_CPU_DIR}/ARM-Cortex-M/ARMv7-M/GNU/cpu_a.s"
    "${UCOS_CPU_DIR}/cpu_core.c"
    "${UCOS_LIB_DIR}/Ports/ARM-Cortex-M/ARMv7-M/GNU/lib_mem_a.s"
    "${UCOS_LIB_DIR}/lib_ascii.c"
    "${UCOS_LIB_DIR}/lib_math.c"
    "${UCOS_LIB_DIR}/lib_mem.c"
    "${UCOS_LIB_DIR}/lib_str.c"
    "${UCOS_OS_DIR}/Ports/ARM-Cortex-M/ARMv7-M/os_cpu_c.c"
    "${UCOS_OS_DIR}/Ports/ARM-Cortex-M/ARMv7-M/GNU/os_cpu_a.s"
    "${UCOS_OS_DIR}/Ports/ARM-Cortex-M/ARMv7-M/GNU/os_dbg.c"
    "${UCOS_OS_DIR}/Source/ucos_ii.c"
)


# Disable warnings for library files
foreach(SOURCE_FILE ${UCOS_SOURCES})
    set_source_files_properties(${SOURCE_FILE} PROPERTIES COMPILE_FLAGS "-w")
endforeach()

# Set the compile definitions
add_compile_definitions(
    gcc
)

# Create executable
add_executable(${PROJECT_NAME}.elf ${STARTUP_FILES} ${SRC_FILES} ${UCOS_SOURCES})

# Add include directories
target_include_directories(${PROJECT_NAME}.elf PRIVATE
    ${CFG_DIR}
    ${STARTUP_DIR}
    ${DEVICE_DIR}/Include/TM4C123
    ${CMSIS_DIR}/Include
    ${TIVA_DIR}
    ${TIVA_DIR}/inc
    ${UCOS_CPU_DIR}
    ${UCOS_CPU_DIR}/ARM-Cortex-M/ARMv7-M/GNU
    ${UCOS_LIB_DIR}
    ${UCOS_LIB_DIR}/Ports/ARM-Cortex-M4/GNU
    ${UCOS_OS_DIR}/Ports/ARM-Cortex-M/ARMv7-M
    ${UCOS_OS_DIR}/Ports/ARM-Cortex-M/ARMv7-M/GNU
    ${UCOS_OS_DIR}/Source
)

# Print size of the binary
add_custom_command(TARGET ${PROJECT_NAME}.elf POST_BUILD
    COMMAND ${CMAKE_SIZE} --format=berkeley $<TARGET_FILE:${PROJECT_NAME}.elf>
)

# Create binary
add_custom_command(TARGET ${PROJECT_NAME}.elf POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} -O binary $<TARGET_FILE:${PROJECT_NAME}.elf> ${PROJECT_NAME}.bin
    COMMENT "Creating binary ${PROJECT_NAME}.bin"
)

# Create hex file
add_custom_command(TARGET ${PROJECT_NAME}.elf POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} -O ihex $<TARGET_FILE:${PROJECT_NAME}.elf> ${PROJECT_NAME}.hex
    COMMENT "Creating hex file ${PROJECT_NAME}.hex"
)