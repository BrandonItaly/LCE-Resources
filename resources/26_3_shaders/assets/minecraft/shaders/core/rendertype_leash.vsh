#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in ivec2 UV2;

uniform sampler2D Sampler2;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) flat out vec4 vertexColor;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    const vec3 lightRed = vec3(195.0, 33.0, 29.0) / 255.0; // #C3211D
    const vec3 darkRed = vec3(113.0, 13.0, 11.0) / 255.0;  // #710D0B
    // Vanilla alternates red values of 0.35 and 0.50 before lighting.
    vec3 ropeColor = Color.r < 0.425 ? darkRed : lightRed;
    vertexColor = vec4(ropeColor, Color.a) * ColorModulator * sample_lightmap(Sampler2, UV2);
}
