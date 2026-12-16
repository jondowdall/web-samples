#define PI 3.1415926538

attribute vec4 aVertexPosition;
attribute vec3 aVertexNormal;
attribute vec2 aTextureCoord;
attribute vec4 aVertexColour;

uniform mat4 uNormalMatrix;
uniform mat4 uModelViewMatrix;
uniform mat4 uProjectionMatrix;
uniform float uDelta;

varying highp vec4 vColor;
varying highp vec3 vLighting;
varying highp vec2 vTextureCoord;

void main() {
    float d = sqrt(aVertexPosition.x * aVertexPosition.x + aVertexPosition.z * aVertexPosition.z);
    float ax = aVertexPosition.x / d;
    float az = aVertexPosition.z / d;
    d = 1.0 / (2.0 * d * d + 1.0);
    gl_Position = aVertexPosition;
            //gl_Position.y = gl_Position.y + 0.3 * sin(uDelta + 20.0 * d) * d;
    gl_Position = uProjectionMatrix * uModelViewMatrix * gl_Position;
    vColor = vec4(1.0, 1.0, 1.0, 1.0);/*aVertexColour*/

    highp vec3 normal = aVertexNormal;

    highp vec3 ambientLight = vec3(0.3, 0.3, 0.3);
    highp vec3 directionalLightColor = vec3(0.9, 0.9, 0.9);
    highp vec3 directionalVector = normalize(vec3(0.5, 0.8, 0.75));

    normal.x = ax * sin(uDelta + 20.0 * d);
    normal.y = normal.y * cos(uDelta + 10.0 * d);
    normal.z = az * sin(uDelta + 20.0 * d);

    highp vec4 transformedNormal = uNormalMatrix * vec4(normal, 1.0);

    highp float directional = max(dot(transformedNormal.xyz, directionalVector), 0.0);
    vLighting = ambientLight + (directionalLightColor * directional);
    vTextureCoord = aTextureCoord;
}