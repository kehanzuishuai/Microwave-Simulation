Option Explicit

Dim app, desktop, project, design, fields
Dim solutionName, outputPath

If WScript.Arguments.Count < 2 Then
    WScript.Echo "Usage: export_cut_grid.vbs <solution> <output>"
    WScript.Quit 1
End If

solutionName = WScript.Arguments(0)
outputPath = WScript.Arguments(1)

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set fields = design.GetModule("FieldsReporter")

On Error Resume Next
fields.ClearAllNamedExpr
On Error GoTo 0

fields.EnterQty "E"
fields.ExportOnGrid outputPath, _
    Array("-35mm", "-35mm", "5.0799mm"), _
    Array("57.86mm", "22.86mm", "5.0801mm"), _
    Array("161", "161", "2"), _
    solutionName, _
    Array("Freq:=", "10GHz", "Phase:=", "0deg"), _
    True, "Cartesian", Array("0", "0", "0"), True

WScript.Echo "CUT_GRID=" & outputPath
