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
    assert(audio_alac::alac_diagnostic(0) == "ok");
    assert(audio_alac::alac_diagnostic(1) == "invalid_alac_frame_length");
    assert(audio_alac::alac_diagnostic(2) == "unsupported_alac_bit_depth");
    assert(audio_alac::alac_diagnostic(3) == "invalid_channels_or_rate");
    assert(audio_alac::alac_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_alac::AlacCookie { frame_length: 0, bit_depth: 24, channels: 2, sample_rate: 96000 };
    let cov_r_1 = audio_alac::decode_apple(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = audio_alac::AlacCookie { frame_length: 4096, bit_depth: 24, channels: 0, sample_rate: 96000 };
    let cov_r_2 = audio_alac::decode_apple(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    print("E2E OK");
}
