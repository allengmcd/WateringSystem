set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_SIZE "arm-none-eabi-size")

# Force the compiler—this prevents CMake from 'guessing' wrong
set(TOOLCHAIN_PREFIX arm-none-eabi-)

# Using 'find_program' is more robust than hardcoding /usr/bin
find_program(BINUTILS_PATH ${TOOLCHAIN_PREFIX}gcc)
get_filename_component(ARM_TOOLCHAIN_DIR ${BINUTILS_PATH} DIRECTORY)

set(CMAKE_C_COMPILER ${ARM_TOOLCHAIN_DIR}/${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_ASM_COMPILER ${ARM_TOOLCHAIN_DIR}/${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_CXX_COMPILER ${ARM_TOOLCHAIN_DIR}/${TOOLCHAIN_PREFIX}g++)

# IMPORTANT: Tell CMake not to try to link a full executable during the test
set(CMAKE_TRY_COMPILE_TARGET_TYPE "STATIC_LIBRARY")

# Flags (Keep these as you have them, but add the -mthumb to ASM specifically)
set(CPU_FLAGS "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
set(CMAKE_C_FLAGS "${CPU_FLAGS} -Wall -Wextra -ffunction-sections -fdata-sections" CACHE INTERNAL "c compiler flags")
set(CMAKE_ASM_FLAGS "${CPU_FLAGS} -x assembler-with-cpp" CACHE INTERNAL "asm compiler flags")
set(CMAKE_EXE_LINKER_FLAGS "${CPU_FLAGS} -Wl,--gc-sections -T${CMAKE_SOURCE_DIR}/linker/tm4c123_linker.ld --specs=nano.specs --specs=nosys.specs" CACHE INTERNAL "linker flags")