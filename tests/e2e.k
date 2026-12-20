import std;
import geo_geodesic from "..";

fn main() {
    let d1 = geo_geodesic::distance(0, 1790000, 0, -1790000);
    assert(d1.ok && d1.antimeridian_wrapped && d1.meters > 220000 && d1.meters < 225000);

    let bad = geo_geodesic::distance(910000, 0, 0, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(geo_geodesic::geodesic_diagnostic(bad.rc) == "invalid_wgs84_coordinate");

    let d2 = geo_geodesic::distance(0, 0, 0, 0);
    assert(d2.ok && d2.meters == 0);

    let bad_lon = geo_geodesic::distance(0, 1900000, 0, 0);
    assert(!bad_lon.ok && bad_lon.rc == 1);
    assert(geo_geodesic::geodesic_diagnostic(0) == "ok");
    print("E2E OK");
}
