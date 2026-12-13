Option Explicit

Dim app, desktop, project, design, editor, outputPath, plotName

If WScript.Arguments.Count < 1 Then
    WScript.Echo "Usage: export_current_view.vbs <output-png>"
    WScript.Quit 1
End If

outputPath = WScript.Arguments(0)
If WScript.Arguments.Count >= 2 Then
    plotName = WScript.Arguments(1)
End If
Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.GetActiveDesign()
Set editor = design.SetActiveEditor("3D Modeler")

On Error Resume Next
If Len(plotName) > 0 Then
    editor.ShowObjects Array("MainGuide", "P1", "P2", "P3", plotName)
End If
editor.FitAll
On Error GoTo 0

editor.ExportModelImageToFile outputPath, 1920, 1080, Array( _
    "NAME:SaveImageParams", _
    "ShowAxis:=", "True", _
    "ShowGrid:=", "False", _
    "ShowRuler:=", "True", _
    "ShowRegion:=", "False", _
    "Selections:=", "")

WScript.Echo "IMAGE=" & outputPath
