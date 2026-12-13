Option Explicit

Dim app, desktop, project, design, fields
Dim designName, folderName, plotName, outputPath

designName = WScript.Arguments(0)
folderName = WScript.Arguments(1)
plotName = WScript.Arguments(2)
outputPath = WScript.Arguments(3)

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign(designName)
Set fields = design.GetModule("FieldsReporter")

fields.UpdateAllFieldsPlots
fields.ExportPlotImageWithViewToFile outputPath, folderName, plotName, 1600, 900, "isometric"
WScript.Echo "REEXPORTED=" & outputPath
