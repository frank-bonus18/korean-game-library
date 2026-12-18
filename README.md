# 혐규오락실 游戏库 · 离线克隆版

作者：`aaffffffffff123-lang`　来源：https://aaffffffffff123-lang.github.io/arcade/

共 **28 款**作品，总计 57.3MB，已全部克隆为可离线运行的静态站点。

## 使用方法

1. 解压后双击根目录 `index.html`，得到带搜索框的游戏大厅。
2. 也可直接打开 `games/<目录名>/index.html` 单开某一款。
3. 想重新托管：把整个目录丢到任意静态服务器 / GitHub Pages / Nginx 即可，链接全部是相对路径。

## 作品清单

| # | 中文名 | 原名 | 目录 | 体积 |
|---|--------|------|------|------|
| 01 | 方块拼图 | 블록 퍼즐 | `games/block-puzzle/` | 2.4MB |
| 02 | 靠一靠 | 기대기 | `games/lean-on-me/` | 1.2MB |
| 03 | 惊险人塔 | 아슬아슬 인간 탑 쌓기 | `games/pull-together/` | 1.1MB |
| 04 | 拔除负能量 | 부정적인 생각 뽑기 | `games/plucking-negative-energy/` | 2.8MB |
| 05 | 生命之桥 | 생명의 다리 | `games/not-on-my-bridge/` | 1.1MB |
| 06 | 韩国创作人福利财团 | 한국창작인복지재단 | `games/kcwf/` | 2.0MB |
| 07 | 沉潜 | 침잠하기 | `games/deep-down/` | 518.9KB |
| 08 | 铁拳 | 鉄拳 | `games/ironfist/` | 4.7MB |
| 09 | 填满认同欲 | 인정욕구 채우기 | `games/egotrip/` | 2.9MB |
| 10 | 四柱道士 | 사주도사 | `games/sajudosa/` | 7.6MB |
| 11 | 自怜防御 | 자기연민 디펜스 | `games/self-pity-defense/` | 1.3MB |
| 12 | 蜘蛛人生 | 거미살이 | `games/spider/` | 2.7MB |
| 13 | 朋友哈扎德 | 친구하자드 | `games/friendhazard/` | 3.2MB |
| 14 | 思惟之房 | 사유의 방 | `games/room-of-thought/` | 944.4KB |
| 15 | 自尊实验室 | 에스팀랩 | `games/self-esteem-meter/` | 3.4MB |
| 16 | 人生的意义 | 삶의 의미 | `games/meaning-of-life/` | 234.7KB |
| 17 | 哭泣碗 | CRYING BOWL | `games/crying-bowl/` | 496.6KB |
| 18 | 养我 | 나 기르기 | `games/self-cultivation/` | 2.2MB |
| 19 | 初次接触 | FIRST CONTACTS | `games/kings-orbit/` | 1.3MB |
| 20 | 蟑螂 | 바퀴벌레 | `games/roach/` | 5.1MB |
| 21 | 骑师 | 자키 라이더 | `games/jockey-rider/` | 2.3MB |
| 22 | 鸽子游戏 | 비둘기 게임 | `games/pigeon/` | 915.9KB |
| 23 | 爱自己 | 스스로를 사랑하기 | `games/selflove/` | 144.1KB |
| 24 | 逃离我自己 | 나에게서 도망치기 | `games/split/` | 69.4KB |
| 25 | 夸夸鲸鱼 | 고래 칭찬하기 | `games/whale/` | 248.5KB |
| 26 | 蜈蚣不会走路 | 지네 못 걷기 | `games/jine/` | 4.2MB |
| 27 | 叉车训练院 | 지게차 연수원 | `games/forklift/` | 583.6KB |
| 28 | 深夜物流中心 3 层 | 심야물류센터 3층 | `games/floor3/` | 1.8MB |

## 目录结构

```
game-library/
├── index.html            # 离线游戏大厅（可搜索）
├── games-manifest.json   # 机器可读清单（id/中文名/原名/路径/体积/文件数）
├── README.md
└── games/
    ├── block-puzzle/
    ├── lean-on-me/
    └── …
```

## 说明

- 每个仓库都以 `--depth 1` 克隆后删除 `.git`，只保留可运行的发布文件。
- 站点内偶有 `og:image` 等指向原作者域名（`aaffffffffff123-lang.github.io`）的绝对地址，只影响分享卡片的预览图，不影响游戏本体运行。
- 部分作品会从 CDN 加载字体 / three.js 等依赖，首次打开需联网；如需完全断网可用，需把这些 CDN 资源一并本地化。
