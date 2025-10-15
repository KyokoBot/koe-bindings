import { hostImports } from "./interface.mjs";
import fs from "node:fs";
import path from "node:path";

const dirname = path.dirname(new URL(import.meta.url).pathname);

/**
 * @param {import("./interface.mjs").KIFuncDef} func
 * @param {string} attributes
 * @returns {string}
 */
function funcDefToCType(func, attributes = "") {
  const argList = func.args.map((arg) => `${arg.type} ${arg.name}`).join(", ");
  const attr = attributes.length ? ` ${attributes} ` : "";
  return `${func.returnType} ${attr}${func.name}(${argList})`;
}

/**
 * @param {import("./interface.mjs").KIFuncDef} func
 * @returns {string}
 */
function funcDefToJSStub(func) {
  const argList = func.args.map((arg) => arg.name).join(", ");
  return `${func.name}: (${argList}) => { throw "stub"; }`;
}

function generateCHeader() {
  const hostImportsStr = hostImports
    .filter((f) => !f.isEmscriptenOnly)
    .map((f) => funcDefToCType(f))
    .join(";\n");
  const hostImportsEmStr = hostImports
    .filter((f) => f.isEmscriptenOnly)
    .map((f) => funcDefToCType(f, "__attribute__((used))"))
    .join(";\n");

  return `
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
${hostImportsStr};

#ifdef __EMSCRIPTEN__
// WASM-specific host imports
${hostImportsEmStr};
#endif

#ifdef __cplusplus
}
#endif // __cplusplus

#endif // KOE_HOST_IMPORTS_H
`;
}

function generateJSLib() {
  const hostImportsStr = hostImports
    .map((f) => `  ${funcDefToJSStub(f)}`)
    .join(",\n");

  return `
// THIS FILE IS AUTO-GENERATED. CHECK interface.mjs IF YOU NEED TO MAKE CHANGES.

const KoeHostIface = {
${hostImportsStr}
};

addToLibrary(KoeHostIface);
`;
}

const commonDir = path.join(dirname, "common");

const cHeaderPath = path.join(commonDir, "koe-host-iface.h");
fs.writeFileSync(cHeaderPath, generateCHeader());
console.log(`Generated ${cHeaderPath}`);

const jsLibPath = path.join(commonDir, "libkoe-host-iface.js");
fs.writeFileSync(jsLibPath, generateJSLib());
console.log(`Generated ${jsLibPath}`);