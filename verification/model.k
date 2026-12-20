import std;
import business_address from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let addrs: const u8[:][16] = [
        "CN|100000|Beijing|Main",
        "US|94105|SF|Market",
        "JP|1000001|Tokyo|Chiyoda",
        "DE|10115|Berlin|Mitte",
        "cn|100000|Beijing|Main",
        "12|100000|Beijing|Main",
        "USA|94105|SF|Market",
        "CN|10|Beijing|Main",
        "CN|100000||Main",
        "CN|100000|Beijing|",
        "CN|100000|Beijing",
        "",
        "GB|SW1A|London|Downing",
        "SG|018956|Singapore|Bay",
        "FR|75001|Paris|Louvre",
        "FR||Paris|Louvre",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false, false, false, false,
        true, true, true, false,
    ];
    for i in 0..16 {
        let r = business_address::parse_address(addrs[i]);
        let post = if exps[i] { r.rc == 0 && r.postal_len >= 3 && r.city_len > 0 && r.street_len > 0 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
