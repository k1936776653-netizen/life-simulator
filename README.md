# 万象人生模拟器

一个零依赖、可离线运行的多世界卡牌式人生模拟器。玩家输入姓名后，出身、身份、天赋、性格、梦想、初始属性与特殊时代均随机生成；通过向左或向右滑动事件卡牌作出选择，部分事件需要进行属性骰子判定。

## 已实现内容

- 5 个可玩世界：城市浮生、霓虹协议、山海问道、余烬纪元、斗罗诸世特别篇
- 80+ 个手工事件与关键人生节点
- 关键选择触发时代跃迁或跨世界改写
- 基于属性修正的 D12 骰子判定
- 随机身份模板、出身、天赋、性格、外貌与梦想
- 斗罗特别篇包含五个时代映射、随机武魂、随机身份、魂师、魂导、斗铠、星际与异界事件
- 鼠标拖动、触摸滑动、按钮与键盘方向键操作
- 自动保存、继续游戏、人生记录与文本导出
- 响应式电脑和手机界面，不依赖服务器或第三方库
- 部署产物同时提供 `index.html` 与可保存的 `standalone.html`

## 项目结构

```text
.
├── .github/workflows/deploy.yml
├── scripts/build-site.sh
├── src/
│   └── site.html.gz.b64.part00 ... part06
└── README.md
```

完整单文件页面经过 gzip 和 Base64 编码后拆分保存。这样既能在 GitHub 连接器限制下完整提交大文件，也能通过校验值保证部署产物与已测试版本完全一致。

## 本地构建

Linux、macOS 或 Git Bash：

```bash
bash scripts/build-site.sh
python -m http.server 8080 --directory _site
```

随后打开 `http://localhost:8080`。

构建脚本会：

1. 按文件名顺序合并 7 个源码分片。
2. Base64 解码并解压 gzip。
3. 生成 `_site/index.html` 和 `_site/standalone.html`。
4. 校验 SHA-256：`026bb94e774aa4c6a8f0140efbaed1364d01349524f2bcd360c6f19fb4b3b96d`。

## GitHub Pages

仓库包含 GitHub Actions 部署工作流。合并到 `main` 后，它会自动构建并发布页面。

如果第一次部署提示 Pages 尚未启用，请进入：

```text
Settings → Pages → Build and deployment → Source → GitHub Actions
```

站点地址：

```text
https://k1936776653-netizen.github.io/life-simulator/
```

## 内容与版权说明

“斗罗诸世”是非官方同人玩法原型，使用原创事件文案与替代人生分支，仅对不同作品时代背景进行概括性映射，不包含小说原文、大段对白或官方美术素材。本项目与原作者、出版社及相关版权方无隶属或授权关系。

## 后续扩展方向

- 将每个世界的事件拆分为独立数据文件
- 增加成就、图鉴、多周目天赋继承与云存档
- 增加更多职业、关系、长期任务链和终局
- 为各世界制作原创插画与音效
- 增加可视化事件编辑器
