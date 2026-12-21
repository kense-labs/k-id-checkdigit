import std;
import id_checkdigit from "..";

fn main() {
    var d: u8 = 0;
    var ok = false;
    // 01: Luhn ("7992739871" -> '3'), GS1 ("9638507" -> '4'), ISO 7064 Mod-11-2 ("0794" -> '0')
    assert(id_checkdigit::check_digit("7992739871", 0, d) == 0 && d == 51);
    assert(id_checkdigit::verify_with_check("79927398713", 0, ok) == 0 && ok);
    assert(id_checkdigit::is_valid_luhn("79927398713"));
    assert(id_checkdigit::check_digit("9638507", 1, d) == 0 && d == 52);
    assert(id_checkdigit::is_valid_gs1("96385074"));
    assert(id_checkdigit::check_digit("0794", 2, d) == 0 && d == 48);
    assert(id_checkdigit::is_valid_iso7064("07940"));

    // 02: unsupported algorithm & non-digit diagnostics
    let rc_a = id_checkdigit::check_digit("123", 3, d);
    assert(rc_a == 1 && id_checkdigit::checkdigit_diagnostic(rc_a) == "unsupported checkdigit algorithm");
    let rc_p = id_checkdigit::check_digit("12a", 0, d);
    assert(rc_p == 2 && id_checkdigit::checkdigit_diagnostic(rc_p) == "payload must be non-empty ASCII digits");

    // 03: altered check digit fails verification
    assert(id_checkdigit::verify_with_check("79927398714", 0, ok) == 0 && !ok);
    assert(!id_checkdigit::is_valid_luhn("79927398714"));

    // 04: algo_name & append_check_digit
    assert(id_checkdigit::algo_name(0) == "luhn" && id_checkdigit::algo_name(1) == "gs1" && id_checkdigit::algo_name(2) == "iso7064-mod11-2");
    var buf: u8[>..] = [];
    assert(id_checkdigit::append_check_digit("7992739871", 0, buf) == 0 && buf[..] == "79927398713");

    print("E2E OK");
}
