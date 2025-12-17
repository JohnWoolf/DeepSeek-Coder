/**
 * DropSupport.pde
 * 使用 AWT 的 DropTarget 实现文件拖拽，避免依赖第三方 Drop 库。
 */

import java.awt.dnd.DropTarget;
import java.awt.dnd.DropTargetAdapter;
import java.awt.dnd.DropTargetDropEvent;
import java.awt.dnd.DnDConstants;
import java.awt.datatransfer.DataFlavor;
import java.awt.datatransfer.Transferable;
import java.awt.Component;
import java.io.File;
import java.util.List;

// 与示例中使用的 DropEvent 接口保持一致
class DropEvent {
  private File file;
  DropEvent(File file) {
    this.file = file;
  }
  File file() {
    return file;
  }
}

interface DropEventListener {
  void onDrop(DropEvent event);
}

/**
 * FileDropHandler：绑定到给定的 AWT 组件上并将拖拽的首个文件回调给监听者。
 */
class FileDropHandler extends DropTargetAdapter {
  DropEventListener listener;

  FileDropHandler(Component target, DropEventListener listener) {
    this.listener = listener;
    if (target != null) {
      new DropTarget(target, DnDConstants.ACTION_COPY, this, true);
    } else {
      println("未找到可绑定的拖拽目标组件，拖拽将不可用。");
    }
  }

  @SuppressWarnings("unchecked")
  public void drop(DropTargetDropEvent dtde) {
    try {
      dtde.acceptDrop(DnDConstants.ACTION_COPY);
      Transferable t = dtde.getTransferable();
      if (t.isDataFlavorSupported(DataFlavor.javaFileListFlavor)) {
        List<File> files = (List<File>) t.getTransferData(DataFlavor.javaFileListFlavor);
        if (!files.isEmpty() && listener != null) {
          listener.onDrop(new DropEvent(files.get(0)));
        }
      }
    } catch (Exception e) {
      e.printStackTrace();
    } finally {
      dtde.dropComplete(true);
    }
  }
}
