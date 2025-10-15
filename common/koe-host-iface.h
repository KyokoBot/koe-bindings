
// THIS FILE IS AUTO-GENERATED. CHECK interface.mjs IF YOU NEED TO MAKE CHANGES.
// SPDX-License-Identifier: MIT
// Copyright (c) 2025 Koe contributors (see LICENSE for details)
#ifndef KOE_HOST_INTERFACE_H
#define KOE_HOST_INTERFACE_H

#ifdef __cplusplus
extern "C" {
#endif // __cplusplus

typedef long long JvmInstanceHandle;
typedef signed char jbyte;
typedef short jshort;
typedef int jint;
typedef long long jlong;

// Host imported functions
JvmInstanceHandle koe_cryptor_create(jbyte keyData, jint keyDataLength);
void koe_cryptor_destroy(JvmInstanceHandle handle);

#ifdef __EMSCRIPTEN__
// WASM-specific host imports
void  __attribute__((used)) koe_dave_on_error(JvmInstanceHandle session, const char* source, const char* reason);
#endif

#ifdef __cplusplus
}
#endif // __cplusplus

#endif // KOE_HOST_IMPORTS_H
