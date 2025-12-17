/**
 * FilterManager.pde
 * 管理当前滤镜的应用与组合。
 */
class FilterManager {
  FilterManager() {}

  // 应用单个滤镜到当前工作图像
  PImage applyFilter(PImage src, Filter f) {
    return f.apply(src);
  }

  // 相对原图应用亮度/对比度（避免多次叠加误差）
  PImage applyBrightnessContrast(PImage base, float brightness, float contrast) {
    return new BrightnessContrastFilter(brightness, contrast).apply(base);
  }

  void reset() {
    // 当前示例无需状态，保留接口
  }
}
