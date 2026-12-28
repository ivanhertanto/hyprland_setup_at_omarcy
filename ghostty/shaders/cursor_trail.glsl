// Jejak kursor untuk Ghostty, mirip `cursor_trail` di Kitty.
// Ubah angka di bawah, lalu muat ulang config (Ctrl + Shift + ,).

const float DURATION = 0.25;  // lama jejak dalam detik, makin besar makin lama
const float OPACITY = 0.7;    // kepekatan jejak, 0.0 sampai 1.0
const float THRESHOLD = 2.0;  // jarak minimum (dalam lebar sel) agar jejak muncul,
                              // supaya mengetik biasa tidak meninggalkan jejak

// Pusat kursor. Ghostty memberi sudut kiri atas (xy) dan ukuran (zw).
vec2 cursorCenter(vec4 c) {
    return c.xy + vec2(c.z, -c.w) * 0.5;
}

// Kepekatan jejak di titik p, untuk kotak yang digeser dari `tail` ke `head`.
// 0.0 di luar jejak, naik ke 1.0 di dekat kursor sekarang.
float sweptBox(vec2 p, vec2 tail, vec2 head, vec2 halfSize) {
    vec2 d = head - tail;
    d += vec2(lessThan(abs(d), vec2(0.001))) * 0.001;  // hindari bagi nol
    vec2 a = (p - tail - halfSize) / d;
    vec2 b = (p - tail + halfSize) / d;
    vec2 lo = min(a, b);
    vec2 hi = max(a, b);
    float enter = max(max(lo.x, lo.y), 0.0);
    float leave = min(min(hi.x, hi.y), 1.0);
    return enter <= leave ? mix(0.25, 1.0, leave) : 0.0;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    fragColor = texture(iChannel0, fragCoord / iResolution.xy);

    float t = (iTime - iTimeCursorChange) / DURATION;
    if (t < 0.0 || t >= 1.0 || iFocus == 0) return;
    if (iCurrentCursor.z <= 0.0 || iPreviousCursor.z <= 0.0) return;

    vec2 head = cursorCenter(iCurrentCursor);
    vec2 start = cursorCenter(iPreviousCursor);
    float cell = max(iCurrentCursor.w * 0.5, 1.0);
    if (distance(head, start) < THRESHOLD * cell) return;

    // Jangan menutupi kursor itu sendiri beserta huruf di bawahnya.
    vec2 halfSize = iCurrentCursor.zw * 0.5;
    if (all(lessThan(abs(fragCoord - head), halfSize))) return;

    // Ekor mengejar kursor: cepat di awal, melambat di akhir.
    vec2 tail = mix(start, head, 1.0 - pow(1.0 - t, 3.0));

    // Empat sampel per piksel supaya tepi miring tetap halus.
    float cover = 0.0;
    for (int i = 0; i < 4; i++) {
        vec2 offset = vec2(float(i % 2), float(i / 2)) * 0.5 - 0.25;
        cover += sweptBox(fragCoord + offset, tail, head, halfSize);
    }
    cover *= 0.25 * OPACITY * (1.0 - t * t);

    fragColor = mix(fragColor, vec4(iCurrentCursorColor.rgb, 1.0), cover);
}
