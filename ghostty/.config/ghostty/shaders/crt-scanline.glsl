// Ghostty GLSL Shader: Subtle Cyber Scanline & Vignette
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 col = texture(iChannel0, uv);
    
    // Very subtle horizontal scanlines
    float scanline = sin(uv.y * iResolution.y * 1.5) * 0.04;
    col.rgb -= scanline;
    
    // Subtle edge vignette
    float vignette = uv.x * uv.y * (1.0 - uv.x) * (1.0 - uv.y);
    vignette = clamp(pow(16.0 * vignette, 0.15), 0.0, 1.0);
    col.rgb *= vignette;
    
    fragColor = col;
}
