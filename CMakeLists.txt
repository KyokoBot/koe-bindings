cmake_minimum_required(VERSION 3.28)
project(koe-bindings)

option(TESTING "Build tests" ON)
option(WITH_BORINGSSL "Build with BoringSSL" ON)

if (DEFINED EMSCRIPTEN)
  set(CMAKE_EXECUTABLE_SUFFIX ".wasm")
  set(KOE_OPTIMIZATION "-O3 -flto")

  set(KOE_LIB_COMPILE_FLAGS "${KOE_OPTIMIZATION} -fwasm-exceptions -fvisibility=hidden -fvisibility-inlines-hidden")
  set(KOE_DYLIB_COMPILE_FLAGS "${KOE_OPTIMIZATION} -fwasm-exceptions -fvisibility=hidden -fvisibility-inlines-hidden")
else()
  message(STATUS "This library is intended to only be built with Emscripten")
endif()

include_directories(${CMAKE_CURRENT_SOURCE_DIR}/common)

if(TESTING)
  include(3rdparty/catch2.cmake)
endif()
if(WITH_BORINGSSL)
  include(3rdparty/boringssl.cmake)
endif()
include(3rdparty/mlspp.cmake)
include(3rdparty/libdave.cmake)

set(KOE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/src-cpp)
set(KOE_SOURCES
  ${KOE_SOURCE_DIR}/koe-bindings.cpp
)

if (DEFINED EMSCRIPTEN)
  add_executable(koe-bindings)
  target_sources(koe-bindings PRIVATE ${KOE_SOURCES})
  target_link_libraries(koe-bindings PRIVATE mlspp dave)

  set(CONFIG "-sWASM=1 -sWASM_BIGINT -STANDALONE_WASM=1 -sALLOW_MEMORY_GROWTH")
  set(EXPORTS "-s EXPORTED_FUNCTIONS=['_koe_dave_session_create']")

  set_target_properties(koe-bindings PROPERTIES COMPILE_FLAGS 
    "${KOE_DYLIB_COMPILE_FLAGS}"
  )
  set_target_properties(koe-bindings PROPERTIES LINK_FLAGS    
    "${KOE_DYLIB_COMPILE_FLAGS} ${CONFIG} ${EXPORTS} --no-entry --whole-archive --js-library ${CMAKE_CURRENT_SOURCE_DIR}/common/libkoe-host-iface.js"
  )
endif()
