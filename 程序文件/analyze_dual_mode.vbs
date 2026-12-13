Option Explicit

Dim app, desktop, project, design

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")

WScript.Echo "DUAL_ANALYSIS_START=" & Now
design.Analyze "Setup1"
project.Save
WScript.Echo "DUAL_ANALYSIS_DONE=" & Now
