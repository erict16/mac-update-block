# mac-update-block

[简体中文](README.zh-CN.md) · MIT · Bash · No installation required

Check whether an old macOS update blocker left a custom catalog behind, and remove the known placeholder if you choose.

**On macOS 11 and later, including Tahoe, this tool cannot block updates.** Apple [deprecated the catalog setting in macOS 11](https://developer.apple.com/documentation/devicemanagement/deviceinformationresponse/queryresponses-data.dictionary/osupdatesettings-data.dictionary). A saved URL can survive an OS upgrade even when the updater ignores it.

## Quick start

```sh
git clone https://github.com/erict16/mac-update-block.git
cd mac-update-block
./mac-update-block status
```

Running without arguments also prints status. No network scan or administrator access is needed to read the preference.

| Status | Meaning |
| --- | --- |
| `legacy` | The system preference matches the known placeholder below. |
| `custom` | A different value is present. Both write commands refuse to change it. |
| `absent` | No system-wide CatalogURL was found. |

## Choose an action

- `./mac-update-block settings` opens Software Update. On recent Macs, review **System Settings → General → Software Update → Automatic Updates** to choose when downloads and installations happen. [Apple's guide](https://support.apple.com/en-gb/guide/mac-help/mchla7037245/26/mac/26)
- `./mac-update-block restore` removes only the exact legacy URL. Use this to clean up an old installation even if another utility wrote the value. It leaves automatic updates, ignored releases and Dock badges alone.
- `./mac-update-block block` is experimental and restricted to macOS 10.15 Catalina. It writes the placeholder only if the key is absent. This can interrupt security updates. Review the source first and use `restore` to undo it.

Run as your normal user. Only a preference change invokes sudo. Each change is read back for verification. Deleting the repository does not undo a change.

## How the old workaround worked

Older utilities such as macOS Assistant 1.3.3 combined several independent actions. They pointed the system-wide `com.apple.SoftwareUpdate` preference `CatalogURL` at `http://su.example.com:8088/index.sucatalog`, asked softwareupdate to ignore specific Catalina releases, and reset a System Preferences badge before restarting the Dock.

This independent implementation handles only the catalog preference. It does not install a daemon, modify hosts, or reset unrelated ignore lists. A missing badge tells you nothing about update availability.

## Testing

Run `bash test.sh` for simulated version checks, custom catalog protection and repeated block/restore operations. Only read-only status was checked on a real Mac running macOS 26.6.2. Actual blocking on Catalina and the Settings shortcut remain unverified.

[MIT license](LICENSE)
