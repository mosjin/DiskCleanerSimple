# DiskCleaner

DiskCleaner 是 Windows 磁盘清理与重复文件管理工具，提供垃圾清理、重复文件删除与归集、软件搬家和软件还家。Windows 版持续维护；Android 版保留为免费存档版，暂停维护。

当前 Windows 版本：**v0.0.7-abx**。

官网：[dc.jinlab.com](https://dc.jinlab.com/)

<img src="docs/screenshot.png" width="600" alt="DiskCleaner 界面截图" />

## 功能特点

- **垃圾清理**：数百个内置目标，覆盖系统临时文件、浏览器、包管理器、IDE、通信软件、GPU 着色器和 AI 模型缓存；支持外置 `custom_targets.json`
- **安全分级**：Safe 默认勾选，Review 需手动确认；系统和已注册安装根目录受保护
- **极速索引**：优先使用 Everything；不可用时回退到并行文件系统遍历
- **重复文件**：BLAKE3 渐进式检测，删除前全文校验；支持保留最新/最早、保留份数、按盘符保留和集中到一个盘
- **软件搬家与还家**：robocopy 复制与校验、NTFS junction 和 manifest 记录；支持独立记录页与恢复流程
- **免费功能**：垃圾清理、重复文件查找、保留 1 份副本的重复文件删除、软件搬家和软件还家持续免费
- **会员功能**：¥3.99 终身授权最多绑定两台电脑，解锁独立归集、「复制并删除原件」和每组保留 2 份副本
- **邀请奖励**：第 1/2/3 位有效邀请分别奖励 1/2/3 年，累计最长 6 年；终身授权保持终身
- **设置中心**：会员、邀请、关于、联系与支持、下载链接分区展示
- **中英界面**：支持运行时切换

## 下载与使用

1. 下载最新 [Release](https://github.com/mosjin/DiskCleanerSimple/releases) 中的 `DiskCleaner-portable-v0.0.7-abx.zip`。
2. 解压后建议右键 `Start.bat` →「以管理员身份运行」。启动器和直接运行 `DiskCleaner.exe` 都会自动请求管理员权限；两种入口均会启动捆绑的 Everything。
3. 进入「清理」「重复文件」「软件搬家」或「软件还家」页操作。

也可直接双击 `DiskCleaner.exe`。Everything 未运行时会回退到文件系统扫描，速度通常较慢。

便携包已包含 `Everything.exe`、`Everything64.dll`、语言文件和便携配置，无需另行安装 Everything。

## 会员购买与激活

1. 打开「设置 → 会员」。
2. 输入邮箱，获取并填写验证码。
3. 点击「购买终身授权」，进入 Stripe 收银台。
4. 支付完成后收到授权邮件，回到客户端激活本机。

会员授权最多绑定两台电脑；激活后可离线验签。清理、重复文件查找、保留 1 份副本的删除、软件搬家和还家持续免费；独立归集、「复制并删除原件」和每组保留 2 份副本需要会员授权。

## 软件搬家与还家

搬家流程为：预检 → 复制 → 同语义校验 → junction 切换 → 旧源安全清理 → 写入 manifest。

- 搬家前关闭目标软件；预检会检查进程和已加载 DLL 的真实路径。
- 已识别输入法、系统关键路径、纯链接空壳和不安全嵌套目录会被排除或拒绝。
- 旧源只按已校验目标映射清理，不使用 `/MIR` 清理未知目录。
- 「软件还家」页可查看记录并执行恢复。
- 还家复制出现异常退出码时，先校验副本完整性：完整则明确显示还家成功；不完整则恢复原路径联接并保留待恢复副本，避免误报成功或丢失数据。

## 重复文件：查找、删除、归集

1. **查找重复**：大小分组、头尾采样和 BLAKE3 全文哈希，结果自动存档。
2. **删除选中**：按保留策略选择副本，删除前按 500 组/批再次全文校验；中断不会丢失已完成进度。
3. **集中到一个盘**：目标盘缺少副本的组会复制到 `目标盘:\DiskCleaner归集\`，复制后全文校验并支持断点续传。

哈希缓存使用文件 ID，文件改名或移动后仍可复用。SSD 使用并行哈希，每块 HDD 使用按路径排序的顺序读取；大文件采用无缓冲 I/O，降低系统缓存压力。

## 自定义清理目标

将 `custom_targets.json` 放在 `DiskCleaner.exe` 同级目录：

```json
{
  "targets": [
    {
      "name": "我的缓存",
      "paths": ["D:\\MyApp\\cache"],
      "mode": "contents",
      "safety": "safe",
      "desc": "自定义应用缓存"
    }
  ]
}
```

支持 `contents`（清空目录内容）、`directory`（删除整个目录）和 `glob`（模式匹配）。配置示例随便携包提供。

## 系统要求与平台边界

- **Windows**：Windows 10 / 11（64-bit），持续维护；会员、支付与邀请只适用于 Windows。
- **Android**：保留历史免费 APK，暂停维护；不含会员、支付或邀请，不承诺后续功能、适配和修复。

## 下载镜像

- GitHub：[mosjin/DiskCleanerSimple](https://github.com/mosjin/DiskCleanerSimple)
- Gitee：[mosjin/DiskCleanerSimple](https://gitee.com/mosjin/DiskCleanerSimple)

## 关于作者

- 视频号：**小宁静致远**
- 公众号：[**小宁静致远**](https://mp.weixin.qq.com/s/VUZptCjXVfCmaocEQTOLAw)
- 知识星球：[**新人类**](https://wx.zsxq.com/group/15555585121222)
- 个人微信：**mosjin**（暗号：新人类）
- 个人网站：[jinLab.com](https://jinLab.com)

## License

MIT
