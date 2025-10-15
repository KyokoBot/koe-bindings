// SPDX-License-Identifier: MIT
// Copyright (c) 2024 Discord, Inc. (see libdave/LICENSE for details)
// Copyright (c) 2025 Koe contributors (see LICENSE for details)
#include "cryptor.h"

#include "jvm_cryptor.h"

namespace discord {
namespace dave {

std::unique_ptr<ICryptor> CreateCryptor(const EncryptionKey& encryptionKey)
{
    auto cryptor = std::make_unique<JVMCryptor>(encryptionKey);

    return cryptor->IsValid() ? std::move(cryptor) : nullptr;
}

} // namespace dave
} // namespace discord
