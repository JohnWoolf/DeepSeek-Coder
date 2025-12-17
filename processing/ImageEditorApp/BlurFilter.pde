/**
 * BlurFilter.pde
 * 模糊滤镜（简单 box blur）
 */
class BlurFilter extends Filter {
  float radius;
  BlurFilter(float radius) {
    super("模糊");
    this.radius = radius;
  }
  PImage apply(PImage src) {
    PImage out = src.copy();
    out.filter(BLUR, radius);
    return out;
  }
}
