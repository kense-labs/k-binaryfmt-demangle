import std;
import binaryfmt_demangle from "..";

fn main() {
    let r = binaryfmt_demangle::decode_name("_Z4mainv");
    assert(r.ok && r.ident_start == 3 && r.ident_len == 4);

    let trunc = binaryfmt_demangle::decode_name("_Z9foo");
    assert(!trunc.ok && trunc.rc == 2);
    assert(binaryfmt_demangle::demangle_diagnostic(trunc.rc) == "mangled identifier length prefix invalid or truncated");

    assert(!binaryfmt_demangle::decode_name("plain_c").ok);
    print("E2E OK");
}
