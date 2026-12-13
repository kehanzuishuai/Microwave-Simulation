Option Explicit

Dim app, desktop, project, design
Dim projectPath, designName

projectPath = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\HPlaneTee_WR90_Reconstructed.aedt"
designName = "SingleMode_8p2_to_12p4GHz"

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow
Set project = desktop.GetActiveProject()
If project Is Nothing Then
    Set project = desktop.OpenProject(projectPath)
End If
Set design = project.SetActiveDesign(designName)

WScript.Echo "ANALYSIS_START=" & Now
design.Analyze "Setup1"
project.Save
WScript.Echo "ANALYSIS_DONE=" & Now
