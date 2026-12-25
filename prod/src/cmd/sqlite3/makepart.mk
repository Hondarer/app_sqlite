# 公式 CLI シェル (shell.c) から sqlite3 コマンドをビルドする。
#
# shell.c は app/sqlite/packages 配下の zip から機械的に展開される生成物であり、
# 手動改変しない (再展開で上書きされる)。行編集オプション (-DHAVE_READLINE 等) は
# 付与せず、readline/editline への外部依存を避けた最小構成でビルドする。

ifdef PLATFORM_WINDOWS
    CFLAGS += /FI"$(MYAPP_DIR)/prod/include_internal/sqlite3_app_namespace.h"
else
    CFLAGS += -include "$(MYAPP_DIR)/prod/include_internal/sqlite3_app_namespace.h"
endif

# upstream の一次ソース自体に残る警告だけを、このリーフで抑制する。
ifdef PLATFORM_LINUX
    CFLAGS   += -Wno-padded -Wno-cast-qual -Wno-undef -Wno-switch-default -Wno-format-nonliteral -Wno-maybe-uninitialized -Wno-missing-prototypes -Wno-missing-declarations -Wno-unused-parameter -Wno-conversion -Wno-sign-conversion
    CXXFLAGS += -Wno-padded -Wno-cast-qual -Wno-undef -Wno-switch-default -Wno-format-nonliteral -Wno-maybe-uninitialized -Wno-missing-declarations -Wno-unused-parameter -Wno-conversion -Wno-sign-conversion
endif

ifdef PLATFORM_WINDOWS
    CFLAGS   += /wd4200
    CXXFLAGS += /wd4200
endif

LIBS += sqlite3_app

ifdef PLATFORM_LINUX
    # sqlite3.c の拡張ロード機能 (dlopen 等) を利用するため libdl が必要
    LIBS += dl
endif
