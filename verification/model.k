import std;
import db_mongodb from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { let b: u8[26] = [26, 0, 0, 0, 1, 0, 0, 0, (i / 8) as u8, 0, 0, 0, 221, 7, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0]; var out: u8[>..] = [];
        let ok = db_mongodb::response(b, i % 8, out); law(i, i / 8 == i % 8, ok, if ok { out.len == 5 && out[0] == 5 } else { out.len == 0 }); }
}
