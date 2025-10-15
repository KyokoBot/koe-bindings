set(BORINGSSL_SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/boringssl)
add_library(boringssl STATIC
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_bitstr.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_bool.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_d2i_fp.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_dup.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_gentm.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_i2d_fp.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_int.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_mbstr.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_object.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_octet.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_print.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/asn1_lib.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/asn1_par.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/asn_pack.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_strex.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_strnid.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_time.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_type.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_utctm.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/a_utf8.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/f_int.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/f_string.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/posix_time.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_dec.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_enc.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_fre.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_new.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_typ.c
  ${BORINGSSL_SOURCE_DIR}/crypto/asn1/tasn_utl.c
)
target_include_directories(boringssl PUBLIC ${BORINGSSL_SOURCE_DIR}/include)
set_target_properties(boringssl PROPERTIES COMPILE_FLAGS 
  "${KOE_LIB_COMPILE_FLAGS}"
)