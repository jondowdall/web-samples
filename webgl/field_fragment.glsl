
precision highp float;
varying highp vec2 vTextureCoord;
varying highp vec4 vColor;
varying highp vec3 vLighting;
uniform sampler2D uSampler;

#define PI 3.14159265359

const float wavelength = 0.1;
const float decay = 1.0;

float hue2rgb(float p, float q, float t) {
    if (t < 0.0) t = t + 1.0;
    if (t > 1.0) t = t - 1.0;
    if (t < 1.0 / 6.0) return p + (q - p) * 6.0 * t;
    if (t < 1.0 / 2.0) return q;
    if (t < 2.0 / 3.0) return p + (q - p) * (2.0 / 3.0 - t) * 6.0;
    return p;
}

vec3 hslToRgb(float h, float s, float l) {
    if (s == 0.0) {
        return vec3(l, l, l);
    } else {
        float q;
        if (l < 0.5) {
            q = l * (1.0 + s);
        } else {
            q = l + s - l * s;
        }
        float p = 2.0 * l - q;
        return vec3(hue2rgb(p, q, h + 1.0 / 3.0), hue2rgb(p, q, h), hue2rgb(p, q, h - 1.0 / 3.0));
    }
    return vec3(1.0, 0.0, 1.0);
}

vec3 radiated(vec2 position, vec2 element) {
    vec3 field = vec3(0.0, cos(element.x * 2.0 * PI / wavelength),
        sin(element.x * 2.0 * PI / wavelength)) / (0.5 * decay);
    float magnitude = length(field);
    float phase = atan(field.y, field.z) + PI;

    vec2 offset = position - element;
    vec3 direction = normalize(vec3(offset, 0.0));
    vec3 up = vec3(0.0, 0.0, 1.0);
    vec3 x = magnitude * cross(direction, up);
    float dist = length(offset);
    vec3 v = vec3(x.z * sin(phase + dist * 2.0 * PI / wavelength),
        cos(phase + dist * 2.0 * PI / wavelength),
        x.x * sin(phase + dist * 2.0 * PI / wavelength));
    return v / (dist * decay);
}

void main() {
    vec3 field = vec3(0.0, cos(vTextureCoord.x * 2.0 * PI / wavelength),
        sin(vTextureCoord.x * 2.0 * PI / wavelength)) / (vTextureCoord.x * decay);

    field = field + radiated(vTextureCoord, vec2(0.5, 0.5));
    field = field + radiated(vTextureCoord, vec2(0.5, 0.3));
    field = field + radiated(vTextureCoord, vec2(0.5, 0.7));

    vec3 colour = hslToRgb(length(field * 0.01), 0.9, 0.8);
    //vec3 colour = hslToRgb(vTextureCoord.x, 0.9, 0.8);

    //gl_FragColor = vec4(colour * vLighting, 1.0);
    gl_FragColor = vec4(colour, 1.0);
}