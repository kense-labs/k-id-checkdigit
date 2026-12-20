import std;
import id_checkdigit from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for algo in -1..4 {
        for pi in 0..4 {
            let pay: const u8[:] = if pi == 0 { "12345" } else { if pi == 1 { "0794" } else { if pi == 2 { "" } else { "12x" } } };
            let want = algo >= 0 && algo <= 2 && pi < 2;
            var d: u8 = 0;
            let rc = id_checkdigit::check_digit(pay, algo, d);
            var ok = true;
            if want {
                var full: u8[>..] = [];
                full.append(pay);
                full.push(d);
                var v = false;
                if rc != 0 || id_checkdigit::verify_with_check(full[..], algo, v) != 0 || !v { ok = false; }
            } else {
                if rc == 0 || d != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
