/**
 * Filter.pde
 * 滤镜基类：所有滤镜继承自 Filter。
 */
abstract class Filter {
  String name;
  Filter(String name) {
    this.name = name;
  }
  String getName() {
    return name;
  }
  // 每个滤镜都需要实现 apply
  abstract PImage apply(PImage src);
}
