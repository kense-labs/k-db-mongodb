namespace db_mongodb;

import std;
import net;

inline fn le(b: u8[>..]&, v: i64) {
    let buf: u8[4] = [v as! u8, (v >> 8) as! u8, (v >> 16) as! u8, (v >> 24) as! u8];
    b.append(buf);
}
inline fn word(b: const u8[:], at: i64) -> i64 {
    let w = b[at..at + 4];
    return (w[0] as i64) | ((w[1] as i64) << 8) | ((w[2] as i64) << 16) | ((w[3] as i64) << 24);
}
inline fn string_field(b: u8[>..]&, name: const u8[:], value: const u8[:]) {
    b.push(2); b.append(name); b.push(0); le(b, value.len + 1); b.append(value); b.push(0);
}
fn find_docs(sock: i64, id: i64, db: const u8[:], collection: const u8[:], limit: i64) -> bool {
    if id < 0 || id > 2147483647 || db.len == 0 || db.len > 63 || collection.len == 0 || collection.len > 255 || contains(db, 0) || contains(collection, 0) || limit < 1 || limit > 1000 { return false; }
    var fields: u8[>..] = []; string_field(fields, "find", collection);
    fields.push(3); fields.append("filter"); fields.push(0); le(fields, 5); fields.push(0);
    fields.push(16); fields.append("limit"); fields.push(0); le(fields, limit); string_field(fields, "$db", db);
    var data: u8[>..] = []; le(data, 26 + fields.len); le(data, id); le(data, 0); le(data, 2013); le(data, 0); data.push(0);
    le(data, fields.len + 5); data.append(fields); data.push(0); return net::write(sock, data) == data.len;
}
inline fn response(b: const u8[:], id: i64, out: u8[>..]&) -> bool {
    if b.len < 26 || word(b, 0) != b.len || word(b, 8) != id || word(b, 12) != 2013 || word(b, 16) != 0 || b[20] != 0 || word(b, 21) != b.len - 21 || b[b.len - 1] != 0 { return false; }
    out.append(b[21..]); return true;
}
