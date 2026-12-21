namespace business_address_core;

import std;

inline fn is_upper(c: u8) -> bool {
    return c >= 65 && c <= 90;
}

inline fn find_bar(s: const u8[:], start: i64) -> i64 {
    let st = if start >= 0 { start } else { 0 };
    for i in st..s.len {
        if s[i] == 124 { return i; }
    }
    return -1;
}
