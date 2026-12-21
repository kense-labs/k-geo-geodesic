namespace geo_geodesic;

import std;
import .internal.geo_geodesic_core;

struct GeodesicResult {
    ok:                   bool = false,
    rc:                   i64  = 0,
    meters:               i64  = 0,
    antimeridian_wrapped: bool = false,
}

inline fn geodesic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_wgs84_coordinate";
}

inline fn distance(lat1_e4: i64, lon1_e4: i64, lat2_e4: i64, lon2_e4: i64) -> GeodesicResult {
    if lat1_e4 < -900000 || lat1_e4 > 900000 || lat2_e4 < -900000 || lat2_e4 > 900000 {
        return GeodesicResult { ok: false, rc: 1, .. };
    }
    if lon1_e4 < -1800000 || lon1_e4 > 1800000 || lon2_e4 < -1800000 || lon2_e4 > 1800000 {
        return GeodesicResult { ok: false, rc: 1, .. };
    }
    var dlat = lat2_e4 - lat1_e4;
    if dlat < 0 { dlat = -dlat; }
    var dlon = lon2_e4 - lon1_e4;
    if dlon < 0 { dlon = -dlon; }
    var wrapped = false;
    if dlon > 1800000 { dlon = 3600000 - dlon; }
    if (lon2_e4 - lon1_e4 > 1800000) || (lon1_e4 - lon2_e4 > 1800000) {
        wrapped = true;
    }
    let mid_lat = (lat1_e4 + lat2_e4) / 2;
    let cos_m = geo_geodesic_core::cos_e4_deg_e4(mid_lat);
    // WGS84 meridional ~111132 m/deg, equatorial ~111320 m/deg
    let dy = (dlat * 111132) / 10000;
    let dx = (((dlon * 111320) / 10000) * cos_m) / 10000;
    let dist = geo_geodesic_core::isqrt(dx * dx + dy * dy);
    return GeodesicResult { ok: true, rc: 0, meters: dist, antimeridian_wrapped: wrapped };
}
