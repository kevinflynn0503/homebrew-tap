# Align Homebrew Tap

Official Homebrew Cask tap for [Align](https://github.com/kevinflynn0503/align).

Run parallel CLI coding agents in local Git worktrees.

Apple Silicon (`arm64`) on macOS 12.0+ only.

No Intel Mac, Linux, or Windows build yet.

## Install

Install `Align.app` (`v0.1.1`, `155.99 MiB`) in one command.

```bash
brew install --cask kevinflynn0503/tap/align
```

Or tap once and install by short name.

```bash
brew tap kevinflynn0503/tap
brew install --cask align
```

Upgrade from terminal or inside **Settings -> About & updates**.

```bash
brew upgrade --cask kevinflynn0503/tap/align
```

Check Apple Developer ID signing and notarization locally.

```bash
spctl -a -vvv -t install /Applications/Align.app
xcrun stapler validate /Applications/Align.app
```

Uninstall the app binary, or add `--zap` to wipe local state.

```bash
# Remove /Applications/Align.app only
brew uninstall --cask align

# Also remove ~/Library/Application Support/Align and ~/.align
brew uninstall --cask --zap align
```

| Field | Verified Value (`v0.1.1`) |
| --- | --- |
| Source Repository | [github.com/kevinflynn0503/align](https://github.com/kevinflynn0503/align) |
| Release Asset | [`Align-mac-arm64.dmg`](https://github.com/kevinflynn0503/align/releases/download/v0.1.1/Align-mac-arm64.dmg) (`163,565,433` bytes / `155.99 MiB`) |
| SHA-256 | `aba968411ec400a77d15c3ed4f51c812d27db54156c045b94e38ff5d0bde44be` |
| Bundle ID | `com.align.desktop` (`LSMinimumSystemVersion: 12.0`, `arm64`) |
| Preserved Paths | `<repo>/.work/**`, `~/.claude/**`, `~/.codex/**` (never deleted by `--zap`) |
| Website & Docs | [align-site.pages.dev](https://align-site.pages.dev/) · [Docs](https://align-site.pages.dev/docs/en/) |

## 中文安装说明

这是 [Align](https://github.com/kevinflynn0503/align) 的官方 Homebrew Cask 软件源。

习惯留在终端里的开发者可以用一行命令装好苹果公证版桌面端。

说实话，平时只改单个文件直接开原生终端最快。

只有在同一仓库并行跑两三个本机 CLI 怕改串目录时，再装 `Align` 接管独立 Git worktree 与候选 Diff 审查。

当前安装包**仅支持 Apple 芯片（`arm64`）且系统为 macOS 12.0 Monterey 及以上的 Mac**。

暂不提供 Intel Mac、Windows 与 Linux 桌面安装包。

在终端执行一行命令，即可把苹果公证版 `Align.app`（`v0.1.1`，约 `155.99 MiB`）装入 `/Applications`。

```bash
brew install --cask kevinflynn0503/tap/align
```

后续升级可在应用内点 **设置 -> 关于与更新**。

你也可以直接在终端运行升级命令。

```bash
brew upgrade --cask kevinflynn0503/tap/align
```

装好后可随时在本地核验 Apple Developer ID 签名与公证票据。

```bash
spctl -a -vvv -t install /Applications/Align.app
xcrun stapler validate /Applications/Align.app
```

普通卸载只移除 `/Applications/Align.app`。

不过加上 `--zap` 会一并清理 `~/Library/Application Support/Align` 与 `~/.align` 本机状态。它绝不会碰你业务仓库里的 `.work/` 任务树，也不会改动 `~/.claude` 与 `~/.codex` 全局配置。

```bash
# 仅移除应用程序本体
brew uninstall --cask align

# 彻底清理应用缓存、偏好设置与 ~/.align 本地服务状态
brew uninstall --cask --zap align
```

遇到安装或签名校验问题，请直接到主仓库 [Issues](https://github.com/kevinflynn0503/align/issues) 反馈，或查阅 [中文文档](https://align-site.pages.dev/docs/)。
