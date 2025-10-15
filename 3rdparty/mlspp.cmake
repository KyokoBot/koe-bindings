set(MLSPP_SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/mlspp)
set(HPKE_SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/hpke)

set(MLS_CXX_NAMESPACE "mlspp" CACHE STRING "Top-level Namespace for CXX")
message(STATUS "CXX Namespace: ${MLS_CXX_NAMESPACE}")

configure_file(
  "${MLSPP_SOURCE_DIR}/cmake/namespace.h.in"
  "${CMAKE_CURRENT_BINARY_DIR}/mlspp-generated/namespace.h"
  @ONLY
)
add_library(mlspp STATIC
  ${MLSPP_SOURCE_DIR}/lib/bytes/src/bytes.cpp
  ${MLSPP_SOURCE_DIR}/lib/mls_ds/src/tree_follower.cpp
  ${MLSPP_SOURCE_DIR}/lib/mls_vectors/src/mls_vectors.cpp
  ${MLSPP_SOURCE_DIR}/lib/tls_syntax/src/tls_syntax.cpp
  ${MLSPP_SOURCE_DIR}/src/common.cpp
  ${MLSPP_SOURCE_DIR}/src/core_types.cpp
  ${MLSPP_SOURCE_DIR}/src/credential.cpp
  ${MLSPP_SOURCE_DIR}/src/crypto.cpp
  ${MLSPP_SOURCE_DIR}/src/grease.cpp
  ${MLSPP_SOURCE_DIR}/src/key_schedule.cpp
  ${MLSPP_SOURCE_DIR}/src/messages.cpp
  ${MLSPP_SOURCE_DIR}/src/session.cpp
  ${MLSPP_SOURCE_DIR}/src/state.cpp
  ${MLSPP_SOURCE_DIR}/src/treekem.cpp
  ${MLSPP_SOURCE_DIR}/src/tree_math.cpp
  ${HPKE_SOURCE_DIR}/src/aead_cipher.cpp
  ${HPKE_SOURCE_DIR}/src/base64.cpp
  ${HPKE_SOURCE_DIR}/src/certificate.cpp
  ${HPKE_SOURCE_DIR}/src/common.cpp
  ${HPKE_SOURCE_DIR}/src/dhkem.cpp
  ${HPKE_SOURCE_DIR}/src/digest.cpp
  ${HPKE_SOURCE_DIR}/src/group.cpp
  ${HPKE_SOURCE_DIR}/src/hkdf.cpp
  ${HPKE_SOURCE_DIR}/src/hpke.cpp
  ${HPKE_SOURCE_DIR}/src/openssl_common.cpp
  ${HPKE_SOURCE_DIR}/src/random.cpp
  ${HPKE_SOURCE_DIR}/src/rsa.cpp
  # ${HPKE_SOURCE_DIR}/src/signature.cpp
  # ${HPKE_SOURCE_DIR}/src/userinfo_vc.cpp
)
target_include_directories(mlspp PUBLIC
  "${CMAKE_CURRENT_BINARY_DIR}/mlspp-generated"
  ${MLSPP_SOURCE_DIR}/include
  ${MLSPP_SOURCE_DIR}/third_party
  ${MLSPP_SOURCE_DIR}/lib/bytes/include
  ${HPKE_SOURCE_DIR}/include
  ${MLSPP_SOURCE_DIR}/lib/mls_ds/include
  ${MLSPP_SOURCE_DIR}/lib/mls_vectors/include
  ${MLSPP_SOURCE_DIR}/lib/tls_syntax/include
)
set_target_properties(mlspp PROPERTIES COMPILE_FLAGS 
  "${KOE_LIB_COMPILE_FLAGS}"
)

if(WITH_BORINGSSL)
  target_link_libraries(mlspp PUBLIC boringssl)
  target_compile_definitions(
    mlspp PRIVATE WITH_BORINGSSL=1
  )
else()
  target_compile_definitions(
    mlspp PRIVATE WITH_KOE_HOST=1
  )
endif()