namespace web_middleware;

import std;

struct Context { authenticated: bool, bytes: i64, limit: i64, matched: bool, step: i64 = 0, status: i64 = 0 }
inline fn run_next(c: Context&) -> bool {
    if c.status != 0 { return false; }
    c.step += 1;
    if c.step == 1 && !c.authenticated { c.status = 401; }
    if c.step == 2 && (c.bytes < 0 || c.bytes > c.limit) { c.status = 413; }
    if c.step == 3 { c.status = if c.matched { 200 } else { 404 }; }
    return true;
}
inline fn handle(c: Context&) -> i64 { while run_next(c) {} return c.status; }
