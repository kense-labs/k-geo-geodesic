import std;
import geo_geodesic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pts_lat: const i64[4] = [0, 450000, 900000, 950000];
    let pts_lon: const i64[4] = [-1790000, 0, 1790000, 1850000];
    for i in 0..4 {
        for j in 0..4 {
            let lat1 = pts_lat[i];
            let lon1 = pts_lon[j];
            let lat2 = 0;
            let lon2 = -1790000;
            let exp = lat1 >= -900000 && lat1 <= 900000 && lon1 >= -1800000 && lon1 <= 1800000;
            let r = geo_geodesic::distance(lat1, lon1, lat2, lon2);
            let sym = geo_geodesic::distance(lat2, lon2, lat1, lon1);
            var post = false;
            if exp {
                let antimeridian_ok = if lat1 == 0 && lon1 == 1790000 { r.meters < 300000 } else { true };
                post = r.rc == 0 && r.meters == sym.meters && r.meters >= 0 && antimeridian_ok;
            } else {
                post = r.rc == 1 && r.meters == 0;
            }
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
