shader_type canvas_item;

uniform float alpha_fade_amount: hint_range(0.0, 1.0) = 0.1; // Cantidad de transparencia adicional en los bordes (normalizada)
uniform float edge_thickness: hint_range(0.0, 1.0) = 0.05; // Grosor de la región transparente en los bordes (normalizada)
uniform vec4 modulate_color: source_color = vec4(1.0, 1.0, 1.0, 1.0); // Color de modulación (blanco por defecto)

void fragment() {
	vec2 uv = UV;
	vec4 original_color = texture(TEXTURE, uv);
	vec4 final_color = original_color;

	// Calcular la distancia normalizada a los bordes (0.0 a 1.0)
	float dist_left = uv.x;
	float dist_right = 1.0 - uv.x;
	float dist_top = uv.y;
	float dist_bottom = 1.0 - uv.y;

	// Aplicar transparencia a los bordes
	if (dist_left < edge_thickness) {
		float alpha_factor = smoothstep(0.0, edge_thickness, dist_left);
		final_color.a *= (1.0 - alpha_fade_amount * (1.0 - alpha_factor));
	}
	if (dist_right < edge_thickness) {
		float alpha_factor = smoothstep(0.0, edge_thickness, dist_right);
		final_color.a *= (1.0 - alpha_fade_amount * (1.0 - alpha_factor));
	}
	if (dist_top < edge_thickness) {
		float alpha_factor = smoothstep(0.0, edge_thickness, dist_top);
		final_color.a *= (1.0 - alpha_fade_amount * (1.0 - alpha_factor));
	}
	if (dist_bottom < edge_thickness) {
		float alpha_factor = smoothstep(0.0, edge_thickness, dist_bottom);
		final_color.a *= (1.0 - alpha_fade_amount * (1.0 - alpha_factor));
	}

	// Aplicar el color de modulación
	final_color *= modulate_color;

	COLOR = final_color;
}