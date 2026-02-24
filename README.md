# kLottieView

本组件是基于 [Kuikly 扩展原生View](https://kuikly.tds.qq.com/DevGuide/expand-native-ui.html) 对 airbnb 的开源组件 [lottie](http://airbnb.io/lottie) 的跨端封装，适用于 `Kuikly` 工程中使用。

## 支持平台

| 平台 | 底层实现 |
|------|----------|
| **Android** | [airbnb/lottie-android](https://github.com/airbnb/lottie-android) |
| **iOS** | [airbnb/lottie-ios](https://github.com/airbnb/lottie-ios) |
| **HarmonyOS** | [@ohos/lottie](https://ohpm.openharmony.cn/#/cn/detail/@ohos%2Flottie) |

## 1. 简介

kLottieView 是对 airbnb 的开源组件 [lottie](http://airbnb.io/lottie) 的 [Kuikly 扩展 View](https://kuikly.tds.qq.com/DevGuide/expand-native-ui.html) 封装，支持播放 Adobe After Effects 的导出动画。


## 2. API 文档

### 属性 (Attributes)

| 属性名 | 类型 | 默认值 | 说明 |
|--------|------|--------|------|
| `src` | String | - | Lottie JSON 文件路径 |
| `imagePath` | String | - | 图片资源路径（用于包含图片的 Lottie 动画）|
| `autoPlay` | Boolean | `true` | 是否自动播放 |
| `loop` | Boolean | `true` | 是否循环播放 |

### 方法 (Methods)

| 方法名 | 参数 | 说明 |
|--------|------|------|
| `play()` | - | 从头开始播放 |
| `pause()` | - | 暂停播放 |
| `resume()` | - | 恢复播放 |
| `progress(ratio: Float)` | `ratio`: 0.0 ~ 1.0 | 跳转到指定进度 |

### 事件 (Events)

| 事件名 | 回调参数 | 说明 |
|--------|----------|------|
| `onAnimationLoaded` | - | 动画资源加载完成 |
| `onAnimationLoadFailed` | - | 动画资源加载失败 |
| `onAnimationUpdate` | `{ "value": Float }` | 动画播放进度更新（0.0 ~ 1.0）|
| `onAnimationRepeat` | - | 动画循环播放一次 |
| `onAnimationComplete` | - | 动画播放完成（非循环模式）|



## 4. 快速入门

### 4.1 跨端层配置

#### Android/iOS 端 (build.gradle.kts)

在 `shared/build.gradle.kts` 的 `commonMain` 中添加 kLottieView 依赖：

首先在项目根目录的 `settings.gradle.kts` 中配置 Maven 仓库：

```kotlin
dependencyResolutionManagement {
    repositories {
        // 腾讯 Maven 镜像仓库
        maven {
            url = uri("https://mirrors.tencent.com/nexus/repository/maven-tencent/")
        }
        mavenCentral()
    }
}
```

然后在 `shared/build.gradle.kts` 中添加依赖：

```kotlin
kotlin {
    sourceSets {
        val commonMain by getting {
            dependencies {
                // ... 其他依赖
                
                // kLottieView - Lottie 动画组件
                implementation("com.tencent.kuiklybase:kLottieView:1.0.0")
            }
        }
    }
}
```

#### HarmonyOS 端 (build.ohos.gradle.kts)

在 `shared/build.ohos.gradle.kts` 中为 `ohosArm64Main` 添加专用依赖：

```kotlin
kotlin {
    // ohosArm64 专用依赖配置
    val ohosArm64Main by sourceSets.getting {
        dependencies {
            // kLottieView - Lottie 动画组件 (仅 Ohos)
            implementation("com.tencent.kuiklybase:kLottieView:1.0.0-ohos")
        }
    }
}
```

### 4.2 Android 端配置

#### 1. 添加原生依赖

在 `androidApp/build.gradle.kts` 中添加：

```kotlin
dependencies {
    // kLottieView - Lottie 动画组件
    implementation("com.tencent.kuiklybase:kLottieViewAndroid:1.0.0")
    implementation("com.airbnb.android:lottie:6.4.0")
}
```

#### 2. 组件注册

在 `KuiklyRenderActivity` 或 `KuiklyRenderViewBaseDelegatorDelegate` 实现类中注册：

```kotlin
import com.kuikly.lottieview_android.AndroidLottieView

class KuiklyRenderActivity : AppCompatActivity(), KuiklyRenderViewBaseDelegatorDelegate {

    override fun registerExternalRenderView(kuiklyRenderExport: IKuiklyRenderExport) {
        super.registerExternalRenderView(kuiklyRenderExport)
        with(kuiklyRenderExport) {
            // 注册 Lottie 动画组件
            renderViewExport(AndroidLottieView.COMPONENT_NAME, { context ->
                AndroidLottieView(context)
            })
        }
    }
    
    // ... 其他代码
}
```

#### 3. 资源放置

Android 端的 Lottie JSON 文件放在 `assets` 目录下：

```
shared/
└── src/
    └── commonMain/
        └── assets/
            └── common/
                └── chatbot.json  # Lottie JSON 文件
```

> ⚠️ 需要确保 `build.gradle.kts` 中配置了 assets 资源目录：
> ```kotlin
> android {
>     sourceSets {
>         named("main") {
>             assets.srcDirs("src/commonMain/assets")
>         }
>     }
> }
> ```

### 4.3 iOS 端配置

#### 1. 添加原生依赖

在 `iosApp/Podfile` 中添加：

```ruby  
  # kLottieView - Lottie 动画组件
  pod 'KuiklyLottieView', :git => 'https://github.com/Kuikly-contrib/KuiklyLottieView.git', :tag => '1.0.0'
```

#### 2. 安装依赖

```bash
cd iosApp
pod install
```

#### 3. 组件注册

iOS 端通过 CocoaPods 集成 `KuiklyLottieView` 后，组件会**自动注册**，无需手动在原生代码中添加注册逻辑。

#### 4. 资源放置

iOS 端的 Lottie JSON 文件通过 CocoaPods 自动打包：

在 `shared/build.gradle.kts` 的 cocoapods 配置中添加：

```kotlin
cocoapods {
    // ... 其他配置
    
    // 确保 assets 资源被打包
    extraSpecAttributes["resources"] = "['src/commonMain/assets/**']"
}
```

资源文件放置位置与 Android 相同：

```
shared/
└── src/
    └── commonMain/
        └── assets/
            └── common/
                └── chatbot.json
```

### 4.4 HarmonyOS 端配置

#### 1. 添加原生依赖

在 `ohosApp/entry/oh-package.json5` 中添加：

```json5
{
  "dependencies": {
    "@kuikly-open/render": "2.7.0",
    "@ohos/lottie": "2.0.11",
    "kLottieViewOhos": "file:../kLottieViewOhos",
    // ... 其他依赖
  }
}
```

在 `ohosApp/build-profile.json5` 的 `modules` 数组中添加：

```json5
{
  "modules": [
    // ... 其他模块
    {
      "name": "kLottieViewOhos",
      "srcPath": "./kLottieViewOhos",
      "targets": [
        {
          "name": "default",
          "applyToProducts": ["default"]
        }
      ]
    }
  ]
}
```

#### 2. 安装依赖

```bash
cd ohosApp
/Applications/DevEco-Studio.app/Contents/tools/ohpm/bin/ohpm install --all
```

#### 3. 组件注册

在 `KuiklyViewDelegate.ets` 中注册：

```typescript
import {
  IKuiklyViewDelegate,
  KRRenderViewExportCreator
} from '@kuikly-open/render';
import { KTLottieViewImpl } from 'kLottieViewOhos';

export class KuiklyViewDelegate extends IKuiklyViewDelegate {
  getCustomRenderViewCreatorRegisterMap(): Map<string, KRRenderViewExportCreator> {
    const map: Map<string, KRRenderViewExportCreator> = new Map();
    // 注册 LottieView 组件
    map.set(KTLottieViewImpl.VIEW_NAME, () => new KTLottieViewImpl());
    return map;
  }
}
```

#### 4. 资源放置

**HarmonyOS 端资源路径规则**

鸿蒙端的 Lottie JSON 文件必须放在 `resources/rawfile/` 目录下：

```
ohosApp/
└── entry/
    └── src/
        └── main/
            └── resources/
                └── rawfile/
                    └── common/          # ← 与 src 属性的路径对应
                        └── chatbot.json # ← Lottie JSON 文件
```

> **重要**：跨端代码中 `src("common/chatbot.json")` 的路径必须与 `rawfile` 目录下的相对路径一致。

## 5. 跨端代码使用

### 基础用法

```kotlin
import com.kuikly.kuiklylottie.LottieView

LottieView {
    attr {
        size(300f, 300f)
        src("common/chatbot.json")  // 资源相对路径
        autoPlay(true)
        loop(true)
    }
}
```

### 完整用法（带事件）

```kotlin
import com.kuikly.kuiklylottie.LottieView

LottieView {
    attr {
        size(300f, 300f)
        src("common/chatbot.json")
        autoPlay(true)
        loop(true)
    }
    event {
        onAnimationLoaded {
            println("Lottie 动画加载完成")
        }
        onAnimationLoadFailed {
            println("Lottie 动画加载失败")
        }
        onAnimationUpdate { progress ->
            println("动画进度: $progress")
        }
        onAnimationRepeat {
            println("动画循环播放")
        }
        onAnimationComplete {
            println("动画播放完成")
        }
    }
}
```

### 控制播放

```kotlin
var lottieRef: LottieView? = null

LottieView {
    lottieRef = this
    attr {
        size(300f, 300f)
        src("common/chatbot.json")
        autoPlay(false)  // 关闭自动播放
        loop(false)
    }
}

// 播放
lottieRef?.play()

// 暂停
lottieRef?.pause()

// 恢复播放
lottieRef?.resume()

// 跳转到指定进度 (0.0 ~ 1.0)
lottieRef?.progress(0.5f)
```

---

## 6. 资源放置规范

### 总览

| 平台 | 资源目录 | 示例路径 |
|------|----------|----------|
| **Android** | `shared/src/commonMain/assets/` | `assets/common/chatbot.json` |
| **iOS** | `shared/src/commonMain/assets/` | `assets/common/chatbot.json` |
| **HarmonyOS** | `ohosApp/entry/src/main/resources/rawfile/` | `rawfile/common/chatbot.json` |

### Android & iOS（共用资源）

```
shared/
└── src/
    └── commonMain/
        └── assets/
            └── common/
                └── chatbot.json
```

### HarmonyOS（独立资源）

```
ohosApp/
└── entry/
    └── src/
        └── main/
            └── resources/
                └── rawfile/
                    └── common/
                        └── chatbot.json
```

>  **注意**：HarmonyOS 端的 rawfile 资源需要使用 `resourceManager.getRawFileContent()` API。kLottieViewOhos 模块已实现此逻辑。




---

## 常见问题与解决方案

### 通用问题

#### 1. 动画不显示

**可能原因**：
- 资源文件路径不正确
- 未注册组件
- 依赖未正确添加

**排查步骤**：
1. 检查 `src` 属性的路径是否与实际文件路径一致
2. 确认组件已在原生端注册
3. 确认跨端层和原生层都添加了正确的依赖

### Android 端问题

#### 1. 找不到 AndroidLottieView 类

**解决方案**：确保添加了 kLottieViewAndroid 依赖：
```kotlin
implementation("com.tencent.kuiklybase:kLottieViewAndroid:1.0.0")
```

### iOS 端问题

#### 1. pod install 失败

**解决方案**：
```bash
cd iosApp
pod repo update
pod install
```

### HarmonyOS 端问题

#### 1. 动画不显示，日志显示 "file load failed"

**日志示例**：
```
dir:/data/storage/el1/bundle/entry/resources/resfile not exist
file load failed
```

**原因**：Lottie JSON 文件路径不正确，或使用了旧的文件系统 API。

**解决方案**：
1. 确认文件放置在 `resources/rawfile/` 目录下
2. 确认 `src` 属性的路径与 rawfile 目录下的相对路径一致
3. 使用最新版本的 kLottieViewOhos 模块

#### 2. 模块依赖错误："Inconsistent Dep Names"

**解决方案**：确保本地模块的 `oh-package.json5` 中 `name` 字段与 entry 的依赖名称一致：

```json5
// kLottieViewOhos/oh-package.json5
{
  "name": "kLottieViewOhos",  // ← 必须一致
}
```

#### 3. 模块找不到："File Not Found"

**解决方案**：
```bash
cd ohosApp
rm -rf .hvigor oh-package-lock.json5 entry/oh-package-lock.json5 oh_modules entry/oh_modules
/Applications/DevEco-Studio.app/Contents/tools/ohpm/bin/ohpm install --all
```

---

## 开发指引
### 工程说明

1. 本工程通过 Kuikly 模板工程创建。在模板工程基础上，将 Kuikly 扩展组件所需要的跨端模块、各 Native View 模块按独立模块组织，发布独立产物，供业务共享集成。
2. 本工程 kLottieView 模块，采用 Ohos 单独配置编译链方案。即，安卓/iOS 制品编译链，通过 `kLottieView/build.gradle.kts` 构建，Ohos 制品通过 `kLottieView/build.ohos.gradle.kts` 构建。

### 工程目录结构

```
KuiklyLottieView/
├── LICENSE
├── README.md
├── androidApp/                    # kLottieView Android 使用示例
├── build.gradle.kts               # Android/iOS 根构建脚本
├── build.ohos.gradle.kts          # Ohos 根构建脚本
├── buildSrc/
├── gradle/
├── gradle.properties
├── gradlew
├── gradlew.bat
├── h5App/
├── iosApp/                        # kLottieView iOS 使用示例
├── kLottieView/                   # kLottieView 跨端 Kuikly 侧实现
├── kLottieViewAndroid/            # Android 侧原生实现
├── kLottieViewIOS/                # iOS 侧原生实现
├── KuiklyLottieView.podspec
├── kLottieViewOhos/               # Ohos 侧原生实现
├── miniApp/
├── ohosApp/                       # kLottieView HarmonyOS 使用示例
├── package.json
├── settings.gradle.kts
├── settings.ohos.gradle.kts
└── shared/                        # Kuikly 跨端侧使用 kLottieView Demo 示例
```

---

## 版本发布

本组件已发布到各平台标准仓库。如果开发者需要发布到自己私仓，可参考本节指引发布。

### kLottieView 模块

#### Android/iOS 跨端产物发布

1. 配置发布仓库：

   修改 `build.gradle.kts` 发布仓库配置
```kotlin
publishing {
    repositories {
        mavenLocal()
        // 发布到 build/repo 目录
        // maven {
        //     url = uri(layout.buildDirectory.dir("repo"))
        // }
    }
}
```

2. 配置 maven 发布所需参数环境变量

   参考 `KotlinbuildVar.kt`
```kotlin
fun MavenPublication.signPublicationIfKeyPresent(project: Project) {
    val keyId = getSensitiveProperty(project, "signing_keyId")
    val secretKey = getSensitiveProperty(project, "signing_secretKey")
    val password = getSensitiveProperty(project, "signing_password")
    println("signPublicationIfKeyPresent keyId: $keyId, password: $password, secretKey: $secretKey")
    if (!secretKey.isNullOrBlank()) {
        project.extensions.configure<SigningExtension>("signing") {
            useInMemoryPgpKeys(keyId, secretKey, password)
            sign(this@signPublicationIfKeyPresent)
        }
    }
}
```

3. 配置发布版本：`MavenConfig.VERSION`

4. 运行 kLottieView 模块的 publish 任务

#### Ohos 跨端产物发布

1. 配置发布仓库

   修改 `build.ohos.gradle.kts` 发布仓库配置

2. 配置 maven 发布所需参数环境变量（同上一步）

3. 配置发布版本：`MavenConfig.VERSION_OHOS`

   > 注意：Ohos 跨端产物必须独立版本号，如本工程是在版本号后增加 `-ohos` 标识。如果不独立版本号，在运行上一步安卓/iOS 跨端产物发布后，再运行 Ohos 发布脚本，则分两次发布会引起 maven 元数据混乱。

4. 运行发布脚本

```bash
./gradlew -c settings.ohos.gradle.kts :kLottieView:publish
```

### kLottieViewAndroid 模块发布

1. 参考 kLottieViewAndroid 模块，在模块目录下，新建 `publish.gradle` 发布脚本

2. `build.gradle.kts` 引用该发布脚本

```kotlin
apply(from = "./publish.gradle")
```

3. 配置发布仓库
```kotlin
publishing {
    repositories {
        mavenLocal()
        // maven {
        //     url = layout.buildDirectory.dir("repo")
        // }
    }
}
```

4. 配置发布版本和发布制品

   - `version = MavenConfig.VERSION`
   - `MavenConfig.ANDROID_PUBLISH_ARTIFACT_ID`
   - `artifact("$buildDir/outputs/aar/kLottieViewAndroid-release.aar")`

5. 运行 kLottieViewAndroid 模块的 publish 任务

### KuiklyLottieView（iOS）模块发布

1. 配置发布版本

   修改 `KuiklyLottieView.podspec` 的 `spec.version` 版本

2. 运行发布脚本

```bash
pod trunk push KuiklyLottieView.podspec
```

### kLottieViewOhos 模块发布

1. 配置发布版本

   修改 kLottieViewOhos 模块下 `oh-package.json5` 的 `version` 字段

2. 构建 kLottieViewOhos Har 包

   选中 kLottieViewOhos 模块，在 DevEco IDE 的 Build 菜单下，选择 Make Module 'kLottieViewOhos'

3. 运行发布脚本

```bash
ohpm publish <HAR包路径>  # 默认 build/default/outputs/default/kLottieViewOhos.har
```

---

