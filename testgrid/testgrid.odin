package d3d11_demo

import "core:fmt"
main :: proc() {
    verts, indices := generate_grid(2, 2)
    fmt.println("顶点:")

    for i := 0; i < len(verts); i += 2 {
        fmt.printf("  顶点%d: (%.2f, %.2f)\n", i/2, verts[i], verts[i+1])
    }
    fmt.println("索引:")
    for i := 0; i < len(indices); i += 6 {
        fmt.printf("  格子%d: %d %d %d | %d %d %d\n", i/6,
                indices[i], indices[i+1], indices[i+2],
                indices[i+3], indices[i+4], indices[i+5])
    }
}

