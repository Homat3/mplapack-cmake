# MPLAPACK - CMake 版本

MPLAPACK 是一个基于 BLAS 和 LAPACK 基础结构的多精度线性代数包。
该软件包已全面转换为 C++ 编程语言，并适配了多种高精度库，包括 GMP、MPFR 和 QD。
这一特性使用户能够选择最适合自己需求的库。

本项目是基于 [nakatamaho/mplapack](https://github.com/nakatamaho/mplapack) 开发的CMake版本，
专门针对Windows平台支持DLL编译。（原仓库使用Docker和Makefile构建系统）

## 主要特点

* 配置相对简单，支持Windows平台下的DLL编译
* 使用CMake构建系统，更易于集成到现代C++项目中
* 保留了原始MPLAPACK的所有功能（详情可见原仓库）：
  * MPBLAS：所有BLAS例程都可以用多精度算术完成
  * MPLAPACK：除混合精度例程外，所有LAPACK例程都可以用多精度算术完成
  * 线性方程求解
  * 线性最小二乘(LLS)问题
  * 广义线性最小二乘(LSE和GLM)问题
  * 标准特征值和奇异值问题
  * 对称特征值问题(SEP)
  * 非对称特征值问题(NEP)
  * 奇异值分解(SVD)
  * 广义特征值和奇异值问题
  * 广义对称定特征值问题(GSEP)
  * 广义非对称特征值问题(GNEP)
  * 广义奇异值分解(GSVD)

## 支持的多精度库和浮点格式

* MPFR + MPC (任意精度，具有IEEE类似的舍入模式)
* GMP (任意精度)
* double (binary64)
* DD, QD (DD≈binary128, QD≈binary256)
* _Float128 (binary128)
* _Float64x (double的扩展精度，仅限Intel CPU)

## 构建说明

该项目使用CMake构建系统。你可以直接使用生成好的Release，或者按照下面的步骤自己构建。

### 1. 安装 MSYS2
1. 从 https://www.msys2.org/ 下载 64 位安装程序并安装（假设你装到了 D:\MSYS2\）。
2. 打开 **MSYS2 MSYS** 终端，运行以下命令更新核心包（首次运行后可能需要关闭终端并重新打开）：
   ```bash
   pacman -Syuu   # 重复执行直到没有更新为止
   ```
3. 打开 **MSYS2 MinGW‑64** 终端（`mingw64.exe`），该终端会把 64 位工具链加入 `PATH`。

### 2. 安装工具链和依赖库
在 **MSYS2 MinGW‑64** 终端中执行：
```bash
# 2.1 安装工具链（gcc、g++、make 等）
pacman -S --needed mingw-w64-x86_64-toolchain
```

### 3. 配置使用 MSYS2
这里我以 CLion 为例，其他IDE应该差不多，反正就是把C++的编译器配置成刚才安装的 MSYS2 的 MinGW‑64 就行
1. 打开 **设置 → 构建、执行、部署 → 工具链**，添加一个新工具链，命名自己看着命名。
2. 设置路径（如果你的 MSYS2 安装位置不同，要相应修改）：
   这里的话其实你只需要把工具集那一栏填成 `D:\Msys64\mingw64` （注意这是个文件夹路径），后面 CLion 它就自动检测出来了。
  - C 编译器: `D:\MSYS2\mingw64\bin\gcc.exe`
  - C++ 编译器: `D:\MSYS2\mingw64\bin\g++.exe`
  - Make: `D:\MSYS2\mingw64\bin\mingw32-make.exe`
  - 调试器: `D:\MSYS2\mingw64\bin\gdb.exe`
3. 点击 **应用**。
4. 再进入 **设置 → 构建、执行、部署 → CMake**，将 **工具链** 下拉框切换为你刚才新加的那个，然后重新构建一下CMake。

### 4. 构建项目
1. 加载项目根目录的CMakeLists.txt后，选择 Build DLL 配置，目标选择 qd 先构建一次 qd 依赖库，然后选择 MplaPack 进行构建。
2. 编译完成后，在cmake-build-xxx目录下会生成一个名为 `bin`, `lib` 和 `include` 三个文件夹，这三个文件夹就是以后调用时所需的主要库相应的头文件，另外还有external\qd_install\bin\libqd-0.dll也是需要的。
3. 这些东西的使用说明见 Release 中。

## 许可证

本项目遵循与原始MPLAPACK相同的许可条款，详见[COPYING](COPYING)文件。

## 作者

* 原始作者：Nakata Maho <maho@riken.jp>
* CMake版本维护者：Infinomat

## 致谢

原始MPLAPACK项目的开发得到了RIKEN、日本学术振兴会等机构的支持，详情见原仓库。