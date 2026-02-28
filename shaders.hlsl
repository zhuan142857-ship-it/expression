struct vs_out {
    float4 position : SV_POSITION;
    float3 color : COLOR;
};

vs_out vertex_main(float2 position : position, float3 color : color) {
    vs_out output;
    output.position = float4(position, 0.0f, 1.0f);
    output.color = color;
    return output;
}

float4 pixel_main(vs_out input) : SV_TARGET {
    return float4(input.color, 1);
}