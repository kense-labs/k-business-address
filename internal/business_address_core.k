namespace business_address_core;

import std;

fn is_upper(c: u8) -> bool {
    return c >= 65 && c <= 90;
}

fn find_bar(s: const u8[:], start: i64) -> i64 {
    for i in start..s.len {
        if s[i] == 124 { return i; }
    }
    return -1;
}
