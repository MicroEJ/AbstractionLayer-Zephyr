# CMake
#
# Copyright 2012-2025 MicroEJ Corp. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be found with this software.

include_guard()
message("microej/event-queue component is included.")

target_include_directories(${target} PRIVATE ${CMAKE_CURRENT_LIST_DIR}/inc)
target_sources(${target} PRIVATE
    ${CMAKE_CURRENT_LIST_DIR}/src/LLEVENT.c
    ${CMAKE_CURRENT_LIST_DIR}/src/LLEVENT_impl.c
    ${CMAKE_CURRENT_LIST_DIR}/src/EventQueueTestsuiteNatives_impl.c
)