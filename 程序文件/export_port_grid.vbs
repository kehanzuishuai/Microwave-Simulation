Option Explicit

Dim app, desktop, project, design, fields
Dim designName, solutionName, outputPath
Dim plane, boxMin, boxMax, samples

If WScript.Arguments.Count < 4 Then
    WScript.Echo "Usage: export_port_grid.vbs <design> <solution> <plane: P1|P2|P3> <output> [samples]"
    WScript.Quit 1
End If

designName = WScript.Arguments(0)
solutionName = WScript.Arguments(1)
plane = UCase(WScript.Arguments(2))
outputPath = WScript.Arguments(3)

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign(designName)
Set fields = design.GetModule("FieldsReporter")

Select Case plane
    Case "P1"
        boxMin = Array("-35mm", "0mm", "0mm")
        boxMax = Array("-35mm", "22.86mm", "10.16mm")
        samples = Array("1", "161", "81")
    Case "P2"
        boxMin = Array("57.86mm", "0mm", "0mm")
        boxMax = Array("57.86mm", "22.86mm", "10.16mm")
        samples = Array("1", "161", "81")
    Case "P3"
        boxMin = Array("0mm", "-35mm", "0mm")
        boxMax = Array("22.86mm", "-35mm", "10.16mm")
        samples = Array("161", "1", "81")
    Case Else
        WScript.Echo "Unknown plane: " & plane
        WScript.Quit 1
End Select

On Error Resume Next
fields.ClearAllNamedExpr
On Error GoTo 0

fields.EnterQty "E"
fields.ExportOnGrid outputPath, boxMin, boxMax, samples, solutionName, _
    Array("Freq:=", "14GHz", "Phase:=", "0deg"), True, "Cartesian", _
    Array("0", "0", "0"), True

WScript.Echo "PORT_GRID=" & outputPath
