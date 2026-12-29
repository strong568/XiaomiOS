# 构建、发布与签名恢复

## 在手机上操作

| 目标 | 操作 | 结果 |
| --- | --- | --- |
| 编译稳定代码 | [Build Merged FCMFix-HyperGMS](https://github.com/Matchout/fcmfix-hypergms/actions/workflows/main.yml) → main → Run workflow → build | 本次签名包，不自动发布 |
| 恢复历史功能 | 同一页面选择 main 和 rollback-r47 或 rollback-r46 | 新编号的指定功能包，见[排障说明](TROUBLESHOOTING.md#覆盖回退) |
| 归档正式版 | 核验 main 的普通 push 构建后，先添加 releases/版本标签.md，再更新 releases/stable.json | 自动校验并发布指定 APK |
| 发布任务重试 | [Publish verified stable APK](https://github.com/Matchout/fcmfix-hypergms/actions/workflows/release.yml) → main → Run workflow | 重新读取同一个清单，不会覆盖已有标签 |

## 发布检查

1. 先在设备上验证候选版本。只有明确选中的 main 推送构建可发布。拒绝性能分支、手动回退、失败运行和已有标签。发布任务不接触密钥。
2. 从构建摘要和运行链接填写 tag、run_id、run_number、commit、upstream、apk_sha256。摘要指 APK 本身，不是 Actions 的 ZIP。使用 v主.次.修订 格式，发布前核对版本比上一版更新。标签指向发布快照，构建输入须与原构建一致，变更范围见[源码结构](ARCHITECTURE.md)。build-info.json 的 commit 指向 APK 原始提交，release_commit 指向含文档的发布提交。
3. 保持原签名和 APK 内容，发布时只改下载文件名。Release 应含 APK、SHA256SUMS.txt、build-info.json 及上游许可。下载四个附件到同一目录，执行 `sha256sum -c SHA256SUMS.txt`。Android SDK 用户可用 `apksigner verify --print-certs 文件名.apk` 对照 README 的证书摘要。
4. 已过期的 Actions 产物不可直接归档。重新构建、核验后用新编号更新清单。若上传中断，先检查是否留下未发布草稿，禁止覆盖已发布版本。

## 回退实现

同一个 main.yml 分配递增编号。手动选择 rollback-r47 或 rollback-r46，或在 main 的构建相关推送中以 `[rollback-r47]` 或 `[rollback-r46]` 开头提交，都会启用固定回退模式。脚本对指定历史工作流全文做 SHA-256 校验，只重放四段生成步骤，再核验 app/src 全树。构建、签名和 APK 验证使用当前工作流。普通 build 不执行旧配方。仅修改文档通常不触发编译。

## 长期密钥

- [signing-v1 的固定备份](https://github.com/Matchout/fcmfix-hypergms/tree/7c73bbd3f0cb949d55dd8008a80c3b87b111539b) 含加密的 signing.p12.gpg 和证书摘要。密文另存离线，口令保存在独立的密码管理器中。切勿把两者一起放进公开仓库。
- 解密依赖 FCMFIX_SIGNING_PASS。仓库 Secret 不能作为可读的口令备份。PKCS12 使用原口令无换行 UTF-8 字节的 SHA-256 小写十六进制值，别名 merged。
- 若只是 Secret 丢失，在仓库设置恢复相同口令，再构建并比对证书。备份或口令不可恢复时停止发布，不能从 APK 推回私钥。不要通过修改预期指纹跳过校验。
- 不要在不受信任的分支或外部 PR 上使用签名 Secret。新版本上线前检查签名任务和依赖差异。签名错误时保留已安装版本。
