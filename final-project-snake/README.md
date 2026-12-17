# 期末项目：汇编贪吃蛇

## 内容
- 16 位 DOS 文本模式贪吃蛇，地图大小 **30×15**（由 `MAP_W` / `MAP_H` 常量指定）。
- 方向键/WASD 移动，P 暂停，R 重开，ESC 退出；吃食物加分并增长，撞墙/自身游戏结束。
- 直接写 B800 视频内存；BIOS INT 16H 键盘、INT 15H 延时、INT 1AH 随机种子。

## 文件
- `SNAKE.ASM` / `SNAKE.EXE` / `SNAKE.OBJ` / `SNAKE.LST`
- `项目报告.docx`：设计、数据结构、关键实现、源码、截图、测试
- `screenshots/`：初始地图、移动、暂停、结束、重开

## 编译与运行
```dos
masm snake.asm;
link snake.obj;
snake
```

## 修改地图大小
修改源码顶部 `MAP_W`、`MAP_H`，并按需调整 `START_X/START_Y/START_FOOD_X` 和标题文字。
