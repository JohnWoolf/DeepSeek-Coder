import java.util.ArrayList;

/**
 * UI.pde
 * 非常简陋的 UI 系统：按钮 + 滑块
 */
class UI {
  ArrayList<Button> buttons = new ArrayList<Button>();
  Slider brightnessSlider;
  Slider contrastSlider;
  int panelX = width - 180;
  int panelY = 20;
  int panelW = 160;

  UI() {
    int y = panelY + 10;
    buttons.add(new Button(panelX, y, panelW, 30, "灰度", new Runnable() {
      public void run() {
        applyFilter(new GrayFilter());
      }
    })); 
    y += 40;

    buttons.add(new Button(panelX, y, panelW, 30, "反相", new Runnable() {
      public void run() {
        applyFilter(new InvertFilter());
      }
    })); 
    y += 40;

    buttons.add(new Button(panelX, y, panelW, 30, "模糊", new Runnable() {
      public void run() {
        applyFilter(new BlurFilter(3));
      }
    })); 
    y += 40;

    buttons.add(new Button(panelX, y, panelW, 30, "锐化", new Runnable() {
      public void run() {
        applyFilter(new SharpenFilter());
      }
    })); 
    y += 40;

    y += 10;
    textSize(12);
    buttons.add(new Button(panelX, y, panelW, 30, "重置为原图", new Runnable() {
      public void run() {
        resetToOriginal();
      }
    })); 
    y += 40;

    // 亮度/对比度滑块
    brightnessSlider = new Slider(panelX, y, panelW, 20, -1, 1, 0, "亮度"); 
    y += 40;
    contrastSlider   = new Slider(panelX, y, panelW, 20, 0, 2, 1, "对比度");
  }

  void reset() {
    brightnessSlider.value = 0;
    contrastSlider.value = 1;
  }

  void draw() {
    fill(50);
    noStroke();
    rect(panelX - 10, panelY - 10, panelW + 20, height - 40, 8);
    fill(230);
    textAlign(LEFT, CENTER);
    text("滤镜操作", panelX, panelY);

    // 绘制按钮
    for (Button b : buttons) {
      b.draw();
    }

    // 绘制滑块
    brightnessSlider.draw();
    contrastSlider.draw();
  }

  void mousePressed() {
    for (Button b : buttons) {
      b.mousePressed();
    }
    brightnessSlider.mousePressed();
    contrastSlider.mousePressed();
  }

  void mouseDragged() {
    if (brightnessSlider.updateIfDragging()) {
      onBrightnessContrastChanged(brightnessSlider.value, contrastSlider.value);
    }
    if (contrastSlider.updateIfDragging()) {
      onBrightnessContrastChanged(brightnessSlider.value, contrastSlider.value);
    }
  }

  void mouseReleased() {
    brightnessSlider.stopDragging();
    contrastSlider.stopDragging();
  }

  void resetToOriginal() {
    if (originalImg != null) {
      workingImg = originalImg.copy();
      statusText = "已重置为原图";
    }
  }
}

// 简单按钮类
class Button {
  int x, y, w, h;
  String label;
  Runnable onClick;
  boolean hover = false;

  Button(int x, int y, int w, int h, String label, Runnable onClick) {
    this.x = x; 
    this.y = y; 
    this.w = w; 
    this.h = h;
    this.label = label; 
    this.onClick = onClick;
  }

  void draw() {
    hover = isMouseInside();
    stroke(hover ? color(255, 180, 0) : color(120));
    fill(hover ? color(80) : color(60));
    rect(x, y, w, h, 6);
    fill(230);
    textAlign(CENTER, CENTER);
    text(label, x + w / 2, y + h / 2);
  }

  boolean isMouseInside() {
    return mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
  }

  void mousePressed() {
    if (isMouseInside() && onClick != null) {
      onClick.run();
    }
  }
}

// 简单水平滑块
class Slider {
  int x, y, w, h;
  float minVal, maxVal;
  float value;
  String label;
  boolean dragging = false;

  Slider(int x, int y, int w, int h, float minVal, float maxVal, float value, String label) {
    this.x = x; 
    this.y = y; 
    this.w = w; 
    this.h = h;
    this.minVal = minVal; 
    this.maxVal = maxVal; 
    this.value = value; 
    this.label = label;
  }

  void draw() {
    // 背景
    stroke(100);
    fill(70);
    rect(x, y, w, h, 6);

    // 当前值位置
    float t = map(value, minVal, maxVal, 0, w);
    fill(255, 180, 0);
    noStroke();
    rect(x + t - 5, y - 2, 10, h + 4, 4);

    // 文本
    fill(230);
    textAlign(LEFT, CENTER);
    text(label + ": " + nf(value, 1, 2), x, y - 12);
  }

  void mousePressed() {
    if (isMouseInside()) {
      dragging = true;
      updateValue();
    }
  }

  boolean isMouseInside() {
    return mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
  }

  boolean updateIfDragging() {
    if (dragging) {
      updateValue();
      return true;
    }
    return false;
  }

  void stopDragging() {
    dragging = false;
  }

  void updateValue() {
    float t = constrain(mouseX, x, x + w);
    value = map(t, x, x + w, minVal, maxVal);
  }
}
