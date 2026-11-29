# Tern 插件合集

这里收集了各种用途的 [Tern](https://stencil.so/tern) 自制小插件。每个插件单独打包，按需安装。

## 插件

| 插件 | 用途 | 使用条件 |
| --- | --- | --- |
| [`omp-workspace`](plugins/omp-workspace/) | 收到 [Oh My Pi fork](https://github.com/shoucandanghehe/oh-my-pi) 在打开或关闭原生工作区窗格时发出的通知后，均分该标签页的窗格，保留当前焦点。后台标签页等切回时再均分。 | **需要搭配该 fork 使用。** 插件装在显示工作区的 Tern 客户端上。 |
| [`omp-wsl`](plugins/omp-wsl/) | 通过 `WSLENV` 将 `TERN_PANE`、`TERN_PANE_SOCKET`、`TERN_WINDOW_KEY` 和 `LOCALAPPDATA` 从 Windows 转发给 WSL，并将 `LOCALAPPDATA` 转换为 WSL 路径。 | 装在启动 WSL 窗格的 Windows Tern 上。变量转发可独立使用；fork 的原生工作区会读取窗格信息，并可用 `LOCALAPPDATA` 定位 Windows Tern CLI。 |
| [`pwsh-default`](plugins/pwsh-default/) | 当 Tern 为新窗格启动的程序名是 `powershell.exe` 时，改用 `C:\Program Files\PowerShell\7\pwsh.exe`，保留原有启动参数。 | 独立使用，与 OMP 无关。需在 Windows 上将 PowerShell 7 安装到该路径。 |

`omp-workspace` 也让 TPS 挂件跟随 Tern 的 **Font** 设置，聊天正文和模型名继续使用 **UI font**。这条样式需要 OMP 的 `tps-status.ts` 为实时流光和结算文本设置 `role: "omp.widget.tps"`。

## 安装

在运行 Tern 的系统上打开终端，进入本项目目录，执行所需的安装命令。使用 Windows 版 Tern 时，请在 Windows 侧执行命令。

```sh
tern plugin install ./plugins/omp-workspace
tern plugin install ./plugins/omp-wsl
tern plugin install ./plugins/pwsh-default
```

安装后用 `tern plugin list` 查看插件状态。`omp-wsl` 和 `pwsh-default` 在新开的窗格中生效。更新已安装的副本时，在对应的安装命令末尾加 `--force`。

## 本地开发

用 `tern plugin link ./plugins/插件名` 直接加载源码目录，保存后 Tern 会自动重新加载。也可以用 `tern plugin reload 插件名` 手动重载。更多命令见 [Tern 插件 CLI 文档](https://docs.stencil.so/tern/reference/cli.html)。
