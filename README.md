# 혐규오락실 · 游戏库整站克隆

原作者：`aaffffffffff123-lang`　原站：https://aaffffffffff123-lang.github.io/arcade/

把作者的游戏库主页 **arcade** 和库里全部 **28 款**游戏一起克隆下来，根目录 `index.html` 就是**原作者那套大厅页的原版**，没有重做任何界面。

## 和原站的差别（只有路径）

| 项目 | 原站 | 本仓库 |
|---|---|---|
| 大厅页 | 作者 arcade 仓库 | 原件，仅把 40 处 `https://aaffffffffff123-lang.github.io/...` 改为相对路径 |
| 游戏入口 | `https://.../block-puzzle/` | `games/block-puzzle/` |
| 游戏内「回游戏厅」 | 跳原站 arcade | `../../index.html`，回到本地大厅 |
| 赞助 / 作者主页外链 | 保留 | 保留（本来就是对外的） |

除此之外的 HTML、CSS、JS、字体、图标、音效都没改。

## 目录结构

```
/
├── index.html            # 原作者的 arcade 大厅页（改相对路径版）
├── messages.js           # 大厅多语言文案（原件）
├── game-i18n.js          # 大厅 i18n 引擎（原件）
├── assets/               # 大厅 og 图（原件）
├── creative-support/     # 大厅附带的创作支援页（原件）
├── games-manifest.json   # 机器可读清单（id / 中文名 / 原名 / 路径 / 体积 / 文件数）
└── games/
    ├── block-puzzle/     # 28 个游戏，各自一个独立目录
    ├── lean-on-me/
    └── …
```

## 怎么打开

**省事版**：什么都不用开，直接访问 https://frank-bonus18.github.io/korean-game-library/ ，效果和离线包完全一样。

**离线包三种打开方式：**

| 方式 | 操作 | 适合 |
|---|---|---|
| 一键脚本（推荐） | Windows 双击 `启动-Windows.bat`；macOS 双击 `启动-macOS.command`；Linux 运行 `./启动-Linux.sh` | 全部 28 款都能跑 |
| 命令行 | 在解压目录执行 `python3 -m http.server 8000`，浏览器打开 `http://localhost:8000` | 有 Python 的机器 |
| 直接双击 `index.html` | 大厅能看，但 **9 款会白屏**（见下方说明） | 只想快速看一眼 |

⚠️ 必须走 http 的原因：`deep-down`、`egotrip`、`friendhazard`、`ironfist`、`jine`、`roach`、`room-of-thought`、`self-pity-defense`、`split` 这 9 款用了 ES Module 或 `fetch` 加载资源，浏览器在 `file://` 协议下会直接拦掉（CORS），页面一片空白。用脚本起本地服务就正常。

手机端：iOS/Android 的浏览器没法直接打开本地 html 文件夹，离线包请用上面的线上地址代替，或装一个能起 HTTP 服务的 App。

## 作品清单（28 款）

| # | 目录 | 原名 | 中文名 |
|---|------|------|--------|
| 01 | `block-puzzle` | 블록 퍼즐 | 方块拼图 |
| 02 | `lean-on-me` | 기대기 | 靠一靠 |
| 03 | `pull-together` | 아슬아슬 인간 탑 쌓기 | 惊险人塔 |
| 04 | `plucking-negative-energy` | 부정적인 생각 뽑기 | 拔除负能量 |
| 05 | `not-on-my-bridge` | 생명의 다리 | 生命之桥 |
| 06 | `kcwf` | 한국창작인복지재단 | 韩国创作人福利财团 |
| 07 | `deep-down` | 침잠하기 | 沉潜 |
| 08 | `ironfist` | 鉄拳 | 铁拳 |
| 09 | `egotrip` | 인정욕구 채우기 | 填满认同欲 |
| 10 | `sajudosa` | 사주도사 | 四柱道士 |
| 11 | `self-pity-defense` | 자기연민 디펜스 | 自怜防御 |
| 12 | `spider` | 거미살이 | 蜘蛛人生 |
| 13 | `friendhazard` | 친구하자드 | 朋友哈扎德 |
| 14 | `room-of-thought` | 사유의 방 | 思惟之房 |
| 15 | `self-esteem-meter` | 에스팀랩 | 自尊实验室 |
| 16 | `meaning-of-life` | 삶의 의미 | 人生的意义 |
| 17 | `crying-bowl` | CRYING BOWL | 哭泣碗 |
| 18 | `self-cultivation` | 나 기르기 | 养我 |
| 19 | `kings-orbit` | FIRST CONTACTS | 初次接触 |
| 20 | `roach` | 바퀴벌레 | 蟑螂 |
| 21 | `jockey-rider` | 자키 라이더 | 骑师 |
| 22 | `pigeon` | 비둘기 게임 | 鸽子游戏 |
| 23 | `selflove` | 스스로를 사랑하기 | 爱自己 |
| 24 | `split` | 나에게서 도망치기 | 逃离我自己 |
| 25 | `whale` | 고래 칭찬하기 | 夸夸鲸鱼 |
| 26 | `jine` | 지네 못 걷기 | 蜈蚣不会走路 |
| 27 | `forklift` | 지게차 연수원 | 叉车训练院 |
| 28 | `floor3` | 심야물류센터 3층 | 深夜物流中心 3 层 |

## 说明

- 每个仓库都以 `--depth 1` 克隆后删除 `.git`，只保留发布文件（原件没有构建步骤）。
- 部分作品从 CDN 加载字体 / three.js / Pretendard，首次打开需联网；要完全断网可玩需另行本地化这些依赖。
- 游戏内偶有指向作者域名的 `og:image`、`og:url`，只影响分享 preview，不影响运行。