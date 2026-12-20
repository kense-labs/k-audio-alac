namespace audio_alac_core;

import std;

fn valid_alac_depth(d: i64) -> bool {
    return d == 16 || d == 20 || d == 24 || d == 32;
}
