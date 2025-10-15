// SPDX-License-Identifier: MIT
// Copyright (c) 2024 Discord, Inc. (see libdave/LICENSE for details)
// Copyright (c) 2025 Koe contributors (see LICENSE for details)
#pragma once

#include <bytes/bytes.h>

#include "dave/cryptor.h"

namespace discord {
namespace dave {

class JVMCryptor : public ICryptor {
public:
    JVMCryptor(const EncryptionKey& encryptionKey);
    ~JVMCryptor();

    bool IsValid() const { return jvmInstanceHandle_ != 0; }

    bool Encrypt(ArrayView<uint8_t> ciphertextBufferOut,
                 ArrayView<const uint8_t> plaintextBuffer,
                 ArrayView<const uint8_t> nonceBuffer,
                 ArrayView<const uint8_t> additionalData,
                 ArrayView<uint8_t> tagBufferOut) override;
    bool Decrypt(ArrayView<uint8_t> plaintextBufferOut,
                 ArrayView<const uint8_t> ciphertextBuffer,
                 ArrayView<const uint8_t> tagBuffer,
                 ArrayView<const uint8_t> nonceBuffer,
                 ArrayView<const uint8_t> additionalData) override;

private:
    long jvmInstanceHandle_ = 0;
    EncryptionKey encryptionKey_;
};

} // namespace dave
} // namespace discord
