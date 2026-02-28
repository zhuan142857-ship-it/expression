package d3d11_demo

generate_grid :: proc(cols, rows: int) -> ([]f32, []u32) {
        cell_w := 2.0 / f32(cols)
        cell_h := 2.0 / f32(rows)

        vertex_data := make([]f32, cols * rows * 4 * 2) // 每格4顶点，每顶点2个f32
        index_data  := make([]u32, cols * rows * 6)     // 每格6个索引

        vi := 0
        ii := 0

        for row in 0..<rows {
                for col in 0..<cols {

                // 4个顶点，每个直接写坐标
                vertex_data[vi] = -1 + f32(col) * cell_w;         vi+=1  // 左上 x
                vertex_data[vi] =  1 - f32(row) * cell_h;         vi+=1  // 左上 y

                vertex_data[vi] = -1 + f32(col+1) * cell_w;       vi+=1  // 右上 x
                vertex_data[vi] =  1 - f32(row) * cell_h;         vi+=1  // 右上 y

                vertex_data[vi] = -1 + f32(col) * cell_w;         vi+=1  // 左下 x
                vertex_data[vi] =  1 - f32(row+1) * cell_h;       vi+=1  // 左下 y

                vertex_data[vi] = -1 + f32(col+1) * cell_w;       vi+=1  // 右上 x
                vertex_data[vi] =  1 - f32(row+1) * cell_h;       vi+=1  // 右下 y

                // 6个索引
                base := u32(vi/2 - 4)
                index_data[ii]=base;   ii+=1
                index_data[ii]=base+1; ii+=1
                index_data[ii]=base+2; ii+=1
                index_data[ii]=base+1; ii+=1
                index_data[ii]=base+3; ii+=1
                index_data[ii]=base+2; ii+=1
        }
        }

        return vertex_data, index_data
}