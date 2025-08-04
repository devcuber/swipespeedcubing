shader_type canvas_item;

uniform float border_size : hint_range(0.0, 0.5) = 0.1; // Tamaño de la zona del borde (relativo)
uniform float feather_factor : hint_range(0.01, 5.0) = 1.0; // Factor de suavizado (mayor valor = más gradual)

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	float alpha = color.a;

	// Calculamos la distancia al borde en ambas direcciones (x e y)
	float dist_left = UV.x;
	float dist_right = 1.0 - UV.x;
	float dist_top = UV.y;
	float dist_bottom = 1.0 - UV.y;

	// Encontramos la distancia mínima al borde
	float min_dist = min(min(dist_left, dist_right), min(dist_top, dist_bottom));

	// Creamos una máscara basada en la distancia al borde
	float border_mask = smoothstep(0.0, border_size, min_dist);

	// Aplicamos la transparencia basada en la máscara y el factor de suavizado
	alpha *= pow(border_mask, feather_factor);

	COLOR = vec4(color.rgb, alpha);
}