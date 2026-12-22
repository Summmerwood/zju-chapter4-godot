# 黔北办学·第四章 Godot 游戏原型

这是根据《第四章事件脚本｜引擎排版稿 v2》制作的 2D 叙事游戏原型。玩家调查一台压气机经历西迁与回杭的线索，并为它制作展品题签。场景使用历史意象插画，物件和人物使用 Godot 绘制的示意图。

## 启动

1. 用 Godot 4.7 打开本目录的 `project.godot`。
2. 按 F5 运行项目。主场景是 `scenes/Main.tscn`。
3. 选择“开始章节”，在迁黔地图点亮遵义和湄潭，再进入 1944 年参观和 1946 年委托。

继续开发时，可以对照[第四章事件脚本 v2](<第四章_事件脚本_引擎版(1).md>)查看各场景的对白、线索和验收条件。[第四章详细剧本](<第四章_详细剧本(1).md>)是早期场次草稿。

## 操作

- 从主线地图进入图书馆、实验室或送别处。鼠标在场景里移动时，角色会跟随。指向物件稍作停留即可查看，移出场景会停止跟随。也可用方向键或 WASD 移动，靠近后按 E 调查。
- 在图书馆翻到借阅卡背面，记下记号，再去书架选对应的讲义。找到的讲义会放到借阅桌上并记进调查簿。三位向导可以追问，送别处的欢送与致谢记录也可分别展开。
- 调查压气机后，点击图块旋转 90°，把示意图上的起点和终点接通，取得第一张器材记录。收齐三张证据卡后，把它们放入题签槽位，或翻卡查看史料摘录。
- 在送别处读完四张日期卡后，拖动或依次点击两张事件卡交换位置，按发生顺序排好并校对。需要时可以翻开日期摘记。
- 完成题签和时间线后，将师生、压气机和校产归到“回杭”或“留当地使用”。证据链和去向分类都支持拖放或先点卡片、再点槽位。
- 进入杭州展台后选题名，把题签拖上展台或依次点选题签和题签槽，再回答三道回顾题。

## 项目结构

- `scripts/main.gd` 管理章节流程、调查进度和小游戏解锁。
- `scripts/chapter_investigations.gd` 存放三处场景的调查文案和史料标签。
- `scripts/investigation_room.gd` 负责绘制调查场景、处理移动和热点。
- `scripts/card_puzzle.gd` 提供两段谜题共用的拖放和点选界面。
- `scripts/journey_map.gd` 提供序幕和主线地图。`scripts/diagram_puzzle.gd`、`scripts/timeline_puzzle.gd` 和 `scripts/exhibit_stage.gd` 分别负责接线、时间线和题签布展。

## 场景插画

以下插画由内置 ImageGen 生成，用于表现剧情中的场所氛围。

- [迁黔与主线地图](assets/chapter_map.jpg)
- [湄潭文庙图书馆](assets/library.jpg)
- [遵义洗马滩实验室](assets/lab.jpg)
- [遵义送别处](assets/farewell.jpg)
- [杭州展台](assets/hangzhou_exhibit.jpg)

<details>
<summary>生成提示词</summary>

**迁黔与主线地图**

Historical 2D narrative adventure game environment, original hand-painted ink and gouache on warm aging paper, wide 16:9 landscape. An oblique illustrated geographical sketch of southern China: hazy mountain folds and rivers, small 1940s tiled-roof university buildings in the hilly left quarter and distant low river plain in the right quarter. A quiet editorial field at center for interactive markers and a narrow dark warm vignette at the edges. A restrained palette of misty sage, sepia, worn paper, muted terracotta and pale ochre. Refined layered textures, understated print grain, convincing topography, soft cloudy daylight. Paint full bleed. The illustration is a background for a schematic historical map in a game. Do not draw routes, boundaries, labels, emblems, symbols, pins, typography, dates, frames, lettering, or UI.

**湄潭文庙图书馆**

Historical adventure game environment plate, original widescreen hand-painted gouache and ink in warm archival colors, subtle paper grain, finely layered realistic architectural texture. An atmospheric 1940s rural Guizhou Confucian temple great-hall repurposed for a student library. Dark red-brown timber beams, shadowed high columns, filtered daylight through old wooden lattice, shelving discreetly along the back wall. Keep the space in the middle and lower third open and darker, for separately drawn clickable objects and a small game character. Eye-level wide fixed camera, full bleed, visual reconstruction. No people, modern fixtures, text, inscriptions, labels, iconography or UI.

**遵义洗马滩实验室**

Historical adventure game environment plate, original wide hand-painted gouache and ink, archival paper grain, quiet muted olive pine and warm brass, realistic architectural texture. Modest 1940s makeshift university engineering laboratory near Zunyi, Guizhou. Wide shot from the front. High plaster walls, aged wooden casement windows, sturdy posts, distant benches and indirect afternoon light. Keep a clean middle foreground and open darker floor for separately drawn game props and a little player character. Full-bleed and period atmospheric reconstruction, no people, no large machine in foreground, no modern instruments, lettering, diagram, text, labels or UI.

**遵义送别处**

Historical adventure game environment plate, original wide hand-painted gouache and ink with gentle archival paper grain, warm tranquil grey sage and amber. A quiet tiled-roof university courtyard at dawn in 1946 Zunyi, Guizhou, with misty ridgelines and distant buildings in the top half, weathered courtyard railings and cool shadows, soft light. Leave the middle foreground clear for separately drawn noticeboard, date plaques, crate and player sprites. Straight-on fixed game camera, wide full bleed, crafted atmospheric period reconstruction. No people, close foreground objects, lettering, graphics, seals, interface, words or numbers.

**杭州展台**

Original historical narrative game environment art, wide 16:9 hand-painted cinematic ink and gouache with refined museum illustration details. Quiet Zhejiang University heritage exhibition gallery, dramatically spotlit brass, dark green cast iron and aged ivory wall, on the LEFT show a dignified early 20th century educational air compressor exhibit constructed from a ribbed steel cylinder, flywheel and copper pipe, mounted on an old wood laboratory table. The RIGHT has dim plain warm wall and subtle unoccupied negative space which will be overlaid with a separate playable label UI. Chest-height eye-level framing. Moody warm light, rich muted pine and brass, varied texture, soft paper grain, original illustration, full bleed. This is an artistic impression, not an archival photo. No labels, text, inscriptions, numbers, seals, people, layout panels, typography, graphics or UI.

</details>
