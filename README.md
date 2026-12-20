# NONO V5 内测版（30 秒上手指南）

老板只管用手机语音/文字/发图交代，电脑自动把事办完并把结果发回手机。

## 第 1 步：手机装 App
打开朋友发给你的 **TestFlight** 邀请链接，安装/更新 **NONO（5.0.0）**。

## 第 2 步：在你的 Mac 电脑粘一行命令
打开 Mac 的「终端（Terminal）」，复制粘贴下面这行命令并回车（支持 M 系列芯片与 Intel Mac）：

```bash
curl -fsSL https://raw.githubusercontent.com/Fbin2333/nono-v5/main/install.sh | bash
```

> 电脑上需已安装并登录至少一个本地 AI 工具（支持 Claude Code / Codex / Antigravity / Orca）。

## 第 3 步：手机扫一扫二维码
终端会自动开通外网安全隧道并打印一张二维码：
1. 打开手机 **NONO** App，点「**扫一扫二维码**」对准电脑终端；
2. 配对成功后，**在家连 Wi-Fi 或出门用 5G** 都能直接连你这台电脑！

## 常用命令
- `nono-v5 start`：启动电脑助手并显示配对二维码
- `nono-v5 qr`：重新显示配对二维码
- `nono-v5 status`：检查本地服务与外网隧道是否畅通
- `nono-v5 install`：设为 macOS 开机后台常驻（不用一直开着终端窗口）
- `nono-v5 uninstall`：取消开机后台常驻
