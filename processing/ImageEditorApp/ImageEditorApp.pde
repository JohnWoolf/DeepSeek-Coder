/**
 * ImageEditorApp.pde
 * 一个简易的图像处理工具：
 * - 支持拖拽导入图片（无需额外库，使用 AWT DropTarget）
 * - 支持文件选择导入图片
 * - 提供灰度、反相、模糊、锐化、亮度/对比度调节等滤镜
 * - 展示类与继承的封装方式
 */

import java.awt.Component;
import java.io.File;
import processing.awt.PSurfaceAWT;

PImage originalImg;          // 原始图像
PImage workingImg;           // 当前编辑图像
FilterManager filterManager; // 管理滤镜的类
UI ui;                       // 简易 UI
FileDropHandler dropHandler; // 拖拽处理
String statusText = "请拖拽图片到窗口，或按 O 选择文件。";

void settings() {
  size(1000, 700);
}

void setup() {
  surface.setTitle("Processing 图像处理示例");
  filterManager = new FilterManager();
  ui = new UI();
  initFileDrop();
}

void draw() {
  background(30);
  drawImageArea();
  ui.draw();
  drawStatus();
}

// 初始化拖拽支持
void initFileDrop() {
  Component target = getSurfaceComponent();
  if (target != null) {
    dropHandler = new FileDropHandler(target, new DropEventListener() {
      public void onDrop(DropEvent event) {
        String filePath = event.file().getAbsolutePath();
        loadImageAndReset(filePath);
      }
    });
  } else {
    statusText = "当前环境不支持拖拽，仍可按 O 打开文件。";
  }
}

// 获取用于绑定 DropTarget 的 AWT 组件
Component getSurfaceComponent() {
  if (surface instanceof PSurfaceAWT) {
    PSurfaceAWT awtSurface = (PSurfaceAWT) surface;
    return (Component) awtSurface.getNative();
  }
  return null;
}

void drawImageArea() {
  // 左侧区域显示图片
  int pad = 20;
  int areaW = width - 200 - pad * 2;
  int areaH = height - pad * 2;
  stroke(70);
  noFill();
  rect(pad, pad, areaW, areaH);

  if (workingImg != null) {
    // 将图片缩放以适应显示区域
    float scale = min((float) areaW / workingImg.width, (float) areaH / workingImg.height);
    int imgW = int(workingImg.width * scale);
    int imgH = int(workingImg.height * scale);
    image(workingImg, pad + (areaW - imgW) / 2, pad + (areaH - imgH) / 2, imgW, imgH);
  } else {
    fill(200);
    textAlign(CENTER, CENTER);
    text("无图片。拖拽或按 O 选择。", pad + areaW / 2, pad + areaH / 2);
  }
}

void drawStatus() {
  fill(220);
  textAlign(LEFT, CENTER);
  text(statusText, 20, height - 15);
}

// 键盘事件：按 O 打开文件选择器；按 S 保存当前图片
void keyPressed() {
  if (key == 'o' || key == 'O') {
    selectInput("选择一张图片", "fileSelected");
  } else if (key == 's' || key == 'S') {
    if (workingImg != null) {
      String fname = "output_" + year() + nf(month(), 2) + nf(day(), 2) + "_" +
                     nf(hour(), 2) + nf(minute(), 2) + nf(second(), 2) + ".png";
      workingImg.save(fname);
      statusText = "已保存：" + fname;
    } else {
      statusText = "没有可保存的图片。";
    }
  }
}

// 拖拽文件处理（来自 FileDropHandler）
void dropEvent(DropEvent theDropEvent) {
  String filePath = theDropEvent.file().getAbsolutePath();
  loadImageAndReset(filePath);
}

// 文件选择回调
void fileSelected(File selection) {
  if (selection == null) {
    statusText = "未选择文件。";
  } else {
    loadImageAndReset(selection.getAbsolutePath());
  }
}

// 加载并重置滤镜
void loadImageAndReset(String path) {
  PImage img = loadImage(path);
  if (img == null) {
    statusText = "无法加载图片：" + path;
    return;
  }
  originalImg = img;
  workingImg = img.copy();
  filterManager.reset();
  ui.reset();
  statusText = "加载完成：" + path;
}

// 应用滤镜按钮（由 UI 调用）
void applyFilter(Filter f) {
  if (workingImg == null) {
    statusText = "请先导入图片。";
    return;
  }
  workingImg = filterManager.applyFilter(workingImg, f);
  statusText = "应用滤镜：" + f.getName();
}

// 亮度/对比度滑块变更（由 UI 调用）
void onBrightnessContrastChanged(float brightness, float contrast) {
  if (originalImg == null) return;
  workingImg = filterManager.applyBrightnessContrast(originalImg, brightness, contrast);
  statusText = "亮度/对比度调整 (" + nf(brightness, 1, 2) + ", " + nf(contrast, 1, 2) + ")";
}

// 将 Processing 的鼠标事件转发给 UI 控件
void mousePressed() {
  ui.mousePressed();
}

void mouseDragged() {
  ui.mouseDragged();
}

void mouseReleased() {
  ui.mouseReleased();
}
