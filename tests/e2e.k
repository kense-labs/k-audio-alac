import std;
import audio_alac from "..";

fn main() {
    var c = audio_alac::AlacCookie { frame_length: 4096, bit_depth: 24, channels: 2, sample_rate: 96000 };
    let r = audio_alac::decode_apple(c);
    assert(r.ok && r.frame_pcm_bytes == 4096 * 2 * 3);

    var bad = audio_alac::AlacCookie { frame_length: 4096, bit_depth: 8, channels: 2, sample_rate: 44100 };
    let e = audio_alac::decode_apple(bad);
    assert(!e.ok && e.rc == 2);
    assert(audio_alac::alac_diagnostic(e.rc) == "unsupported_alac_bit_depth");
    print("E2E OK");
}
