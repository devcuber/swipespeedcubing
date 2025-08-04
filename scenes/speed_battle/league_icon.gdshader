shader_type canvas_item;

uniform float radius : hint_range(0.0, 0.5) = 0.25; // Radio del círculo, con un rango de 0 a 0.5 y valor inicial de 0.25

void fragment() {
	// Obtener las coordenadas UV del píxel actual
	vec2 uv = UV;

	// Calcular el centro de la imagen en coordenadas UV
	vec2 center = vec2(0.5, 0.5);

	// Calcular la distancia entre el píxel actual y el centro
	float dist = distance(uv, center);

	// Si la distancia es mayor que el radio, hacer el píxel transparente
	if (dist > radius) {
		COLOR.a = 0.0; // Establecer el canal alfa (transparencia) a 0
	} else {
		// Si está dentro del radio, mantener el color original de la textura
		COLOR = texture(TEXTURE, UV);
	}
}