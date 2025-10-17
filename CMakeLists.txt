# Copyright 2025 MicroEJ Corp. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be found with this software.

cmake_minimum_required(VERSION 3.20.0)

# variables
set(target app)

# load project specific overrides
# Replace / with _ in the BOARD variable
string(REPLACE "/" "_" BOARD_SAFE "${BOARD}")
set(BOARD_CONFIG ${CMAKE_CURRENT_SOURCE_DIR}/boards/${BOARD_SAFE}.cmake)
if(EXISTS ${BOARD_CONFIG})
	message(STATUS "Including board-specific config: ${BOARD_CONFIG}")
	include(${BOARD_CONFIG})
else()
	message(STATUS "No board-specific config for ${BOARD}")
endif()

find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(zephyr-vee)

# Generates a compile_commands.json file containing the exact compiler calls for all translation units of the project in machine-readable form.
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# add sources
target_include_directories(${target} PUBLIC ${CMAKE_CURRENT_LIST_DIR}/inc)
target_include_directories(${target} PUBLIC ${CMAKE_CURRENT_LIST_DIR}/port/config)

if(NOT CONFIG_MICROEJ_VALIDATION)
target_sources(${target} PRIVATE src/main.c)
endif()

if (CONFIG_MICROEJ_CORE)
	add_subdirectory(port/core)
endif()
if (CONFIG_MICROEJ_DEVICE)
	add_subdirectory(port/device)
endif()
if (CONFIG_MICROEJ_ECOM_NETWORK)
	add_subdirectory(port/ecom-network)
endif()
if (CONFIG_MICROEJ_EVENT_QUEUE)
	add_subdirectory(port/event-queue)
endif()
if (CONFIG_MICROEJ_FS)
	add_subdirectory(port/fs)
endif()
if (CONFIG_MICROEJ_KF)
	add_subdirectory(port/kf)
endif()
if (CONFIG_MICROEJ_MICROAI)
	add_subdirectory(port/microai)
endif()
if (CONFIG_MICROEJ_NET)
	add_subdirectory(port/net)
endif()
if (CONFIG_MICROEJ_SECURITY)
	add_subdirectory(port/security)
endif()
if (CONFIG_MICROEJ_SSL)
	add_subdirectory(port/ssl)
endif()
if (CONFIG_MICROEJ_UI)
	add_subdirectory(port/ui)
endif()
if (CONFIG_MICROEJ_UTIL)
	add_subdirectory(port/util)
endif()

# Tests
if (CONFIG_MICROEJ_VALIDATION)
	add_subdirectory(port/validation/tests/llkernel)
	add_subdirectory(port/validation/framework/utils)
	add_subdirectory(thirdparty/embunit)
endif()

# Compile Options
target_compile_options(${target}
		PUBLIC
		-fno-stack-protector
		-fdollars-in-identifiers
		-fno-strict-aliasing
		-fwrapv
		$<$<COMPILE_LANGUAGE:C>:-Werror-implicit-function-declaration>
		-D_XOPEN_SOURCE=700
		-D_GNU_SOURCE
		-D__iceTea__RELEASE
)

# Link Options
add_library(microEJRuntime STATIC IMPORTED)
set_target_properties(microEJRuntime PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_LIST_DIR}/lib/microejruntime.a)
add_library(microEJApp STATIC IMPORTED)
set_target_properties(microEJApp PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_LIST_DIR}/lib/microejapp.o)

target_link_libraries(${target} PRIVATE microEJRuntime microEJApp ${CMAKE_CURRENT_LIST_DIR}/lib/microejruntime.a)

