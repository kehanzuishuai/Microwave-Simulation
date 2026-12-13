# Microwave-Simulation
Major Assignment on Concise Microwave Theory – School of Electronic Engineering, Xidian University 西安电子科技大学电子工程学院简明微波大作业

## WR-90 矩形波导 H 面 T 型接头

用 HFSS 2022 R2 分析功率分配、相干合成和高次模转换。波导口面为 22.86 mm × 10.16 mm，P1、P2 是直通端，P3 是支臂。

| 10 GHz 双端同相激励 | 10 GHz 双端反相激励 |
| :---: | :---: |
| ![同相电场](仿真文件/仿真动图/02_10GHz_P1P2_0deg_E.gif) | ![反相电场](仿真文件/仿真动图/03_10GHz_P1P2_180deg_E.gif) |

两端各输入 0.5 W，同相时支臂输出 0.667 W，反相时仅剩 14.93 μW。升至 14 GHz 后，从支臂输入主模，约 71.98% 的入射功率由两条直通臂的第二模带走。

### 打开工程

下载完整仓库并解压，用 HFSS 打开 [主工程](仿真文件/HPlaneTee_WR90_Reconstructed_v3.aedt)。同名的 .aedtresults 文件夹需与主工程放在同一目录。

- [仿真动图](仿真文件/仿真动图) · [仿真原图](仿真文件/仿真原图) · [数据分析图表](仿真文件/数据分析图表)
- [散射参数与收敛数据](仿真文件/仿真数据) · [建模、导出及绘图脚本](程序文件)

### 重绘图表

在 Windows 下，从仓库根目录运行以下命令。脚本读取已导出的数据并更新图表和收敛图。

```powershell
python -m pip install numpy matplotlib
python "程序文件/报告图表.py"
```

部分 HFSS 自动化和 MATLAB 脚本沿用建模时的本地路径。运行前请调整工作目录、软件路径及中间文件位置。
