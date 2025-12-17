/**
 * GrayFilter.pde
 * 灰度滤镜
 */
class GrayFilter extends Filter {
  GrayFilter() {
    super("灰度");
  }
  PImage apply(PImage src) {
    PImage out = src.copy();
    out.filter(GRAY);
    return out;
  }
}
