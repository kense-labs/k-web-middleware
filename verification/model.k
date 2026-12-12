import std;
import web_middleware from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { let auth = i < 32; let route = (i & 16) == 0; let n = i % 4; let limit = i / 4 % 4; var c = web_middleware::Context { auth, n, limit, route, .. };
        let want = if !auth { 401 } else if n > limit { 413 } else if !route { 404 } else { 200 }; let result = web_middleware::handle(c);
        law(i, want == 200, result == 200, result == want && !web_middleware::run_next(c) && c.step == (if want == 401 { 1 } else if want == 413 { 2 } else { 3 })); }
}
