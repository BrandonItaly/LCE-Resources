#version 150

#moj_import <minecraft:fog.glsl>

in vec3 Position;
in vec4 Color;
in vec2 UV0;
in ivec2 UV2;

uniform sampler2D Sampler2;

uniform mat4 ModelViewMat;
uniform mat4 ProjMat;
uniform int FogShape;

out float vertexDistance;
out vec4 vertexColor;
out vec2 texCoord0;

#moj_import <minecraft:color_overrides.glsl>
#moj_import <minecraft:text_colors_utils.glsl>

void main() {
    vec4 textColor = vec4(replaceTextColor(Color.rgb), Color.a);
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    vertexDistance = fog_distance(Position, FogShape);
    vertexColor = textColor * texelFetch(Sampler2, UV2 / 16, 0);
    texCoord0 = UV0;
}