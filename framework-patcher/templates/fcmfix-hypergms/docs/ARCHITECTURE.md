# 第三阶段 · 源码结构

v1.1.0 保留发布时的单文件构建记录。此后的 main 将可直接审阅的代码和资源从 YAML 中拆出。固定上游和签名任务不变。

| 要维护的内容 | 入口 |
| --- | --- |
| 入口模板、初始化、字段、方法组顺序 | [HyperGmsEntry.java](../module/HyperGmsEntry.java) |
| 广播、冻结与调度 | [Greeze](../module/system/Greeze.java.inc)、[AMS](../module/system/AmsBroadcast.java.inc)、[Aurogon 和 DomesticPolicy](../module/system/BroadcastPolicy.java.inc) |
| 进程名单、系统特性 | [ProcessLists](../module/system/ProcessLists.java.inc)、[SystemConfig](../module/system/SystemConfig.java.inc) |
| 省电策略与命中统计 | [PowerKeeper](../module/powerkeeper/PowerKeeper.java.inc)、[Statistics](../module/status/Statistics.java.inc) |
| 注入 MainActivity 的状态卡和配置辅助方法 | [MainActivityStatus.java.inc](../module/MainActivityStatus.java.inc) |
| 页面与列表项 | [activity_main.xml](../resources/layout/activity_main.xml)、[app_item.xml](../resources/layout/app_item.xml) |
| 补丁顺序与入口组装 | [patch.py](../patches/patch.py)、[entry.py](../patches/entry.py) |
| 版本、布局和配置页面 | [version.py](../patches/version.py)、[layouts.py](../patches/layouts.py)、[activity.py](../patches/activity.py) |
| 上游兼容、自启与解冻、日志与反射 | [compatibility.py](../patches/compatibility.py)、[autostart.py](../patches/autostart.py)、[xposed.py](../patches/xposed.py) |
| 入口注册和关键文件摘要 | [register_xposed.sh](../scripts/register_xposed.sh)、[r47.sha256](../baselines/r47.sha256) |
| 版本编号、元数据、校验、编译与签名 | [main.yml](../.github/workflows/main.yml) |
| 普通构建和回退共用的全树校验 | [verify_sources.py](../scripts/verify_sources.py) |
| 固定历史基线 | [rollback-r46.py](../scripts/rollback-r46.py)，沿用旧文件名，支持 r46 和 r47 |

## 构建边界

Actions 将锁定的上游检出到 src，当前提交检出到 maintenance。补丁按 HyperGmsEntry.java 中的 `// @include` 顺序插入方法片段，生成单一 Java 类。片段仅在构建时读取。不得将模板直接当成完整 Java 源码编译。保留片段的缩进、转义、首尾换行和补丁顺序。然后注册入口，处理作用域并核验生成结果。回退时跳过正常注入，按固定提交重放旧配方，两条路径使用同一套后续编译与签名流程。

## 快速检查

在仓库根目录执行 `python3 -B -m unittest discover -s tests -v`，无需 Android SDK。测试验证入口摘要以及缺失、越界和重复引用的处理。完整构建还会验证应用源码树，发布流程从同一份摘要清单读取 Xposed 元数据的预期值。

## 如何判断结构改动是否等价

1. 固定上游和构建编号，分别生成两棵源码树，对上游工作目录执行逐文件比较。结构调整不得改变输出。
2. 普通构建先逐项核验关键文件，再核验整个 app/src。r47 对照摘要为 `598a5c923886ee75ccaa922218fd7d4d4671d0b48629222ce7a57ed801879df0`。摘要计算在生成的 app/src 下执行。

   ```sh
   find . -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum | sha256sum
   ```

3. 后续功能修改如需更新摘要，先审查生成结果的具体差异并记录原因。发布时要求构建提交与发布提交的工作流 main.yml、module、patches、resources、scripts、baselines 一致。
4. 不同构建编号会改变 APK 清单与签名文件。单独核对版本、证书和作用域，再比较解压后的 DEX、资源与其他内容。真机验证见[测试清单](TESTING.md)。

## 第一次拆分的核验记录

| GitHub Actions | 用途 | 结果 |
| --- | --- | --- |
| [r47](https://github.com/Matchout/fcmfix-hypergms/actions/runs/50260692543) | 真机基线 | 对照来源 |
| [r49](https://github.com/Matchout/fcmfix-hypergms/actions/runs/50401509696) | v1.1.0 | 发布附件与原签名 APK 逐字节相同 |
| [r50](https://github.com/Matchout/fcmfix-hypergms/actions/runs/50401876211) | rollback-r47 | 历史配方重放、构建和签名通过 |
| [r52](https://github.com/Matchout/fcmfix-hypergms/actions/runs/50403825228) | 拆分源码并复用全树校验 | 构建和签名通过，未发布 |

四个 APK 中，397 个解压条目逐字节一致，包含 DEX、资源与模块元数据。AndroidManifest.xml 归一化版本名中的运行编号和 versionCode 后一致。其余三个差异条目为签名相关文件。签名证书相同。最终脚本已在本地分别重放 r46、r47 至源码校验通过。以上检查不包含新包真机安装、夜间延迟或待机功耗测试。
