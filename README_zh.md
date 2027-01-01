# Iris Forma

[English](README.md)

Iris Forma 是一款几何无衬线字体，基于开源的 [Google Sans](https://github.com/googlefonts/googlesans)（上游 v14.000）派生开发。项目使用独立的 Roman / Italic UFO 源文件，在三个设计轴上构成可变字体，适用于通用品牌、UI 与正文排版。

当前版本仅保留 **拉丁、希腊、西里尔** 三种文字系统。

## 设计空间

| 轴 | 范围 | 默认值 | 说明 |
| --- | --- | --- | --- |
| `wght` | 400 – 700 | 400 | 字重（Regular / Medium / Bold） |
| `opsz` | 17 – 18 | 18 | 光学尺寸；17 为 "Text" 设计，18 为展示设计 |
| `GRAD` | -50 – 200 | 0 | 灰度补偿，仅可变字体支持 |

## 字符覆盖

- 拉丁、希腊、西里尔文字
- 常用数学符号/字符（58 个新增字形）：关系符、集合/逻辑运算符、箭头（↔ ↕ ⇐ ⇒ ⇔ ↦ ⇅ ⇌ ⇋）、上下标运算符、∠ ∇ ⊥ ∅ ∈ ∪ ∩ ⊂ ⊃ ∀ ∃ 等
- 化学符号支持：平衡箭头 ⇌ ⇋、上下标 + − = ( )、上标 n、Δ、·、≡、∙ 等

## 源码结构

```
sources/
  IrisForma.designspace          Roman 设计空间
  IrisForma-Italic.designspace   Italic 设计空间
  IrisForma-*.ufo                8 个 Roman master
  IrisForma-Italic-*.ufo         8 个 Italic master
  family.fea                     共享 OpenType 特性
  family_uprights.fea            Roman 入口（languagesystem、ss03、calt、kern）
  family_italics.fea             Italic 入口（locl、smcp、kern）
  config.yaml                    gftools builder 构建配置
  STAT.yaml                      STAT 表定义
scripts/                         构建与维护脚本（forma-*.py 等）
qa/                              Fontspector 自定义检查与字形集定义
docs/                            构建/维护/风格文档
metadata/                        Google Fonts 元数据
```

每个 master：Roman 保留 2,354 个字形，Italic 保留 2,325 个字形。

## 构建

依赖：Python 3.12、[uv](https://docs.astral.sh/uv/)、`make`（Windows 可用 Git Bash / WSL），首次安装依赖需要网络。

```sh
make setup    # 创建 .venv 并安装 requirements.txt
make build    # 构建可变字体
```

其他目标：

- `make all` — 构建可变字体 + 静态实例（`static`）+ Android 子集（`android`）+ Figma 版 VF（`figma`）
- `make test` — 使用 Fontspector 运行 Iris Forma QA
- `make clean` — 清理构建产物、`.venv`、缓存

Windows 无 `make` 时可用 `uv` 直接构建，完整命令见 [`docs/BUILD.md`](docs/BUILD.md)。

构建产物：

- `fonts/.intermediate/IrisForma[GRAD,opsz,wght].ttf` 及 Italic 中间 VF
- `fonts/variable/IrisForma[GRAD,opsz,wght].ttf` 及 `IrisForma-Italic[GRAD,opsz,wght].ttf`
- `fonts/static/`、`fonts/android/`、`fonts/figma/`（执行对应目标后）

## GitHub Actions

工作流位于 `.github/workflows/build.yml`：

- push 到 `main` 或提交 PR：自动构建可变字体并上传 artifact `iris-forma-variable`
- Actions 页面手动运行 `Build Iris Forma`：通过 `build-instances` 选项决定是否同时构建 static / Figma / Android
- 发布 Release：自动构建全部实例，打包 zip 并上传到 Release 资源

首次在本地成功编译后建议执行 `make update-glyphset-expectations` 刷新 `qa/definitions` 中的字形集期望文件（当前文件为按源重建的近似值）。

## 与 Google Sans 的差异

- 家族名与标识符全部改为 **Iris Forma**，vendor ID 为 `IRFM`，版本号重置为 1.000。
- 源码裁剪为拉丁、希腊、西里尔；移除了阿拉伯语、希伯来语、亚美尼亚语、格鲁吉亚语、埃塞俄比亚语以及印度系/东南亚系文字。
- 移除 Google logo 连字和 PUA 字形（`G.logo`、`o.logo` 等）。
- 构建配置、脚本、QA profile、元数据与文档同步更新；非构建必需的历史文档和 QA 大文件已归档。

## 许可与署名

Iris Forma 采用 SIL Open Font License 1.1 授权，无保留字体名称（No Reserved Font Names）。详见 [`OFL.txt`](OFL.txt) 与 [`NOTICE.md`](NOTICE.md)。

保留上游版权声明：

- Copyright 2025 The Google Sans Project Authors (github.com/googlefonts/googlesans)
- Copyright 2026 The Iris Forma Project Authors

上游作者与贡献者名单保留在 `AUTHORS.txt`、`CONTRIBUTORS.txt`；上游商标说明见 `docs/upstream/TRADEMARKS.txt`。

“Google”与“Google Sans”是 Google LLC 的商标。Iris Forma 为独立项目，与 Google 无关联，也不受 Google 赞助或认可。
