/**
 * BrightnessContrastFilter.pde
 * 亮度/对比度调整
 * brightness: [-1, 1]  对应 -100% 到 +100%
 * contrast:   [0, 2]   0=全灰，1=原样，2=两倍对比度
 */
class BrightnessContrastFilter extends Filter {
  float brightness; // -1..1
  float contrast;   // 0..2
  BrightnessContrastFilter(float brightness, float contrast) {
    super("亮度/对比度");
    this.brightness = brightness;
    this.contrast = contrast;
  }

  PImage apply(PImage src) {
    PImage out = createImage(src.width, src.height, RGB);
    src.loadPixels();
    out.loadPixels();
    // 将 brightness 变换为 -255..255；contrast 保持线性
    float b = brightness * 255.0;
    float c = contrast;

    for (int i = 0; i < src.pixels.length; i++) {
      color col = src.pixels[i];
      float r = red(col);
      float g = green(col);
      float bl = blue(col);

      // 先调亮度
      r = r + b;
      g = g + b;
      bl = bl + b;

      // 再调对比度：以 128 为中心缩放
      r = (r - 128) * c + 128;
      g = (g - 128) * c + 128;
      bl = (bl - 128) * c + 128;

      // 裁剪 0..255
      r = constrain(r, 0, 255);
      g = constrain(g, 0, 255);
      bl = constrain(bl, 0, 255);

      out.pixels[i] = color(r, g, bl);
    }
    out.updatePixels();
    return out;
  }
}
