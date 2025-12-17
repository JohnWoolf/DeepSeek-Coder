/**
 * InvertFilter.pde
 * 反相滤镜
 */
class InvertFilter extends Filter {
  InvertFilter() {
    super("反相");
  }
  PImage apply(PImage src) {
    PImage out = src.copy();
    out.filter(INVERT);
    return out;
  }
}
