import std;
import audio_alac from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ds:  i64[3] = [8, 16, 24];
    let fls: i64[2] = [0, 1024];
    for di in 0..3 {
        for fi in 0..2 {
            let d = ds[di];
            let fl = fls[fi];
            var c = audio_alac::AlacCookie { frame_length: fl, bit_depth: d, channels: 2, sample_rate: 48000 };
            let res = audio_alac::decode_apple(c);
            let exp = (fl > 0) && (d == 16 || d == 24);
            let post = if exp {
                res.rc == 0 && res.frame_pcm_bytes == fl * 2 * (d / 8)
            } else {
                res.rc > 0 && res.frame_pcm_bytes == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
