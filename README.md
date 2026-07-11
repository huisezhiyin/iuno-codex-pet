# 尤诺 / Iuno Codex Pet

一个适用于 Codex Desktop 的尤诺自定义动态宠物包。

![尤诺 Codex Pet 动画预览](preview.png)

## 安装

### macOS / Linux

克隆或下载本仓库后，在终端中进入仓库目录并运行：

```bash
./install.sh
```

如果脚本没有执行权限，可以运行：

```bash
sh install.sh
```

默认安装位置为 `~/.codex/pets/iuno/`。设置了 `CODEX_HOME` 时，会安装到 `$CODEX_HOME/pets/iuno/`。

### Windows

克隆或下载本仓库后，在 PowerShell 中进入仓库目录并运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

脚本会把宠物安装到：

```text
%CODEX_HOME%\pets\iuno\
```

未设置 `CODEX_HOME` 时，默认使用：

```text
%USERPROFILE%\.codex\pets\iuno\
```

安装完成后重启 Codex。

## 手动安装

也可以在 Codex 主目录下创建 `pets/iuno` 目录，并将以下两个文件复制进去：

```text
pet.json
spritesheet.webp
```

本宠物使用 Codex pet v2 格式，精灵图为 8 列 x 11 行。

## 说明

本仓库用于分享自定义 Codex 宠物和跨设备安装。角色及原始美术相关权利归其各自权利人所有。
