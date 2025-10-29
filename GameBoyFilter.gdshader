shader_type canvas_item;

uniform vec4 color_1 : hint_color = vec4(0.784313725, 0.788235294, 0.262745098,1);
uniform vec4 color_2 : hint_color = vec4(0.490196078, 0.521568627, 0.152941176, 1);
uniform vec4 color_3 : hint_color = vec4(0, 0.415686275, 0, 1);
uniform vec4 color_4 : hint_color = vec4(0.015686275, 0.243137255, 0, 1);


uniform float offset = 0.5;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;



vec4 to_grayscale(vec4 pixcol)
{
	float average = (pixcol.r + pixcol.g + pixcol.b) / 3.0;
	return vec4(average, average, average, 1);
}


vec4 colorize(vec4 grayscale)
{

	if(grayscale.r > offset * 1.5)
		return vec4(color_1);

	if(grayscale.r > offset)
		return vec4(color_2);
	
	if(grayscale.r > offset * 0.5)
		return vec4(color_3);
	
	return vec4(color_4);
}


void fragment() 
{ 

	vec4 pixel_color = vec4(texture(screen_texture, SCREEN_UV)); 
	
	color = colorize(to_grayscale(pixel_color));
}