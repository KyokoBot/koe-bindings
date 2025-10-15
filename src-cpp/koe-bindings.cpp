#include <koe-host-iface.h>
#include <string>
#include <string_view>
#include <new>
#include "dave/mls/session.h"

using namespace discord::dave;

extern "C"
{
    JvmInstanceHandle koe_dave_session_create(const char *contextId, jint contextIdLength,
                                              const char *authSessionId, jint authSessionIdLength)
    {
        std::string authSessionIdStr(authSessionId, authSessionIdLength);

        auto session_raw = operator new(sizeof(mls::Session), std::align_val_t(alignof(mls::Session)));
        auto session = new (session_raw) mls::Session(contextId, authSessionIdStr, [session_raw](std::string source, std::string reason)
                                                      { koe_dave_on_error((JvmInstanceHandle)session_raw, source.c_str(), reason.c_str()); });
        return (JvmInstanceHandle)session;
    }
}