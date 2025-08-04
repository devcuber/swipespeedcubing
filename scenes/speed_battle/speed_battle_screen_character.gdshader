shader_type canvas_item;

uniform float u_radius : hint_range(0.1, 1.0) = 0.5; // Radio del óvalo (0.5 = llena toda la textura)
uniform float u_blur_width : hint_range(0.0, 0.8) = 0.1; // Ancho del difuminado
uniform float u_roundness : hint_range(0.5, 2.0) = 1.0; // Controla la forma ovalada (1 = círculo)
uniform float u_center_y_offset : hint_range(-1.0, 1.0) = 0.0; // Desplazamiento vertical del centro

void fragment() {
    vec4 color = texture(TEXTURE, UV);
    
    // Coordenadas normalizadas al centro (-1 a 1), con desplazamiento vertical
    vec2 centered_uv = (UV - vec2(0.5, 0.5 + u_center_y_offset)) * 1.9;
    
    // Distancia elíptica (ajustada por roundness)
    float dist = length(centered_uv * vec2(0.8, u_roundness));
    
    // Suavizado progresivo cerca del borde
    float alpha = smoothstep(u_radius, u_radius - u_blur_width, dist);
    
    // Aplicar transparencia
    COLOR = vec4(color.rgb, color.a * alpha);
}