#include <CoreImage/CoreImage.h>

using namespace metal;

extern "C" float4 patternGallery(coreimage::destination dest) {
    float2 p = dest.coord();
    float tileSize = 180.0;
    float col = floor(p.x / tileSize);
    float row = floor(p.y / tileSize);
    float2 cell = p - float2(col, row) * tileSize;
    float2 uv = cell / 90.0 - float2(1.0, 1.0);
    float radius = length(uv);
    float angle = atan2(uv.y, uv.x);
    float id = col + 5.0 * (4.0 - row);
    float v = 0.0;

    if (id < 0.5) {
        v = sin(24.0 * radius + 5.0 * sin(6.0 * angle));
    } else if (id < 1.5) {
        v = sin(12.0 * angle + 20.0 * radius);
    } else if (id < 2.5) {
        v = sin(8.0 * angle + 14.0 * radius);
    } else if (id < 3.5) {
        v = sin(16.0 * radius + 6.0 * cos(5.0 * angle));
    } else if (id < 4.5) {
        v = sin(28.0 * radius + 3.0 * sin(10.0 * angle) + 2.0 * cos(4.0 * angle));
    } else if (id < 5.5) {
        v = sin(18.0 * uv.x) * sin(18.0 * uv.y);
    } else if (id < 6.5) {
        v = sin(16.0 * (uv.x + uv.y)) * sin(16.0 * (uv.x - uv.y));
    } else if (id < 7.5) {
        v = 0.5 * (sin(20.0 * uv.x + 5.0 * sin(10.0 * uv.y)) + sin(20.0 * uv.y + 5.0 * sin(10.0 * uv.x)));
    } else if (id < 8.5) {
        v = sin(22.0 * uv.y + 6.0 * sin(7.0 * uv.x));
    } else if (id < 9.5) {
        v = 0.5 * (sin(25.0 * length(uv - float2(0.35, 0.25))) + sin(24.0 * length(uv + float2(0.35, 0.25))));
    } else if (id < 10.5) {
        v = (sin(14.0 * uv.x) + sin(14.0 * (0.5 * uv.x + 0.866 * uv.y)) + sin(14.0 * (-0.5 * uv.x + 0.866 * uv.y))) / 3.0;
    } else if (id < 11.5) {
        v = sin(14.0 * (uv.x + 0.15 * sin(8.0 * uv.y))) * sin(14.0 * (uv.y + 0.15 * sin(8.0 * uv.x)));
    } else if (id < 12.5) {
        v = sin(26.0 * uv.x * uv.y + 7.0 * cos(9.0 * radius));
    } else if (id < 13.5) {
        v = sin(24.0 * (0.8 * uv.x + 0.6 * uv.y) + 4.0 * sin(8.0 * radius));
    } else if (id < 14.5) {
        v = sin(20.0 * angle + 5.0 * sin(8.0 * radius));
    } else if (id < 15.5) {
        v = sin(24.0 * uv.x + 3.0 * sin(10.0 * uv.y)) * cos(24.0 * uv.y + 3.0 * sin(10.0 * uv.x));
    } else if (id < 16.5) {
        v = sin(10.0 * angle) * cos(28.0 * radius);
    } else if (id < 17.5) {
        v = sin(10.0 * uv.x + 5.0 * sin(10.0 * uv.y + 2.0 * sin(8.0 * uv.x)));
    } else if (id < 18.5) {
        v = (sin(20.0 * length(uv - float2(0.0, 0.45))) + sin(20.0 * length(uv - float2(-0.4, -0.25))) + sin(20.0 * length(uv - float2(0.4, -0.25)))) / 3.0;
    } else if (id < 19.5) {
        v = sin(24.0 * (radius + 0.18 * sin(8.0 * angle)));
    } else if (id < 20.5) {
        v = sin(18.0 * (abs(uv.x) + abs(uv.y) + 0.2 * sin(6.0 * angle)));
    } else if (id < 21.5) {
        v = sin(20.0 * radius + 8.0 * cos(5.0 * angle));
    } else if (id < 22.5) {
        v = sin(8.0 * angle + 18.0 * radius) * cos(4.0 * angle);
    } else if (id < 23.5) {
        v = 0.65 * sin(10.0 * uv.x) * sin(10.0 * uv.y) + 0.35 * sin(19.0 * uv.x + 13.0 * uv.y);
    } else {
        v = sin(16.0 * angle + 10.0 * radius + 5.0 * sin(8.0 * angle - 6.0 * radius));
    }

    float tone = 0.5 + 0.5 * sin(v);
    float3 color = 0.5 + 0.5 * cos(6.28318 * (tone * 0.42 + float3(0.0, 0.33, 0.67)));
    float edge = min(min(cell.x, cell.y), min(tileSize - cell.x, tileSize - cell.y));
    if (edge < 2.0) {
        color = float3(0.02, 0.02, 0.03);
    }
    return float4(color, 1.0);
}
