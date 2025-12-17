/**
 * SharpenFilter.pde
 * 锐化滤镜，使用卷积核
 */
class SharpenFilter extends Filter {
  SharpenFilter() {
    super("锐化");
  }
  PImage apply(PImage src) {
    // 经典锐化卷积核
    float[][] kernel = {
      { 0, -1,  0},
      {-1,  5, -1},
      { 0, -1,  0}
    };
    PImage out = src.copy();
    out.filter(new Kernel(kernel));
    return out;
  }
}

/**
 * Kernel 辅助类：包装 Processing 内置的卷积接口
 */
class Kernel implements PImageFilter {
  float[] matrix;
  int size;
  Kernel(float[][] k) {
    size = k.length; // 假设方阵
    matrix = new float[size * size];
    int idx = 0;
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        matrix[idx++] = k[y][x];
      }
    }
  }
  public void apply(PImage img) {
    img.filter(CONVOLVE, matrix, size);
  }
}

interface PImageFilter {
  void apply(PImage img);
}
