import std;
import id_checkdigit from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    var full: u8[16] = [0; 16];
    for algo in -1..4 {
        for pi in 0..4 {
            let pay: const u8[:] = if pi == 0 { "12345" } else { if pi == 1 { "0794" } else { if pi == 2 { "" } else { "12x" } } };
            let want = algo >= 0 && algo <= 2 && pi < 2;
            var d: u8 = 0;
            let rc = id_checkdigit::check_digit(pay, algo, d);
            var ok = true;
            if want {
                for j in 0..pay.len { full[j] = pay[j]; }
                full[pay.len] = d;
                var v = false;
                if rc != 0 || id_checkdigit::verify_with_check(full[0..pay.len + 1], algo, v) != 0 || !v { ok = false; }
            } else {
                if rc == 0 || d != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    var buf: u8[>..] = [];
    let arc = id_checkdigit::append_check_digit("7992739871", 0, buf);
    let post_a = arc == 0 && id_checkdigit::is_valid_luhn(buf[..])
        && id_checkdigit::is_valid_gs1("96385074")
        && id_checkdigit::is_valid_iso7064("07940")
        && id_checkdigit::algo_name(0) == "luhn";
    law(k, true, arc == 0, post_a);
}
