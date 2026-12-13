Option Explicit

Dim app, desktop, project, design, editor

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")

On Error Resume Next
editor.Delete Array("NAME:Selections", "Selections:=", "E_Cut_Z5p08")
On Error GoTo 0

editor.CreateRectangle Array( _
    "NAME:RectangleParameters", "IsCovered:=", True, _
    "XStart:=", "-35mm", "YStart:=", "-35mm", "ZStart:=", "5.08mm", _
    "Width:=", "92.86mm", "Height:=", "57.86mm", "WhichAxis:=", "Z"), Array( _
    "NAME:Attributes", "Name:=", "E_Cut_Z5p08", "Flags:=", "", _
    "Color:=", "(220, 220, 220)", "Transparency:=", 0.5)

project.Save
WScript.Echo "CUT_PLANE_CREATED"
