Option Explicit

Dim app, desktop, project, design, fields

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign(WScript.Arguments(0))
Set fields = design.GetModule("FieldsReporter")

fields.ExportPlotImageToFile WScript.Arguments(3), WScript.Arguments(1), WScript.Arguments(2), ""
WScript.Echo "EXPORTED"
