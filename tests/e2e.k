import std;
import web_middleware from "..";

fn main() {
    var c = web_middleware::Context { false, 100, 1, false, .. }; assert(web_middleware::handle(c) == 401 && c.step == 1 && !web_middleware::run_next(c));
    var d = web_middleware::Context { true, 0, 0, true, .. }; assert(web_middleware::handle(d) == 200 && d.step == 3);
    print("E2E OK");
}
