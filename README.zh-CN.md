# mac-update-block

[English](README.md) · MIT 开源 · 使用 macOS 自带的 Bash

检查旧版屏蔽工具是否留下了更新源配置，并按需移除已知的占位地址。

**macOS 11 及以上版本（包括 Tahoe）无法用本工具屏蔽更新。** Apple [从 macOS 11 起弃用了更新源设置](https://developer.apple.com/documentation/devicemanagement/deviceinformationresponse/queryresponses-data.dictionary/osupdatesettings-data.dictionary)。即使系统仍保存着旧地址，更新服务也可能忽略它。

## 快速检查

```sh
git clone https://github.com/erict16/mac-update-block.git
cd mac-update-block
./mac-update-block status
```

不带参数默认只读检查，无需管理员权限，也不会联网扫描更新。

| 输出 | 含义 |
| --- | --- |
| `legacy` | 检测到下文所列的占位地址 |
| `custom` | 已有其他自定义值，工具会拒绝覆盖或删除 |
| `absent` | 未发现系统级 CatalogURL 配置 |

## 根据需要选择操作

- `./mac-update-block settings` 打开软件更新页面。新版 macOS 用户可在「系统设置 → 通用 → 软件更新 → 自动更新」中调整自动下载和安装选项。[Apple 使用指南](https://support.apple.com/zh-cn/guide/mac-help/mchla7037245/26/mac/26)
- `./mac-update-block restore` 仅删除完全匹配的旧占位地址，包括其他工具写入的相同地址。不会重置自动更新、已忽略版本或程序坞角标。
- `./mac-update-block block` 仅限 macOS 10.15 Catalina 实验使用。仅在键值不存在时写入占位地址，可能导致错过安全更新。请先阅读源码，使用 `restore` 撤销。

以普通用户身份运行，只有修改配置时才会调用 sudo。写入或删除后会重新读取配置进行核对。直接删除仓库不会撤销配置。

## 旧版屏蔽方法的原理

macOS Assistant 1.3.3 等旧工具把系统级 `com.apple.SoftwareUpdate` 的 `CatalogURL` 指向 `http://su.example.com:8088/index.sucatalog`，再配合忽略特定 Catalina 版本、重置系统偏好设置角标和重启程序坞等操作。角标消失无法证明系统停止了更新检查。

本项目独立实现了更新源的检测、写入和清理，不安装后台服务，不修改 hosts，也不清空其他已忽略的更新。

## 测试范围

运行 `bash test.sh` 可模拟系统版本限制、自定义地址保护、重复写入和恢复。实机仅在 macOS 26.6.2 验证了只读检测。Catalina 的实际屏蔽效果和设置页快捷入口尚未实机验证。

[MIT 许可证](LICENSE)
