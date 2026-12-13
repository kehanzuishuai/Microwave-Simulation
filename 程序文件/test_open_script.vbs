Option Explicit

Dim app, desktop, project, design

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.OpenProject("C:\Users\PC\AppData\Local\Temp\hfss_export\HPlaneTee_WR90_Reconstructed_v3.aedt")
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
WScript.Echo "SCRIPT_OPEN_OK=" & design.GetName()
