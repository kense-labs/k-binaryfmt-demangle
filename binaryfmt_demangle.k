namespace binaryfmt_demangle;

import std;
import .internal.binaryfmt_demangle_core;

struct Demangled {
    ok:          bool = false,
    rc:          i64  = 0,
    ident_start: i64  = 0,
    ident_len:   i64  = 0,
}

inline fn demangle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "symbol does not start with Itanium _Z prefix"; }
    return "mangled identifier length prefix invalid or truncated";
}

inline fn decode_name(sym: const u8[:]) -> Demangled {
    if sym.len < 4 || sym[0] != 95 || sym[1] != 90 {
        return Demangled { ok: false, rc: 1, .. };
    }
    var pos:      i64 = 2;
    var name_len: i64 = 0;
    while pos < sym.len && binaryfmt_demangle_core::is_digit(sym[pos]) {
        let d: i64 = sym[pos] - 48;
        name_len = name_len * 10 + d;
        pos += 1;
    }
    if name_len <= 0 || pos + name_len > sym.len {
        return Demangled { ok: false, rc: 2, .. };
    }
    return Demangled { ok: true, rc: 0, ident_start: pos, ident_len: name_len };
}
