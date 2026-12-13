Option Explicit

Dim app, desktop, project, design, editor

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")

On Error Resume Next
editor.Delete Array("NAME:Selections", "Selections:=", "E_Cut_Slab")
On Error GoTo 0

editor.CreateBox Array( _
    "NAME:BoxParameters", _
    "XPosition:=", "-35mm", "YPosition:=", "-35mm", "ZPosition:=", "5.03mm", _
    "XSize:=", "92.86mm", "YSize:=", "57.86mm", "ZSize:=", "0.10mm", _
    "WhichAxis:=", "Z"), Array( _
    "NAME:Attributes", "Name:=", "E_Cut_Slab", "Flags:=", "", _
    "Color:=", "(220, 220, 220)", "Transparency:=", 0.5, _
    "PartCoordinateSystem:=", "Global", "UDMId:=", "", _
    "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

project.Save
WScript.Echo "CUT_SLAB_CREATED"
