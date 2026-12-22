# DiskCleaner

DiskCleaner 是 Windows 磁盘清理与重复文件管理工具，提供垃圾清理、重复文件删除与归集、软件搬家和软件还家。Windows 版持续维护；Android 版保留为免费存档版，暂停维护。

当前 Windows 版本：**v0.0.7-aba**（2026-12-19）。

<img src="docs/screenshot.png" width="600" alt="DiskCleaner 界面截图" />

## 功能特点

- **垃圾清理**：数百个内置目标，覆盖系统临时文件、浏览器、包管理器、IDE、通信软件、GPU 着色器和 AI 模型缓存；支持外置 `custom_targets.json`
- **安全分级**：Safe 默认勾选，Review 需手动确认；系统和已注册安装根目录受保护
- **极速索引**：优先使用 Everything SDK IPC；不可用时回退到并行文件系统遍历
- **重复文件**：BLAKE3 渐进式检测，删除前全文校验；支持保留最新/最早、保留份数、按盘符保留和集中到一个盘
- **软件搬家**：robocopy 同语义复制与校验、NTFS junction、manifest 记录；通用处理 Deny ACL、内部链接和嵌套目录
- **软件还家**：独立记录页与恢复流程已上线；LocalSend 已完成搬家、启动、还家、再启动及内容哈希一致验收
- **会员与邀请**：归集为会员功能，其余核心功能免费；¥3.99 终身授权最多两台电脑，邀请第 1/2/3 位朋友分别累计 1/2/3 年
- **设置中心**：会员、邀请、关于、联系与支持、下载链接分区展示；四张二维码直接显示；主文字统一 20pt
- **中英界面**：支持运行时切换

逐项验证边界见 [功能与验证清单](docs/FEATURE_LIST.md) 和 [已验证事实](docs/VERIFIED_FACTS.md)。

## 最近真实验证

- **Google / Chrome**：搬家成功，Chrome 启动及原配置正常
- **OpenClaw**：搬家成功，17 个内部 junction 全部保留，CLI 可运行
- **uv**：普通目录型搬家成功（用户真机确认）
- **`.nuget` 纯链接空壳**：重扫后不再误列为可搬候选
- **LocalSend 还家**：D: → E: 搬家、启动、还家、再启动与逐文件哈希一致均已通过真机验收
- **重复文件**：2026-12-13 真机删除 545.1 GB 在缓存命中下 1 分钟内完成；集中 147 组在 20 秒内完成，82 组经全文校验后续传跳过
- **便携包**：CRC、包内 exe、Everything.exe 和 Everything64.dll 哈希均已核对
- **会员与邀请**：真实 Stripe ¥3.99 支付、单次 webhook 发照、SMTP 邮件和 Windows 激活已通过；生产邀请实测 2/3、累计 3 年，自邀与重复兑换均拒绝

## 快速开始

### 便携版（推荐）

1. 解压 `DiskCleaner-portable-v0.0.7-aba.zip`
2. 建议右键 `Start.bat` →「以管理员身份运行」，以便处理受保护目录和需要权限的软件搬家；启动器会同时启动 Everything 和 DiskCleaner
3. 进入「清理」「重复文件」「软件搬家」或「软件还家」页操作

便携包已包含 `Everything.exe`、`Everything64.dll`、语言文件和便携配置，无需另行安装 Everything。

会员会话与授权默认保存在 `%LOCALAPPDATA%\DiskCleaner`，升级或更换下载目录不会丢失。若需将数据保存在 exe 旁，请在 exe 目录创建空的 `DiskCleaner.portable` 文件；此时使用 exe 下的 `data`。DPAPI 与设备授权均绑定当前 Windows 用户和电脑，复制到其他电脑后需重新登录并激活。

### 直接运行

```text
DiskCleaner.exe
```

单独运行 exe 时，Everything 未运行会回退到文件系统扫描，速度通常较慢。

## 软件搬家与还家

搬家流程为：预检 → 复制 → `/L` 同语义校验 → junction 切换 → 旧源安全清理 → 写入 manifest。

- 搬家前关闭目标软件；预检会检查 exe、命令行、已知进程指纹和已加载 DLL 的真实路径
- 所有已识别输入法均从搬家候选排除，执行层也会拒绝，避免影响系统输入框架
- 已搬父目录的子项、纯链接空壳和系统关键路径会被拒绝或过滤
- 旧源只按已校验目标映射删除；禁止用 `/MIR` 清理未知旧树，避免误删 junction 外部数据
- 还家入口、记录页与恢复流程均已提供；LocalSend 已完成真实搬家与还家闭环，其他应用逐项状态以验证清单为准

通用策略与测试入口见 [SoftMove 通用搬家能力手册](docs/SOFTMOVE_PLAYBOOK.md)。

## 重复文件：查找 → 删除 → 集中

1. **查找重复**：大小分组、头尾采样和 BLAKE3 全文哈希；结果自动存档
2. **删除选中**：按保留策略选择副本，删除前按 500 组/批再次全文校验；中断不会丢失已完成进度
3. **集中到一个盘**：目标盘缺少副本的组会复制到 `目标盘:\DiskCleaner归集\`，复制后全文校验并支持断点续传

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

## 平台与公开发布

- **Windows 版（持续维护）**：四个核心页面；归集为会员功能，其余核心功能免费。授权、支付与邀请只适用于 Windows。
- **Android 版（免费存档版，暂停维护）**：保留历史 APK，不含会员、支付或邀请，不承诺后续功能、适配和修复。
- 公开发布继续使用 [DiskCleanerSimple](https://github.com/mosjin/DiskCleanerSimple)；[Gitee 镜像](https://gitee.com/mosjin/DiskCleanerSimple) 提供同内容入口。
- 发布脚本默认只生成并校验本地产物；只有显式 `--confirm-publish` 才允许提交、推送和创建 GitHub Release。用户验收前不公开发布。

## 开发文档

- [技术架构](docs/ARCHITECTURE.md)
- [更新日志](docs/CHANGELOG.md)
- [功能与验证清单](docs/FEATURE_LIST.md)
- [SoftMove 通用搬家能力手册](docs/SOFTMOVE_PLAYBOOK.md)
- [GUI 构建说明](gui/README.md)

## 关于

- 视频号：**小宁静致远**
- 公众号：[**小宁静致远**](https://mp.weixin.qq.com/s/VUZptCjXVfCmaocEQTOLAw)
- 知识星球：[**新人类**](https://wx.zsxq.com/group/15555585121222)
- 个人微信：**mosjin**（暗号：新人类）
- 个人网站：[jinLab.com](https://jinLab.com)
- GitHub：[mosjin/DiskCleanerSimple](https://github.com/mosjin/DiskCleanerSimple)
