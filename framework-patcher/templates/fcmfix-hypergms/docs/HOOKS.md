# Hook 档案

基线为 [r47 生成逻辑，v1.1.0 沿用](https://github.com/Matchout/fcmfix-hypergms/blob/e21bd75881bd6956c2676a3a79bd4e7afe7cecba/.github/workflows/main.yml)。按 HyperGmsEntry 的计数组登记，不等于整个 APK 的全部 Hook。注册、命中、操作结果、通知送达是四种不同证据。历史命中来自用户提供的状态卡，未对每个方法单独关闭做对照。

## system_server · HyperOS 4 预期 12 组

| 组 | 类或方法 | 为什么保留、如何判断 |
| --- | --- | --- |
| S01 | GreezeManagerService.isAllowBroadcast | 处理 GMS 的接收广播和连接维护事件。0 次只代表未记录符合条件的放行。r47 先看 Action 再决定是否查 UID。 |
| S02 | deferBroadcastForMiui | 处理连接、断连、心跳和重连相关 Action。不同 ROM 调用路径可能不同。 |
| S03 | triggerGMSLimitAction | 处理限流状态，兼容有参和无参方法。历史有命中，不能只保留当前 ROM 的签名。 |
| S04 | updateGmsNetStatus | OS4 适配，历史有命中。旧 ROM 可能缺少该入口。 |
| S05 | AurogonImmobulusMode.removeAurogonAllowList | 针对 GMS 名单移除。v007 起显示 aurRemoveBlock，未观测到不代表可删。 |
| S06 | DomesticPolicyManager.deferBroadcast | 当前无条件返回 false，可能影响其他应用。缺少完整调用方和耗电对照，任何调整都要单独验证。 |
| S07 | ListAppsManager 构造器 | 从系统黑名单移除 GMS。兼容静态与实例字段。与 S09 共用 blacklistRemove，无法拆分归因。 |
| S08 | ListAppsManager.isInWhiteList | 检查流量白名单。集合已包含 GMS 也能计数，不能据此计算实际插入量。 |
| S09 | AwareResourceControl 构造器 | 尝试移除网络名单条目。须确认 ROM 实际字段类型和元素类型。 |
| S10 | ProcessPolicy.getWhiteList | 特定 flag 下补齐 GMS 与 persistent。返回对象可能不是同一列表，不宜跨次假定已写入。 |
| S11 | AMS.broadcastIntentWithFeature 等 | 识别 GMS 发出的 C2DM。命中发生在尝试 2000ms 临时豁免前。此处不按应用白名单筛选；检查成功也不能证明目标收到。 |
| S12 | SystemConfig 构造器和 getAvailableFeatures | 处理两个 GMS 相关系统特性。影响全局读取结果，计数反映调用，不代表实际删除数量。 |

S01 和 S11 沿用 r35 的 DEOPT_HOT_PATHS=false。S07 和 S09 调用同一个 hookBlacklistField，因此同一个计数语句可贡献两组。

## com.miui.powerkeeper · OS4 预期 3 组

| 组 | 方法 | 兼容性与观测 |
| --- | --- | --- |
| P01 | NetdExecutor.setGmsDnsBlockerState | 旧路径为 initGmsChain。netdAccept 为历史键名，新版不一定操作 ACCEPT 字符串。 |
| P02 | GmsObserver.updateFrameworkGmsNetStatus | 旧路径有 updateGmsAlarm 等最多三个注册点，共用 gmsObserver。旧 ROM 整体可达到 5 组。 |
| P03 | getDozeWhiteListApps | 列表中原先缺少 GMS 时才追加并计数。单次命中并不保证网络整夜在线。 |

## 上游入口及补丁

- XposedMain 与 HyperGmsEntry 同时加载。AutoStartFix、BroadcastFix、KeepNotification 等上游逻辑不计入上述 12 组。上游 [源码](https://github.com/kooritea/fcmfix/tree/e5ba88a668b4b4999bbbd39eefd9236749ed2370/app/src/main/java/com/kooritea/fcmfix/xposed) 为准。
- AutoStartFix 的 checkReceiverIfRestricted 在目标和 Intent 判断后尝试 thawUid，再 setResult(false)。历史上曾出现允许投递但目标仍冻结的延迟。日志只证明调用，未校验返回值。不要把短期同 UID 重复调用直接视为无用。
- HyperOS 部分自启动和服务启动入口按目标白名单判断，可能涉及非 FCM 请求。历史样本同时有 null 和 SyncAdapter，不能推断所有方法的 Action 均为空。
- ReconnectManagerFix 依赖 GMS 进程作用域，目前不启用。保留补丁不代表心跳控制生效。
- r46 同步节流写入统计。r47 仅系统侧尝试合并写入，PowerKeeper 沿用原节奏。快照可能滞后或跨重启残留。失败时优先保证推送路径继续运行。

新增条目请记录 ROM、触发条件、作用范围、回退方法、异常处理、实际证据和未验证假设。
