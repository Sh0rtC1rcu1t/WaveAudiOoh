#include <metal_stdlib>
using namespace metal;

struct VertexIn { float2 position [[attribute(0)]]; float2 uv [[attribute(1)]]; };
struct VertexOut { float4 position [[position]]; float2 uv; };

vertex VertexOut seaglass_wave_vertex(VertexIn in [[stage_in]]) {
    VertexOut out;
    out.position = float4(in.position, 0.0, 1.0);
    out.uv = in.uv;
    return out;
}

fragment float4 seaglass_wave_fragment(VertexOut in [[stage_in]], constant float &time [[buffer(0)]]) {
    float shimmer = 0.5 + 0.5 * sin((in.uv.x * 18.0) + time * 2.0);
    float rim = smoothstep(0.0, 0.08, in.uv.y) * smoothstep(1.0, 0.92, in.uv.y);
    float3 aqua = float3(0.05, 0.85, 1.0);
    float3 glass = mix(float3(0.9, 1.0, 1.0), aqua, 0.55 + shimmer * 0.25);
    return float4(glass, 0.32 + rim * 0.42);
}
