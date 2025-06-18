//
//  Warp.metal
//  MetalShaders
//
//  Created by Evan Huff on 6/18/25.
//

#include <metal_stdlib>
using namespace metal;

constant float2x2 warpMatrix = float2x2(0.80, 0.60, -0.60, 0.80);

float hash(float2 p) {
    p = float2(dot(p, float2(127.1, 311.7)), dot(p, float2(269.5, 183.3)));
    return fract(sin(p.x + p.y) * 43758.5453123);
}

float noise(float2 p) {
    float2 i = floor(p);
    float2 f = fract(p);
    float a = hash(i);
    float b = hash(i + float2(1.0, 0.0));
    float c = hash(i + float2(0.0, 1.0));
    float d = hash(i + float2(1.0, 1.0));
    float2 u = f * f * (3.0 - 2.0 * f);
    return mix(a, b, u.x) + (c - a) * u.y * (1.0 - u.x) + (d - b) * u.x * u.y;
}

float fbm(float2 p) {
    float value = 0.0;
    float amplitude = 0.5;
    float norm = 0.0;
    for (int i = 0; i < 5; ++i) {
        float n = noise(p);
        // Alternate between standard and signed noise for more variety
        float t = (i % 2 == 0) ? n : (n * 2.0 - 1.0);
        value += amplitude * t;
        norm += amplitude;
        // Apply rotation/scaling after each octave
        p = (warpMatrix * p) * (2.0 + 0.01 * i);
        amplitude *= 0.5;
    }
    return value / norm;
}

float2 fbm2(float2 p) {
    return float2(fbm(p + float2(1.0, 0.0)), fbm(p + float2(0.0, 7.2)));
}

[[ stitchable ]]
half4 fbmWarpingShader(
    float2 position,
    half4 color,
    float2 size,
    float time
) {
    float2 uv = position / size;

    float2 q = uv * 2.0 - 1.0; // center and scale domain
    q += 0.11 * sin(float2(0.13, 0.11) * time + length(q) * 6.0); // moderate ripple
    q *= 0.6 + 0.25 * cos(0.04 * time); // moderate scale variation
    float2 o = 0.5 + 0.5 * fbm2(q);
    o += 0.05 * sin(float2(0.11, 0.13) * time * length(o)); // moderate secondary swirl
    float2 n = fbm2(4.0 * o); // lowered frequency for softer features
    float2 p2 = q + 1.8 * n + 1.0; // reduced final warping
    float f = 0.5 + 0.5 * fbm(1.0 * p2); // lower frequency final fbm
    f = mix(f, pow(f, 3.0) * 2.5, f * abs(n.x));
    f *= 1.0 - 0.2 * pow(0.5 + 0.5 * sin(4.0 * p2.x) * sin(4.0 * p2.y), 4.0); // softened final mask

    float3 colorA = float3(0.93, 0.97, 1.00);
    float3 colorB = float3(0.35, 0.52, 0.77);
    float bias = clamp(pow(f, 1.3) * 0.85 + 0.07, 0.0, 1.0);
    float3 rgb = mix(colorA, colorB, bias);
    return half4(half(rgb.r), half(rgb.g), half(rgb.b), half(1.0));
}
