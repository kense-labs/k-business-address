import std;
import business_address from "..";

fn main() {
    let a = business_address::parse_address("CN|200000|Shanghai|Nanjing Rd");
    assert(a.ok && a.postal_len == 6 && a.city_len == 8 && a.street_len == 10);

    let bad = business_address::parse_address("cn|200000|Shanghai|Rd");
    assert(!bad.ok && bad.rc == 1);
    assert(business_address::address_diagnostic(bad.rc) == "invalid_iso_country_prefix");
    print("E2E OK");
}
