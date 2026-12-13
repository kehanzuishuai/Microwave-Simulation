Option Explicit

Dim app, desktop, project, design, editor, outFile

outFile = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\results\HPlaneTee_Model.png"

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")

On Error Resume Next
editor.ShowObjects Array("MainGuide", "P1", "P2", "P3")
editor.FitAll
On Error GoTo 0

editor.ExportModelImageToFile outFile, 1400, 900, Array( _
    "NAME:SaveImageParams", _
    "ShowAxis:=", "True", _
    "ShowGrid:=", "False", _
    "ShowRuler:=", "True", _
    "ShowRegion:=", "False", _
    "Selections:=", "")

WScript.Echo "MODEL_IMAGE=" & outFile
