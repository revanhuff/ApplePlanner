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
    float time,
    float3 colorA,
    float3 colorB,
    float3 colorC
) {
    float2 uv = position / size;
    float2 p = uv * 2.0 - 1.0;
    p.x *= size.x / size.y;
    p *= 0.75; // mod: slightly zoomed out

    float timeSlow = time * 0.27;

    // Recursive domain warping inspired by the example
    float2 r1 = float2(fbm(p + float2(0.021, 0.0) * timeSlow),
                      fbm(p + float2(0.0, 0.007) * timeSlow));
    float2 r2 = float2(fbm(p + float2(0.15, 0.0) * timeSlow + 6.7 * r1),
                      fbm(p + float2(0.12, 0.0) * timeSlow + 8.9 * r1));

    float field = fbm(p + r2);
    float brightness = 1.7 * pow(field, 2.05) + 0.02;
    brightness = clamp(brightness, 0.0, 1.0);

    // Color blend: use field for painterly streaks
    float3 aBoost = normalize(colorA) * length(colorA) * 1.08;
    float3 bBoost = normalize(colorB) * length(colorB) * 1.07;
    float3 cBoost = normalize(colorC) * length(colorC) * 1.35;

    // Replaced line:
    // float t = mix(tRaw, 1.0, 0.98 * pow(centerBias, 1.0));
    // with:
    float tRaw = brightness;
    float centerBias = brightness;
    float t = mix(tRaw, 1.0, 0.55 * pow(centerBias, 1.2)); // softer bias, more even

    float3 rgb;
    if (t < 0.15) {
        float blend = smoothstep(0.0, 0.15, t);
        rgb = mix(aBoost, bBoost, blend);
    } else if (t < 0.30) {
        float blend = smoothstep(0.15, 0.30, t);
        rgb = mix(bBoost, cBoost, blend);
    } else {
        rgb = cBoost;
    }
    rgb *= (0.8 + 0.4 * brightness);
    return half4(half(rgb.r), half(rgb.g), half(rgb.b), half(1.0));
}
