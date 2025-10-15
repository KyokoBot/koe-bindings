set(LIBDAVE_SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/libdave)
add_library(dave STATIC 
  # We have our own bindings, optimized for Java
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/bindings_wasm.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/boringssl_cryptor.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/codec_utils.cpp
  # We supply our own factory that creates JVMCryptor
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/cryptor.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/cryptor_manager.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/decryptor.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/encryptor.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/frame_processors.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/logger.cpp
  # We implement our own persisted key pair code
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/detail/persisted_key_pair_apple.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/detail/persisted_key_pair_generic.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/detail/persisted_key_pair_null.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/detail/persisted_key_pair_win.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/persisted_key_pair.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/persisted_key_pair_null.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls_key_ratchet.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/parameters.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/session.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/user_credential.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/mls/util.cpp
  # ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/openssl_cryptor.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/utils/leb128.cpp
  ${LIBDAVE_SOURCE_DIR}/cpp/src/dave/version.cpp
)
target_include_directories(dave PUBLIC ${LIBDAVE_SOURCE_DIR}/cpp/src)
target_link_libraries(dave PUBLIC mlspp)
set_target_properties(dave PROPERTIES COMPILE_FLAGS 
  "${KOE_LIB_COMPILE_FLAGS}"
)

if(WITH_BORINGSSL)
  target_link_libraries(dave PUBLIC boringssl)
endif()