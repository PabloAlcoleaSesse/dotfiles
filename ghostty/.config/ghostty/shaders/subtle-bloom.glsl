// Ghostty GLSL Shader: Subtle Bloom & CRT Softness
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 col = texture(iChannel0, uv);
    
    // Sample surrounding pixels for a soft bloom
    vec2 ps = 1.0 / iResolution.xy;
    vec4 bloom = vec4(0.0);
    bloom += texture(iChannel0, uv + vec2(-ps.x, 0.0)) * 0.15;
    bloom += texture(iChannel0, uv + vec2( ps.x, 0.0)) * 0.15;
    bloom += texture(iChannel0, uv + vec2(0.0, -ps.y)) * 0.15;
    bloom += texture(iChannel0, uv + vec2(0.0,  ps.y)) * 0.15;
    
    // Combine base with gentle glow
    fragColor = col + bloom * 0.4;
}
