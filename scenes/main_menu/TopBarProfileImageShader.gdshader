shader_type canvas_item;

uniform float radius : hint_range(0, 100) = 10; // Radio del redondeo, valor por defecto de 10
uniform float border_width : hint_range(0, 10) = 2.0; // Ancho del borde
uniform vec3 border_color : source_color = vec3(0.0, 1.0, 1.0); // Color del borde (cian)
uniform float smoothness : hint_range(0, 0.1) = 0.02;

void fragment() {
    // Obtener las coordenadas UV del fragmento
    vec2 uv = UV;
    
    // Centrar las coordenadas UV
    vec2 centered_uv = uv - vec2(0.5, 0.5);
    float dist = length(centered_uv);
    
    // Normalizar el radio y el ancho del borde
    float normalized_radius = radius / 100.0 * 0.5;
    float normalized_border_width = border_width / 100.0 * 0.5;
    
    // Calcular el alfa
    float alpha = 0.0;
    if (dist < normalized_radius) {
        alpha = 1.0;
    } else if (dist < normalized_radius + smoothness) {
        alpha = smoothstep(normalized_radius, normalized_radius + smoothness, dist);
    }
    
     // Calcular el color del borde
    vec4 border = vec4(border_color, 0.0);
     if (dist > normalized_radius - smoothness && dist < normalized_radius + normalized_border_width) {
        border.a = 1.0;
    }
    
    // Obtener el color de la textura
    vec4 tex_color = texture(TEXTURE, UV);
    
    // Combinar el color de la textura y el borde
    if (border.a > 0.0){
        COLOR = border;
    } else{
       COLOR = vec4(tex_color.rgb, tex_color.a * alpha);
    }
}
