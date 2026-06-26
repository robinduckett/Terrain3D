// Copyright © 2023-2026 Cory Petkovsek, Roope Palmroos, and Contributors.

// Region map array declarations, selected by the material's `region_map_size` option.
// The declared array length MUST equal _region_map_size * _region_map_size and the size of
// the data uploaded in Terrain3DMaterial::_update_maps(). Only one block is kept when the
// shader is generated; the others are excluded (see _generate_shader_code).
//
// std140 pads each element to 16 bytes, so _region_map[N*N] + _region_locations[N*N] cost
// N*N * 16 * 2 bytes. iOS Safari WebGL2 guarantees only a 16 KB uniform block, so the 32x32
// default (1024 -> ~32 KB) fails there; 16x16 (256 -> ~8 KB) fits.

R"(

//INSERT: REGION_MAP_ARRAY_16
uniform int _region_map[16];
uniform vec2 _region_locations[16];

//INSERT: REGION_MAP_ARRAY_64
uniform int _region_map[64];
uniform vec2 _region_locations[64];

//INSERT: REGION_MAP_ARRAY_256
uniform int _region_map[256];
uniform vec2 _region_locations[256];

//INSERT: REGION_MAP_ARRAY_1024
uniform int _region_map[1024];
uniform vec2 _region_locations[1024];

)"
