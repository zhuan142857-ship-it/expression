package d3d11_demo

import "core:math/rand"

generate_colors :: proc(columns, rows: int) -> []f32 {
        colors := make([]f32, columns * rows * 3)
        for i in 0..<columns * rows {
                colors[i*3 + 0] = rand.float32()
                colors[i*3 + 1] = rand.float32()
                colors[i*3 + 2] = rand.float32()
        }
        return colors
}

generate_grid :: proc(rows,columns: int) -> ([]f32, []u32) {

        grid_colors := generate_colors(columns, rows)
        defer delete(grid_colors)

        vertex_data := make([]f32, columns * rows * 20)
        for i in 0..<rows {
        for j in 0..<columns {
                r := grid_colors[(i*columns+j)*3 + 0]
                g := grid_colors[(i*columns+j)*3 + 1]
                b := grid_colors[(i*columns+j)*3 + 2]
                base := (i*columns+j)*20
                vertex_data[base +  0] = -1 + f32(j)   * (2.0 / f32(columns))
                vertex_data[base +  1] =  1 - f32(i)   * (2.0 / f32(rows))
                vertex_data[base +  2] = r
                vertex_data[base +  3] = g
                vertex_data[base +  4] = b
                vertex_data[base +  5] = -1 + f32(j+1) * (2.0 / f32(columns))
                vertex_data[base +  6] =  1 - f32(i)   * (2.0 / f32(rows))
                vertex_data[base +  7] = r
                vertex_data[base +  8] = g
                vertex_data[base +  9] = b
                vertex_data[base + 10] = -1 + f32(j)   * (2.0 / f32(columns))
                vertex_data[base + 11] =  1 - f32(i+1) * (2.0 / f32(rows))
                vertex_data[base + 12] = r
                vertex_data[base + 13] = g
                vertex_data[base + 14] = b
                vertex_data[base + 15] = -1 + f32(j+1) * (2.0 / f32(columns))
                vertex_data[base + 16] =  1 - f32(i+1) * (2.0 / f32(rows))
                vertex_data[base + 17] = r
                vertex_data[base + 18] = g
                vertex_data[base + 19] = b
        }
}

index_data := make([]u32, columns * rows * 6)
for i in 0..<rows {
        for j in 0..<columns {
                base := u32((i*columns+j)*4)
                idx  := (i*columns+j)*6
                index_data[idx + 0] = base
                index_data[idx + 1] = base + 1
                index_data[idx + 2] = base + 2
                index_data[idx + 3] = base + 1
                index_data[idx + 4] = base + 3
                index_data[idx + 5] = base + 2
        }
}
        return vertex_data, index_data
}