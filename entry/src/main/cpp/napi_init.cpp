#include "hilog/log.h"
#include "napi/native_api.h"
#include "rime_api.h"

#include <cstring>
#include <unistd.h>

#undef LOG_DOMAIN
#undef LOG_TAG
#define LOG_DOMAIN 0x3200
#define LOG_TAG "RimeNative"


namespace {

constexpr const char *RIME_ROOT = "/data/storage/el2/base/haps/entry/files/rime";
constexpr const char *RIME_LOG_DIR = "/data/storage/el2/base/haps/entry/files/log";
constexpr const char *RIME_USER_DIR = "/data/storage/el2/base/haps/entry/files/user_data";
constexpr const char *TEST_SCHEMA_ID = "luna_pinyin";

void MyRimeNotificationHandler(void *context, RimeSessionId session_id, const char *type, const char *value) {
    (void)context;
    (void)session_id;
    if (type && value && strcmp(type, "deploy") == 0) {
        if (strcmp(value, "success") == 0) {
            OH_LOG_INFO(LOG_APP, "[RIME] deploy success");
        } else if (strcmp(value, "failure") == 0) {
            OH_LOG_ERROR(LOG_APP, "[RIME] deploy failure");
        } else {
            OH_LOG_INFO(LOG_APP, "[RIME] deploy event: %{public}s", value);
        }
    }
}

void PrintRimeStatus(const RimeApi *api, RimeSessionId sessionId) {
    RimeStatus status;
    RIME_STRUCT_INIT(RimeStatus, status);

    if (!api->get_status(sessionId, &status)) {
        OH_LOG_ERROR(LOG_APP, "[RIME] get_status failed, session=%{public}lu", sessionId);
        return;
    }

    OH_LOG_INFO(LOG_APP, "[RIME] is_disabled=%{public}d is_composing=%{public}d", status.is_disabled,
                status.is_composing);
    if (status.schema_id) {
        OH_LOG_INFO(LOG_APP, "[RIME] schema_id=%{public}s", status.schema_id);
    }
    if (status.schema_name) {
        OH_LOG_INFO(LOG_APP, "[RIME] schema_name=%{public}s", status.schema_name);
    }
    // api->free_status(&status);
}

void RunRimeSmokeTest() {
    static RIME_MODULE_LIST(default_modules, "default");
    RimeApi *api = rime_get_api();
    if (!api) {
        OH_LOG_ERROR(LOG_APP, "[RIME] rime_get_api failed");
        return;
    }

    OH_LOG_INFO(LOG_APP, "========== RIME smoke test begin ==========");
    OH_LOG_INFO(LOG_APP, "[RIME] version=%{public}s", api->get_version());

    RimeTraits traits={0};
    RIME_STRUCT_INIT(RimeTraits, traits);
    traits.app_name = "rime.oh.demo";
    traits.shared_data_dir = "/data/storage/el2/base/haps/entry/files/share_data";
    traits.user_data_dir = "/data/storage/el2/base/haps/entry/files/user_data";
    traits.log_dir = "/data/storage/el2/base/haps/entry/files/log";

    traits.distribution_name = "rime";
    traits.distribution_code_name = "rime";
    traits.distribution_version = "1.0";

    traits.modules = default_modules;


    api->setup(&traits);
    api->set_notification_handler(MyRimeNotificationHandler, nullptr);
    api->initialize(&traits);
    api->start_maintenance(true);
    while (api->is_maintenance_mode()) {
        usleep(100000);
    }

    RimeSessionId session = api->create_session();
    if (!session) {
        OH_LOG_ERROR(LOG_APP, "[RIME] create_session failed");
        api->finalize();
        return;
    }

    OH_LOG_INFO(LOG_APP, "[RIME] session created: %{public}ld", session);

    if (!api->select_schema(session, TEST_SCHEMA_ID)) {
        OH_LOG_ERROR(LOG_APP, "[RIME] select_schema('%{public}s') failed", TEST_SCHEMA_ID);
    } else {
        OH_LOG_INFO(LOG_APP, "[RIME] select_schema('%{public}s') success", TEST_SCHEMA_ID);
    }

    char current_schema[256] = {0};
    if (api->get_current_schema(session, current_schema, sizeof(current_schema))) {
        OH_LOG_INFO(LOG_APP, "[RIME] current_schema=%{public}s", current_schema);
    } else {
        OH_LOG_ERROR(LOG_APP, "[RIME] get_current_schema failed");
    }


    api->set_option(session, "ascii_mode", False);

    api->process_key(session,'n',0);
    PrintRimeStatus(api, session);

//    if (!api->simulate_key_sequence(session, "ni")) {
//        OH_LOG_ERROR(LOG_APP, "simulate_key_sequence failed");
//    }


    RimeContext context;
    RIME_STRUCT_INIT(RimeContext, context);

    if (api->get_context(session, &context)) {
        OH_LOG_INFO(LOG_APP, "[RIME] candidates=%{public}d", context.menu.num_candidates);
    }
    if (api->get_context(session, &context)) {

        const char *preedit = context.composition.preedit ? context.composition.preedit : "null";
        OH_LOG_INFO(LOG_APP, "[RIME] preedit=%{public}s candidates=%{public}d", preedit, context.menu.num_candidates);

        for (int i = 0; i < context.menu.num_candidates; ++i) {
            const char *text = context.menu.candidates[i].text ? context.menu.candidates[i].text : "null";
            OH_LOG_INFO(LOG_APP, "[RIME] candidate[%{public}d]=%{public}s", i, text);
        }

        if (context.menu.num_candidates > 0) {
            if (!api->process_key(session, 0x20, 0)) {
                OH_LOG_ERROR(LOG_APP, "[RIME] process_key(space) failed");
            }

            RimeCommit commit;
            RIME_STRUCT_INIT(RimeCommit, commit);
            if (api->get_commit(session, &commit)) {
                OH_LOG_INFO(LOG_APP, "[RIME] commit=%{public}s", commit.text ? commit.text : "null");
                api->free_commit(&commit);
            } else {
                OH_LOG_ERROR(LOG_APP, "[RIME] get_commit failed");
            }
        } else {
            OH_LOG_ERROR(LOG_APP, "[RIME] no candidates after input 'ni'");
        }

        api->free_context(&context);
    } else {
        OH_LOG_ERROR(LOG_APP, "[RIME] get_context failed");
    }

    api->destroy_session(session);
    api->finalize();
    OH_LOG_INFO(LOG_APP, "========== RIME smoke test end ==========");
}

napi_value CreateSumResult(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2] = {nullptr};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    double value0 = 0;
    double value1 = 0;
    if (argc >= 2) {
        napi_get_value_double(env, args[0], &value0);
        napi_get_value_double(env, args[1], &value1);
    }

    napi_value sum;
    napi_create_double(env, value0 + value1, &sum);
    return sum;
}

} // namespace

static napi_value Add(napi_env env, napi_callback_info info) {
    RunRimeSmokeTest();
    return CreateSumResult(env, info);
}

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports) {
    napi_property_descriptor desc[] = {{"add", nullptr, Add, nullptr, nullptr, nullptr, napi_default, nullptr}};
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}
EXTERN_C_END

static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "entry",
    .nm_priv = ((void *)0),
    .reserved = {0},
};

extern "C" __attribute__((constructor)) void RegisterEntryModule(void) { napi_module_register(&demoModule); }
