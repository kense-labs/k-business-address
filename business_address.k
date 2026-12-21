namespace business_address;

import std;
import .internal.business_address_core;

struct PostalAddress {
    ok:         bool = false,
    rc:         i64  = 0,
    postal_len: i64  = 0,
    city_len:   i64  = 0,
    street_len: i64  = 0,
}

inline fn address_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_iso_country_prefix"; }
    if rc == 2 { return "missing_address_segments"; }
    return "empty_required_address_field";
}

inline fn parse_address(raw: const u8[:]) -> PostalAddress {
    // Format: CC|POSTAL|CITY|STREET
    if raw.len < 7 {
        return PostalAddress { ok: false, rc: 1, .. };
    }
    if !business_address_core::is_upper(raw[0]) || !business_address_core::is_upper(raw[1]) || raw[2] != 124 {
        return PostalAddress { ok: false, rc: 1, .. };
    }
    let p2 = business_address_core::find_bar(raw, 3);
    if p2 < 0 { return PostalAddress { ok: false, rc: 2, .. }; }
    let p3 = business_address_core::find_bar(raw, p2 + 1);
    if p3 < 0 { return PostalAddress { ok: false, rc: 2, .. }; }
    let plen = p2 - 3;
    let clen = p3 - (p2 + 1);
    let slen = raw.len - (p3 + 1);
    if plen < 3 || clen <= 0 || slen <= 0 {
        return PostalAddress { ok: false, rc: 3, .. };
    }
    return PostalAddress { ok: true, rc: 0, postal_len: plen, city_len: clen, street_len: slen };
}
