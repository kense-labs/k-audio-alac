namespace audio_alac;

import std;
import .internal.audio_alac_core;

struct AlacCookie {
    frame_length: i64 = 4096,
    bit_depth:    i64 = 16,
    channels:     i64 = 2,
    sample_rate:  i64 = 44100,
}

struct AlacFrameInfo {
    ok:              bool = false,
    rc:              i64  = 0,
    frame_pcm_bytes: i64  = 0,
}

inline fn alac_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_alac_frame_length"; }
    if rc == 2 { return "unsupported_alac_bit_depth"; }
    if rc == 3 { return "invalid_channels_or_rate"; }
    return "unknown_error";
}

inline fn decode_apple(req: AlacCookie&) -> AlacFrameInfo {
    if req.frame_length <= 0 || req.frame_length > 16384 {
        return AlacFrameInfo { ok: false, rc: 1, .. };
    }
    if !audio_alac_core::valid_alac_depth(req.bit_depth) {
        return AlacFrameInfo { ok: false, rc: 2, .. };
    }
    if req.channels < 1 || req.channels > 8 || req.sample_rate <= 0 {
        return AlacFrameInfo { ok: false, rc: 3, .. };
    }
    let bps = (req.bit_depth + 7) / 8;
    return AlacFrameInfo { ok: true, rc: 0, frame_pcm_bytes: req.frame_length * req.channels * bps };
}
