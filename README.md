# Clash for HarmonyOS

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-HarmonyOS%20NEXT-000000)](https://developer.huawei.com/consumer/cn/)

基于 [mihomo](https://github.com/MetaCubeX/mihomo) 内核、ArkTS + `VpnExtensionAbility` 实现的鸿蒙原生代理客户端。

> **这是非官方项目**，与 MetaCubeX、Clash Meta、华为均无隶属关系，也未获其背书。
> 代码以 **GPL-3.0** 发布，详见 [LICENSE](LICENSE) 与 [NOTICE](NOTICE)。
>
> **本项目只提供软件工具，不提供任何 VPN / 代理 / 节点 / 订阅 / 服务器 / 带宽服务。**
> 仓库内不含任何可用的节点、订阅或账号。使用前请先阅读 [DISCLAIMER.md](DISCLAIMER.md)。

- 应用名称：`Clash`
- 包名：`com.dafeiyu.clashmate`
- 版本：`2.11.36.1`（`versionCode` 2110361）
- 设备：HarmonyOS NEXT 手机 / 平板 / 鸿蒙电脑（`2in1`），兼容 `5.0.5(17)` 及以上

## 代码来源与致谢

本仓库**不是原创项目，也不是上游官方仓库**，而是基于以下开源项目做的修改版：

- 上游项目：[**levinrinco/Clash-Mate-for-HarmonyOS**](https://github.com/levinrinco/Clash-Mate-for-HarmonyOS)
- 上游版本：`2.11.36.1`
- 上游许可证：GPL-3.0

上游项目已经完成了鸿蒙客户端的主体实现，包括 mihomo 内核桥接、`VpnExtensionAbility`、订阅管理、代理页、桌面卡片、主题等核心功能。**本仓库只是在上游代码的基础上做了少量优化和问题修复**，并调整了应用名称、包名和部分交互，没有重新实现核心功能，也不代表上游项目或其作者的立场。

上游作者与本修改版无关：他们没有参与、审阅这些改动，也没有为它们背书，不对本修改版的任何问题负责。使用中遇到问题请在本仓库反馈，不要打扰上游作者。上游项目同样**不提供任何 VPN/代理服务**。

完整的修改清单见下方“本版本相对上游的修改”，第三方组件与版权归属见 [NOTICE](NOTICE)。本修改版同样以 GPL-3.0 发布，修改后的源码在本仓库公开可得。

## 重要声明

1. 本仓库是**纯客户端软件**。作者不运营、不销售、不代理、不分发任何网络接入服务，也不提供任何节点或订阅地址。
2. 软件本身不能让你“上网”。它需要你自行准备**合法合规**的代理配置或订阅；没有配置时，它只是一个空壳工具。
3. 你需自行确保使用行为符合所在地法律、运营商条款和上游服务商条款。**禁止**将本软件用于任何违法用途。
4. 软件按 GPL-3.0 **“AS IS”** 提供，不附带任何明示或默示担保。使用风险由你自行承担。
5. 完整的中英文免责与责任限制条款见 [DISCLAIMER.md](DISCLAIMER.md)。

> 我不提供 VPN 服务，只提供工具。I provide no VPN service, only a tool.

## 功能

- 系统级 TUN VPN（`VpnExtensionAbility`），不是本地 HTTP 代理
- IPv4 / IPv6 双栈，IPv6 可在设置中关闭
- 桌面卡片连接/断开，不打开 App 也能连接
- 数据传输长时任务：多任务界面“一键清理”不会断连
- 系统实况窗显示本次连接的上行/下行流量
- 订阅导入、配置切换、代理模式（规则/全局/直连）
- 节点分组、节点切换、延迟测速
- DNS / 网络 / 内核设置、运行日志
- 6 套浅色/深色主题，桌面卡片独立配色

## 本版本相对上游的修改

本项目基于 [levinrinco/Clash-Mate-for-HarmonyOS](https://github.com/levinrinco/Clash-Mate-for-HarmonyOS) `2.11.36.1` 修改而来。主体代码和架构来自上游，本仓库的改动仅限于下列优化与修复；这些改动由本仓库维护者完成，与上游作者无关。主要差异：

- 应用名改为 `Clash`，包名改为 `com.dafeiyu.clashmate`，使用独立签名（仓库不包含任何签名材料）
- 首页“代理”栏在 VPN 未连接时隐藏；连接后显示当前节点名称与延迟
- 代理页新增“刷新当前订阅”按钮：失败自动重试，Toast 显示失败原因；订阅内容无变化时不重连
- 配置页在进入时刷新“已用流量 / 总流量”（读取订阅响应头 `subscription-userinfo`，不落盘）
- 通知栏常驻卡片右侧的进度环显示当前配置的流量使用百分比；没有总量信息时隐藏，不再显示空圈
- 启动和回到前台时校验内核存活，自动清理卸载/强杀后残留的“运行中”状态
- 其他 UI、文案与稳定性调整

上游代码版权归其贡献者所有；本修改版同样以 GPL-3.0 发布，修改说明同时记录在 [NOTICE](NOTICE) 中。

## 代码改动清单

以下改动全部来自本仓库维护者，**与上游作者无关**。改动目的有二：修复工程本身无法构建的问题，以及让运行时故障可诊断。

### 1. 支持 `2in1`（鸿蒙电脑）

`apps/ClashMate/entry/src/main/module.json5`

```diff
-    "deviceTypes": [ "phone", "tablet" ],
+    "deviceTypes": [ "phone", "tablet", "2in1" ],
```

根目录 `workspace.json` 同步修改，保持仓库元数据与真实工程一致：

```diff
-  "deviceTypes": ["phone", "tablet"],
+  "deviceTypes": ["phone", "tablet", "2in1"],
```

### 2. 补齐 NAPI 类型包声明（否则 `ohpm install` 失败）

**新增文件** `apps/ClashMate/entry/src/main/cpp/types/libentry/oh-package.json5`：

```json5
{
  "name": "libentry.so",
  "types": "./Index.d.ts",
  "version": "1.0.0",
  "description": "NAPI bridge types for libentry.so"
}
```

同目录下原本只有 `Index.d.ts`，缺少包声明，ohpm 无法解析 `libentry.so` 依赖。

### 3. 把 `startVpnExtensionAbility()` 的错误码透传到界面

`apps/ClashMate/entry/src/main/ets/service/VpnBridge.ets`

```diff
 export class VpnBridge {
+  // 最近一次启动失败的原因，供界面直接展示，避免只能靠 hilog 排查
+  static lastError: string = '';
+
   private static want: Want = { ... };

   static async start(): Promise<boolean> {
     try {
       await vpnExtension.startVpnExtensionAbility(VpnBridge.want);
+      VpnBridge.lastError = '';
       return true;
     } catch (error) {
       const err = error as BusinessError;
+      VpnBridge.lastError = `${err.code}:${err.message}`;
       hilog.error(DOMAIN, TAG, 'start failed: %{public}d %{public}s', err.code, err.message);
       return false;
     }
   }
```

`apps/ClashMate/entry/src/main/ets/service/VpnController.ets`

```diff
     const called = await VpnBridge.start();
     if (!called) {
-      VpnState.set(context, 'error', '无法启动 VPN 组件');
+      const reason = VpnBridge.lastError.length > 0 ? `无法启动 VPN 组件(${VpnBridge.lastError})` : '无法启动 VPN 组件';
+      VpnState.set(context, 'error', reason);
       VpnController.publish(context, 'error', '连接失败', '连接');
       return VpnState.getSync(context);
     }
```

### 4. 让 toast 真正显示失败原因

`apps/ClashMate/entry/src/main/ets/pages/Index.ets`

原来启动失败时固定弹资源字符串，`snapshot.message`（带错误码）被丢弃，导致排查时永远只看到「无法启动 VPN 组件」：

```diff
-  private toast(message: Resource): void {
+  private toast(message: ResourceStr): void {
     this.getUIContext().getPromptAction().showToast({ message: message, duration: 1500 });
   }

   // toggle() 启动失败分支
-    LogStore.add(this.running ? '已启动 VPN' : '启动 VPN 失败', this.running ? 'info' : 'error');
+    LogStore.add(this.running ? '已启动 VPN' : `启动 VPN 失败: ${snapshot.message}`, this.running ? 'info' : 'error');
     if (this.running) {
       this.startTraffic();
     } else {
-      this.toast($r('app.string.unable_to_start_vpn'));
+      // 状态消息里带着 startVpnExtensionAbility 的错误码，优先展示，便于定位
+      this.toast(snapshot.message.length > 0 ? snapshot.message : $r('app.string.unable_to_start_vpn'));
     }
```

### 5. 发布前清理（非功能改动）

`apps/ClashMate/build-profile.json5` 移除了本地签名配置（`signingConfigs` 整段与 `products[].signingConfig`），恢复成「无签名配置」的干净状态：

- 原文件里含**本机绝对路径**（`/…/.ohos/config/*.p12|*.cer|*.p7b`）和**加密后的 store/key 密码串**
- 这些内容等价于开发者身份凭据的一部分，不能进入公开仓库
- 移除后需按[签名](#签名)一节自行配置，才能产出可安装的包

同时删除 IDE 私有缓存目录 `.bitfun/`，并在 `.gitignore` 中新增 `**/.bitfun/`、`third_party/mihomo/`、`*.hap/*.hsp/*.app` 等规则，避免构建产物与本地上游源码被误提交。

## 环境要求

| 用途 | 要求 |
| --- | --- |
| 编译 App | Windows 10/11 + PowerShell 7，**或** HarmonyOS 7.0.0(107)+ 的鸿蒙电脑；DevEco Studio（HarmonyOS SDK API 22 / `6.0.2(22)`） |
| 编译内核 | 带 TLSDESC 补丁的 Go 1.26 工具链（仓库脚本用 `go126ohos`）；**官方 Go 编出的 `.so` 在 musl 下无法 `dlopen`**，详见[构建避坑记录](#构建避坑记录) |
| 安装到手机 | HarmonyOS NEXT 5.0.5(17)+、开启开发者模式与 USB 调试、`hdc`、你自己的签名证书 |
| 安装到鸿蒙电脑 | HarmonyOS 7.0.0(107)+，需先在 `设置 → 关于本机 → 软件版本` 连点开启开发者模式并**重启** |
| 签名 | DevEco 自动签名，或 `hap-sign-tool.jar` + 华为签发的 `.cer` / 已签名 `.p7b` / `.p12` |

> 仓库**不包含**：签名证书、私钥、Profile、密码、已签名 HAP、任何订阅链接或 token，
> 也不包含任何机器相关的绝对路径、设备型号、设备 UDID。
> 这些内容一旦泄露，等同于把你的开发者身份和订阅交给别人，请勿提交到任何公开仓库。

### 在鸿蒙电脑上开发

鸿蒙电脑版 DevEco Studio 于 2026-10 公测，基于自研毕方平台，**不在桌面下载页分发**，通过应用市场安装：

1. 打开「应用市场」→「我的」→「应用尝鲜」，搜索 **DevEco Studio** 安装
2. 也可只用命令行工具（npm 全局安装）：
   ```bash
   npm install -g @deveco/deveco-cli   # 命令为 devecocli
   ```
3. 命令行构建与签名：
   ```bash
   devecocli auth login                 # 浏览器授权，登录华为开发者账号
   devecocli build --build-mode debug   # 复用 build-profile.json5 中的签名配置
   devecocli signature generate --force # 生成调试证书并把已连接设备的 UDID 写进 Profile
   ```

> 同一套账号凭据由 IDE 与 CLI 共用：`devecocli auth login` 会把 DevEco Studio 的会话顶掉，
> 表现为 IDE 反复要求重新登录。需要同时用时，建议分开用（IDE 点 Run 或 CLI 构建，二选一）。

### 本机签名/安装的前置条件

- 签名 Profile 是**按设备 UDID 白名单**放行的，Profile 里没有的 UDID 装不上。换设备就要重签一次。
- 鸿蒙电脑只有**机身右侧 Type-C 口**支持 USB 调试，插左侧无效。
- `bm get -u`、`hdc install` 这类操作在普通应用沙箱里没有权限，必须用系统「终端」或 DevEco 内置 Terminal 执行。

## 打包构建

### 1. 克隆与打开工程

```powershell
git clone https://github.com/xxtqb/Clash-for-HarmonyOS.git
cd Clash-for-HarmonyOS
```

用 DevEco Studio 打开 `apps/ClashMate`（不是仓库根目录）。

### 2. 编译 mihomo 内核（必需，且必须解决 TLS 模型问题）

仓库不提交内核二进制 `libmihomo.so`，首次构建前必须自行编译：

```powershell
git clone https://github.com/MetaCubeX/mihomo.git third_party/mihomo
git -C third_party/mihomo checkout 3f27ef39f8c96bbfbc8b0b9bb10f5c9ef60149d8
.\tools\build-bridge.ps1
```

脚本会调用 `go126ohos`，把 `native/bridge` 与 mihomo 编译成
`apps/ClashMate/entry/libs/arm64-v8a/libmihomo.so`。版本锁定见 [`third_party/LOCK.json`](third_party/LOCK.json)。

> ⚠️ **只按上面的命令直接编，得到的 `.so` 在设备上一定加载失败**（`initial-exec TLS` 问题）。
> 必须先确认你的 Go 工具链已经包含 TLSDESC 补丁，或按[构建避坑记录](#构建避坑记录)自行打补丁后再编译。

### 3. 编译 HAP

命令行：

```powershell
.\tools\build.ps1 -App ClashMate
```

或使用 DevEco Studio：`Build → Build Hap(s)/APP(s) → Build Hap(s)`。

产物位于：

```text
apps/ClashMate/entry/build/default/outputs/default/
```

因为仓库中的 `build-profile.json5` **没有签名配置**，默认产出的是
`entry-default-unsigned.hap`，**未签名包不能直接安装**。

## 构建避坑记录

这一节记录从零构建到装上设备过程中实际踩到的坑，按出现顺序排列。每条都给出**现象 → 根因 → 处理**，供后续维护者直接抄作业。

### 坑 1：HAP 能编过，装上后点连接必失败 —— `initial-exec TLS`（最关键）

**现象**：App 能正常安装、配置能加载、界面正常，但一点「启动」就失败；如果错误提示被固定文案吞掉，系统 `设置 → 网络 → VPN` 里永远看不到本应用，也**不会弹出「允许创建 VPN 连接」授权框**。真正原因只在 hilog 里：

```text
Error relocating libmihomo.so: initial-exec TLS resolves to dynamic definition
```

**根因**：Go 运行时把当前 goroutine 指针 `g` 放在一个 TLS 变量里，默认使用 **initial-exec** 内存模型。musl（OpenHarmony 使用的 libc）只允许 `dlopen` 加载的共享库使用 **dynamic / TLSDESC** 模型，于是库被拒绝加载。这不是权限问题，也不是 `2in1` 不支持，`CGO_CFLAGS -ftls-model=global-dynamic` 也**改不动它**（TLS 模型由 Go 链接器决定，与 CGO 参数无关）。

自查方法（用 SDK 自带 `llvm-readelf`）：

```bash
llvm-readelf -r libmihomo.so | grep -o 'R_AARCH64_TLS[A-Z_]*' | sort | uniq -c
```

- 输出 `R_AARCH64_TLS_TPREL64` → **initial-exec，一定加载失败**
- 输出 `R_AARCH64_TLSDESC` + `llvm-readelf -l` 里有 `PT_TLS` → 可正常加载

**处理**：给 Go 工具链打 TLSDESC 补丁后再编译内核。核心思路是把 `g` 改成通过 cgo 的汇编辅助函数以 `:tlsdesc:` 存取，共 6 处：

| 文件 | 改动 |
| --- | --- |
| `src/runtime/tls_arm64.h` | `GOOS_linux` 下启用 `TLSG_IS_VARIABLE` / `TLS_cgo_helper`，`tls_g` 降级为普通变量 |
| `src/runtime/tls_arm64.s` | `load_g` / `save_g` 加 `NOFRAME`，改为调用 cgo 辅助函数；保留 darwin / musl 原分支 |
| `src/runtime/asm_arm64.s` | c-shared 入口不再信任 `R0`/`R1`（musl 调 `DT_INIT_ARRAY` 不传 argc/argv），改用空向量 + 读 `/proc/self/auxv` |
| `src/runtime/cgo/gcc_tls_linux_arm64.S` | **新增**：用 `:tlsdesc:` 读写 `ohos_tls_g` 的汇编辅助函数 |
| `src/runtime/cgo/tls_linux_arm64.go` | **新增**：把辅助函数导出给 runtime |
| `src/runtime/cgo_tls_linux_arm64.go` | **新增**：runtime 侧的 `_cgo_load_g` / `_cgo_save_g` 指针 |

参考实现：[VOD-Studio/ArkClash](https://github.com/VOD-Studio/ArkClash) 的 `scripts/core/patches/go/ohos-arm64.patch`（同一 Go 版本）。

打完补丁后改用 **`GOOS=linux GOARCH=arm64`** 交叉编译（不要用 `GOOS=openharmony`，该 fork 对 openharmony 目标的 TLS 处理是另一套旧实现）：

```bash
export GOROOT=<打了补丁的 go 工具链根目录>
export CGO_ENABLED=1 GOOS=linux GOARCH=arm64
export CC="<SDK>/native/llvm/bin/clang --target=aarch64-linux-ohos --sysroot=<SDK>/native/sysroot"
export CXX="<SDK>/native/llvm/bin/clang++ --target=aarch64-linux-ohos --sysroot=<SDK>/native/sysroot"
export CGO_CFLAGS="-D__MUSL__"
cd native/bridge
go build -buildmode=c-shared -tags with_gvisor -trimpath -ldflags '-s -w' \
  -o ../../build/libmihomo-ohos.so .
```

> 补丁里的 `-D__MUSL__` / `--target=aarch64-linux-ohos` 与 OHOS 的 musl 运行时是配套的，
> 编出来的库动态依赖只有 `libc.so`，可直接放进 HAP 的 `libs/arm64-v8a/`。

### 坑 2：`ohpm install` 直接失败，工程无法同步

**现象**：IDE Hvigor Sync 或命令行构建报缺包，原因是 `libentry.so` 没有类型包声明。

**根因**：仓库漏了 NAPI 类型包的 `oh-package.json5`（`Index.d.ts` 在，但其包声明缺失），ohpm 无法解析该依赖。

**处理**：新增 `apps/ClashMate/entry/src/main/cpp/types/libentry/oh-package.json5`（**本仓库已补**）：

```json5
{
  "name": "libentry.so",
  "types": "./Index.d.ts",
  "version": "1.0.0",
  "description": "NAPI bridge types for libentry.so"
}
```

### 坑 3：`deviceTypes` 只有 `phone/tablet`，装不到鸿蒙电脑

**现象**：HAP 构建成功，但装到 `2in1` 设备上被系统拒绝或不可见。

**处理**：`apps/ClashMate/entry/src/main/module.json5` 与根目录 `workspace.json` 的 `deviceTypes` 都要加上 `2in1`（**本仓库已改**）：

```json5
"deviceTypes": [ "phone", "tablet", "2in1" ]
```

### 坑 4：仓库里的 `build-profile.json5` 没有签名配置

**现象**：只能产出 `entry-default-unsigned.hap`，装不上。

**处理**：用 DevEco 自动签名，或按[签名](#签名)一节手工配置。**签名材料一律不要提交**——本仓库的 `build-profile.json5` 刻意保持无签名状态，`.gitignore` 也已排除 `*.p12/*.cer/*.p7b/*.csr/*.keystore`。

### 坑 5：调试 Profile 按 UDID 白名单放行

**现象**：同一份签名包在 A 设备能装，在 B 设备提示签名/Profile 不匹配。

**根因**：调试 Profile 的 `debug-info.device-ids` 只包含生成 Profile 时登记过的设备 UDID。

**处理**：把新设备 UDID 一起写进**同一个** Profile 重新签：

```bash
hdc list targets          # 确认设备在线
hdc shell bm get -u       # 读出 64 位十六进制 UDID
devecocli signature generate --udid <UDID1>,<UDID2> --force
```

注意 `debug-info` **只存 UDID 列表、没有设备类型字段**，所以 `2in1` 设备用默认的 `phone` 类型登记也不影响装机。

### 坑 6：错误码被固定文案吞掉，排查全靠猜

**现象**：点连接只弹「无法启动 VPN 组件」，看不到任何错误码，日志里也没有。

**根因**：启动失败的分支直接把提示写成了资源字符串 `$r('app.string.unable_to_start_vpn')`，完全没读状态对象里的 `message`；而 `startVpnExtensionAbility()` 抛出的错误码只写进了 hilog。

**处理**：把错误码透传到界面（**本仓库已改**，见[代码改动清单](#代码改动清单)）。改完后提示会变成 `无法启动 VPN 组件(160000xx:xxx)`，可以直接定位：

| 错误码 | 含义 | 处理方向 |
| --- | --- | --- |
| `201` | 权限/授权被拒 | 检查 VPN 授权、企业策略 `persist.edm.vpn_disable` |
| `16000001` | 找不到该扩展 | HAP 里扩展缺失或 `want` 不匹配 |
| `16000002` | ability 类型不对 | 系统不认 `type: "vpn"` |
| `16000004` | 可见性校验失败 | 与扩展 `exported` 声明有关 |
| `16000050` | 系统内部错误 | 常见于该设备类型不放行此能力 |

### 坑 7：鸿蒙电脑找不到「开发者选项」

**根因**：鸿蒙电脑的开发者选项**默认不显示**，必须先手动开启并重启。

**处理**：`设置 → 关于本机 → 软件版本` 连点 7 次 → 确认 → **重启** → 才出现 `设置 → 系统 → 开发者选项`。开启和关闭都要重启。USB 调试只支持机身**右侧** Type-C 口。

### 坑 8：DevEco Studio 反复要求登录

**根因**：IDE 与 CLI 共用同一套账号凭据，`devecocli auth login` 会把 IDE 会话顶掉。

**处理**：二选一：要么只用 IDE（点 Run），要么只用 CLI（`devecocli build` + `hdc install`）。混用时把 IDE 的登录当作可丢弃的即可。

### 坑 9：OpenHarmony 的 Go 工具链二进制本身需要签名

**现象**：在鸿蒙电脑上直接执行下载来的 `go`，报 `Permission denied`，不是权限位问题。

**根因**：鸿蒙会校验 ELF 签名，未签名的可执行文件一律拒绝执行。

**处理**：用 SDK 自带的 `binary-sign-tool` 做自签名，**工具链里所有可执行文件都要签**（`bin/go` 以及 `pkg/tool/<os_arch>/*`）：

```bash
TOOL=<SDK>/default/openharmony/toolchains/lib/binary-sign-tool
find <GOROOT>/pkg/tool -type f | while read -r f; do
  chmod 755 "$f"
  "$TOOL" sign -inFile "$f" -outFile "$f" -selfSign 1
done
```

### 其他实现细节备忘

- 鸿蒙电脑上 `patch` 是 Toybox 版，**新建文件会写成 0 字节**，打补丁时要逐处手工落盘核对。
- 应用沙箱内 `hdc` 起不来服务端（`SetUdsListen: bind uds addr fail! ret:-13`，`/dev/socket` 无权限），`bm get -u` 也返回 `failed to execute your command`。设备探测与装包必须在系统「终端」或 DevEco 内置 Terminal 中执行。
- SDK 里的 `hdc` 是 HiShell 变体，`-s` 参数会报 `Unsupport option [s], please try command in HiShell`。

## 签名

未签名 HAP 必须用华为信任的证书和 Profile 签名后才能装到零售鸿蒙手机。

> 自己用 `openssl` 生成的自签证书只能用于 OpenHarmony 设备或已预置根证书的环境，
> 普通 HarmonyOS 手机不信任。普通手机请使用 DevEco 自动签名，或 AGC 的调试/内部测试 Profile。

### 方法 A：DevEco Studio 自动签名（推荐）

1. 用 DevEco Studio 打开 `apps/ClashMate`
2. `File → Project Structure → Project → Signing Configs`
3. 勾选自动生成签名，登录华为账号
4. 连接手机，直接 Run，或 Build 出已签名 HAP

DevEco 会自动创建调试证书、带设备 UDID 的 Profile 并完成签名。

### 方法 B：`hap-sign-tool.jar` 命令行签名

适合已有 `.p12` / `.cer` / `.p7b`，或需要在 CI 中签名的场景。工具位于 SDK 的
`toolchains/lib` 目录：

```powershell
java -jar "C:\path\to\hap-sign-tool.jar" sign-app -mode localSign `
  -keyAlias "<别名>" -signAlg SHA256withECDSA `
  -appCertFile "<app.cer>" -profileFile "<profile.p7b>" `
  -inFile "entry-default-unsigned.hap" -keystoreFile "<app.p12>" `
  -outFile "clashmate-signed.hap" `
  -keyPwd "<key密码>" -keystorePwd "<store密码>" -signCode "1"
```

- `-appCertFile`：应用签名证书链（终端证书 → 中间 CA → 根证书）
- `-profileFile`：**已签名**的 `.p7b`，不是未签名的 profile JSON
- `-profileFile` 中的 `bundle-name` 必须与 `com.dafeiyu.clashmate` 一致
- 调试 Profile 必须包含目标设备的 UDID
- `-signCode 1` 开启 HAP 代码签名
- 密码填实际密码，不是 `build-profile.json5` 里的加密串
- 需要 JDK 17+（DevEco 自带 JBR 即可）

签名后可用官方工具校验：

```powershell
java -jar hap-sign-tool.jar verify-app -inFile .\clashmate-signed.hap ^
  -outCertChain out.cer -outProfile out.p7b
```

工具源码与完整参数：<https://github.com/openharmony/developtools_hapsigner>

### 方法 C：第三方工具

以下工具可减少手工步骤，但均为第三方项目，使用前请自行审查源码与 Release，不要把正式证书或主华为账号交给不可信工具。

- **hpack**（Python，内测签名/分发，需自己的 `.cer` / `.p7b` / `.p12`）：<https://github.com/iHongRen/hpack>
- **鸿蒙安装助手 / hap-installer**（Windows GUI，登录华为账号后一键签名安装，使用公共调试身份）：<https://github.com/amw1933/hap-installer>
- **小白调试助手 / auto-installer**（多平台安装/调试）：<https://github.com/likuai2010/auto-installer>

### 签名会过期

手机端不会自动续期签名。证书/Profile 到期前需在 DevEco 或 AGC 重新签发，再重新构建、安装：

- 用同一个 `.p12` 密钥重签：`hdc install -r` 可覆盖安装，数据保留
- DevEco 重新生成新密钥：签名变化，只能先卸载再安装，App 数据会丢失
- 证书/Profile 过期后，安装或更新可能被系统拒绝

## 安装到鸿蒙手机

1. 手机开启 `设置 → 关于手机 → 软件版本` 连点进入开发者模式
2. 开启 `USB 调试`，用数据线连接电脑并授权
3. 确认设备在线：

```powershell
hdc list targets
```

4. 安装已签名 HAP：

```powershell
hdc install .\clashmate-signed.hap
```

5. 启动：

```powershell
hdc shell aa start -a EntryAbility -b com.dafeiyu.clashmate
```

如果设备上存在用**其他证书**签名的同名应用（包括旧包名版本），需要先卸载，卸载会清空数据：

```powershell
hdc uninstall com.dafeiyu.clashmate
```

安装成功后打开 App，首次连接 VPN 时系统会弹出授权提示，必须允许才能建立 TUN。
然后在“配置”页导入你自己的订阅或配置文件，选中并连接即可。

## 安装到鸿蒙电脑

流程与手机基本一致，差别在于设备侧的准备：

1. `设置 → 关于本机 → 软件版本` 连点 7 次开启开发者模式，**重启**
2. 重启后进 `设置 → 系统 → 开发者选项`，打开 `USB 调试` 与 `无线调试`
   - USB 调试只支持机身**右侧** Type-C 口
   - 本机自装自调时用无线调试，`hdc tconn 127.0.0.1:<端口>` 连接回环地址
3. 在系统「终端」中执行（普通应用沙箱没有 `hdc` / `bm` 权限）：

```bash
hdc list targets
hdc shell bm get -u        # 读出本机 UDID，用于登记进调试 Profile
hdc install -r <signed.hap>
```

4. 已在手机上登记过 UDID 的 Profile **不能**直接装到电脑上，需要把电脑 UDID 一起写进同一个 Profile 重新签名（见[坑 5](#坑-5调试-profile-按-udid-白名单放行)）。

> `2in1` 设备会以默认的 `phone` 类型登记进 Profile，这对装机没有影响——
> 调试 Profile 的 `debug-info` 只有 UDID 列表，不含设备类型字段。

## 首次使用

1. 打开 App，进入“配置”
2. 添加你**合法拥有**的订阅链接或本地配置文件
3. 选中配置，返回首页点击连接，允许系统 VPN 授权
4. 在“代理”页切换分组/节点，必要时测速
5. 不使用时及时断开

本仓库不附带任何订阅、节点或示例服务器。

## 目录结构

```text
apps/ClashMate/            HarmonyOS 应用工程（ArkTS + NAPI）
apps/ClashMate-cmfa/       上游并行工程（如不使用可忽略）
apps/ClashMate/entry/src/main/cpp/types/libentry/
                           NAPI 类型包声明（ohpm 依赖解析需要）
native/bridge/             Go 桥接层，编译成 libmihomo.so
tools/                     构建与环境检查脚本
third_party/               上游版本锁定，不含上游源码（mihomo 需自行 clone）
workspace.json             仓库元数据（SDK 版本、deviceTypes）
```

> 仓库只保留源代码与构建脚本：不包含签名证书、密钥、Profile、密码、已签名 HAP、
> 订阅链接或 token；也不包含任何本机绝对路径、设备型号或设备 UDID。
> `libmihomo.so` 通过脚本从源码编译，不提交到仓库。

## 版本与上游

- 上游参考：Clash Meta for Android `2.11.36`（commit 见 `third_party/LOCK.json`）
- 内核：mihomo `3f27ef39f8c96bbfbc8b0b9bb10f5c9ef60149d8`
- 鸿蒙实现上游：<https://github.com/levinrinco/Clash-Mate-for-HarmonyOS>
- 版本规则：`2.11.36.1` 对应 CMFA `2.11.36`；鸿蒙侧修复递增为 `.2`、`.3`，同时递增 `versionCode`

## 已知限制

- **内核库必须用带 TLSDESC 补丁的工具链编译**，否则 `dlopen` 报 `initial-exec TLS resolves to dynamic definition`，表现为「点连接就失败、且不弹 VPN 授权框」。详见[构建避坑记录](#构建避坑记录)的坑 1
- 代理页通过 `127.0.0.1:9090` 的 REST 读取内核状态，依赖配置中的 `external-controller`
- 分组名带 `/` 时 REST 路径会被拆开，切换可能失败
- 多任务界面“一键清理”不会断连；**单独上滑** App 卡片仍会杀进程并断连，这是系统行为
- App 被强杀、未走生命周期时，桌面卡片可能短暂保留旧状态；点一下卡片会自愈
- IPv6 需要运营商网络和上游节点支持，可在 `设置 → 网络 → 允许 IPv6` 关闭
- 个别 IPv6 目标可能因上游节点或规则不通，以实际目标为准
- **鸿蒙电脑（`2in1`）**：已声明 `2in1` 支持并可安装运行，UI 与内核均正常；`VpnExtensionAbility` 在 PC 端的授权与 TUN 建立流程与手机不完全一致，请以实际设备为准。若系统侧不放行第三方 VPN 扩展，可退化为「手机端连接 + 开启允许局域网 + PC 指向代理端口」的方案
- **签名**：调试证书/Profile 会过期（通常 1 年），续期时若更换密钥，只能卸载重装，App 数据会丢失

## 隐私与安全

- App 不包含统计、广告或遥测 SDK，不会把使用数据上传给作者
- 订阅地址、配置、日志仅保存在本机应用沙箱内
- 代理流量由你选择的服务器处理，**不经过作者的服务器**；作者无法访问、记录或存储你的流量
- 请勿在 Issue、截图、日志或提交中暴露订阅链接、token、证书、私钥、密码、设备 UDID
- 发现安全问题请通过仓库的私密渠道联系维护者，不要在公开 Issue 中贴敏感信息

## 贡献

欢迎提交 Issue 和 Pull Request。提交前请确保：

- 不包含任何证书、密码、token、订阅链接、个人路径
- 不包含构建产物（`build/`、`.hvigor/`、`.cxx/`、`libmihomo.so`）
- 说明修改目的，并保持 GPL-3.0 兼容

## 许可证

[GPL-3.0](LICENSE)。

内核 [mihomo](https://github.com/MetaCubeX/mihomo) 与 sing/sing-tun 为 GPL-3.0，
gVisor 为 Apache-2.0，图标等第三方资源说明见 [NOTICE](NOTICE)。

“Clash”“Clash Meta”“Clash Mate”等名称归其各自权利人所有。GPL-3.0 仅授予版权许可，不授予商标权。

## 免责声明

使用本软件即表示你已阅读并同意 [DISCLAIMER.md](DISCLAIMER.md)。
作者不提供任何 VPN/代理服务，不对你的使用行为及后果承担责任。
