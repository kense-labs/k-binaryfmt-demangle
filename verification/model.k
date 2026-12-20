import std;
import binaryfmt_demangle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let syms = ["_Z3foov", "_Z4maini", "_Z10abcdefghijv", "_Z1a", "plain", "_Z0foo", "_Z9short", "_Zabc", ""];
    let exps = [true, true, true, true, false, false, false, false, false];
    let lens = [3, 4, 10, 1, 0, 0, 0, 0, 0];
    for rep in 0..2 {
        for i in 0..9 {
            let r = binaryfmt_demangle::decode_name(syms[i]);
            let exp = exps[i];
            let post = if exp { r.rc == 0 && r.ident_len == lens[i] } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
