namespace geo_geodesic_core;

import std;

inline fn cos_e4_deg_e4(lat_e4: i64) -> i64 {
    // Cosine in [0, 10000] for |lat| in [0, 900000]
    let a = if lat_e4 < 0 { -lat_e4 } else { lat_e4 };
    if a >= 900000 { return 0; }
    // Bhaskara I approximation: cos(x) ~= (1 - (x/90)^2 * 4/5 ...) refined:
    // Using radians scaled by 10000: r = a * 17453 / 100000000 -> r_e4 = a * 1745 / 100000
    let r = (a * 17453) / 1000000; // in 1e-4 rad (0..15707)
    let r2 = (r * r) / 10000;
    let r4 = (r2 * r2) / 10000;
    var c = 10000 - r2 / 2 + r4 / 24;
    if c < 0 { c = 0; }
    if c > 10000 { c = 10000; }
    return c;
}

inline fn isqrt(n: i64) -> i64 {
    if n <= 0 { return 0; }
    var x = n;
    var y = (x + 1) / 2;
    while y < x {
        x = y;
        y = (x + n / x) / 2;
    }
    return x;
}
