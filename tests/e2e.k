import std;
import db_mongodb from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    assert(db_mongodb::find_docs(c, 19, "demo", "items", 20)); var b: u8[>..] = [];
    assert(net::read(peer, b, 1024) > 0 && db_mongodb::word(b, 0) == b.len && db_mongodb::word(b, 12) == 2013 && find(b, "items") > 0);
    let empty: u8[26] = [26, 0, 0, 0, 1, 0, 0, 0, 19, 0, 0, 0, 221, 7, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0];
    var data: u8[>..] = []; assert(db_mongodb::response(empty, 19, data) && data.len == 5);
    print("E2E OK");
}
