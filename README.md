# AutoNext iOS · 非官方开发版

[24 项策略测试](https://github.com/hejianmao/AutoNext-iOS/actions/runs/49460668750)、[旧版模拟器编译](https://github.com/hejianmao/AutoNext-iOS/actions/runs/49338803779)和 [旧版 ARM64 真机编译](https://github.com/hejianmao/AutoNext-iOS/actions/runs/49417697653)均已通过。尚未在 iPhone 上安装、登录或验证播放。

## 预期操作

在 Telegram 自带的聊天媒体查看器中打开普通消息视频。轻点显示工具栏，右上角「连播 · 开」可切换并记住状态。默认开启。上滑走向查看器索引的后一项，下滑返回前一项，顺序以当前查看器为准。短距离慢拖应回弹。开启时请用返回按钮退出，关闭后恢复原生的纵向手势。左右翻页仍走原逻辑。

连播只搜索当前已载入的媒体范围，跳过图片、GIF、圆形视频、实况照片和标记为私密的项目。仅处理 NativeVideoContent 与 HLSVideoContent。到达边界不循环，不跨聊天。目标视频使用 Telegram 原有播放策略，尚不可流式播放的文件可能需要手动下载。快速切换、画中画与长列表翻页还需实机验证。

## Mac 上构建

基于 [Telegram iOS 固定版本](https://github.com/TelegramMessenger/Telegram-iOS/tree/4334a025cfdfcbf10ed5d98d5f07914797e7c19f)，其 versions.json 指定 macOS 27、Xcode 27.1、Bazel 9.2.0。需要 Git、Python 3、完整 Xcode 和网络。脚本使用用户目录中的独立检出，不改变现有项目。

1. 在 Mac 上解压，在含 prepare.sh 的目录执行 `bash prepare.sh`。脚本下载指定提交，校验并应用补丁，运行 Swift 语法检查和 24 个策略断言。
2. 执行 `bash prepare.sh --project`。首次运行会从官方模板建立私有配置文件 `~/.autonext-ios-development.json`。按[项目构建说明](https://github.com/TelegramMessenger/Telegram-iOS/blob/4334a025cfdfcbf10ed5d98d5f07914797e7c19f/README.md)填写自己的 API ID、API hash 和开发团队 ID。仅在本人控制的电脑上填写，不要发送到聊天或提交到仓库。脚本自动设置应用标识 org.autonext.p88342221.Player 和链接协议 autonext88342221。
3. 再运行 `bash prepare.sh --project` 初始化依赖、生成 Xcode 项目。检查签名、扩展及权限，按上游要求设置非官方名称和独立图标。连接已授权的测试设备，在 Xcode 中 Build & Run。若采用云 Mac，需要另行安排设备注册、合法签名和安装，生成项目本身不会输出可装的 IPA。

## 验收

用自己创建的测试会话放入短视频 A、图片、短视频 B 和长视频 C。分别验证上滑、下滑、自然播完、最后一条停留、短滑回弹和横滑。切到后台、进入画中画、快速连滑，检查过时的播放完成通知不会跳过当前视频。关闭开关重新进入查看器，检查原生行为。测试不可流式播放、慢网络和只有单条视频的会话。若要回退，在源码目录对 AutoNext.patch 运行 git apply --reverse --check，确认后 git apply --reverse。

## 未签名测试包

AutoNext-unsigned.ipa 是单独保存的调试包，未包含扩展、描述文件或主程序签名。已核对 ZIP 完整性、iPhoneOS 平台、ARM64 架构和 SHA-256（9f83c7ba8ee8dd343afb49786e833a8ab4ecf16ba2ae16797c62d7fa1456f6a6）。云端仅保存加密产物，仓库中的 delivery.pem 仅用于传输加密。

该包使用上游测试构建配置，仍沿用 ph.telegra.Telegraph。请保留正式版，勿覆盖安装。个人测试应使用独立的应用标识、自己的 Telegram API 配置和有效的 Apple 开发签名重新构建。请勿把账号密码、验证码或私钥提交到公开仓库。


## Windows 发起个人版构建

仅在同意使用云端处理个人配置后，在仓库 Actions Secrets 分别设置 API_ID 和 API_HASH（未签名测试包只使用占位团队标识，签名由本机完成）。在 main 上手动运行 device.yml 并勾选 personal。仓库工作流及构建依赖可访问构建配置，请先检查源代码。无需上传 Apple 密码或签名私钥。默认未勾选时仍为上游测试配置。个人版仍需签名，构建产物只供持有对应解密密钥的本机使用。
