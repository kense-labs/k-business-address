import std;
import business_address from "..";

fn main() {
    let a = business_address::parse_address("CN|200000|Shanghai|Nanjing Rd");
    assert(a.ok && a.postal_len == 6 && a.city_len == 8 && a.street_len == 10);

    let bad = business_address::parse_address("cn|200000|Shanghai|Rd");
    assert(!bad.ok && bad.rc == 1);
    assert(business_address::address_diagnostic(bad.rc) == "invalid_iso_country_prefix");

    let b1_short = business_address::parse_address("CN|1");
    assert(!b1_short.ok && b1_short.rc == 1);
    let b2 = business_address::parse_address("CN|200000Shanghai");
    assert(!b2.ok && b2.rc == 2);
    let b3 = business_address::parse_address("CN|12|Shanghai|Rd");
    assert(!b3.ok && b3.rc == 3);
    assert(business_address::address_diagnostic(0) == "ok");
    assert(business_address::address_diagnostic(2) == "missing_address_segments");
    assert(business_address::address_diagnostic(3) == "empty_required_address_field");
    print("E2E OK");
}
