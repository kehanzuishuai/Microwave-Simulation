Option Explicit

Dim app, desktop, project, design, fields

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set fields = design.GetModule("FieldOverlays")

fields.CreateFieldPlot Array( _
    "NAME:Mag_E_script_test", _
    "SolutionName:=", "Setup1 : LastAdaptive", _
    "UserSpecifyName:=", 0, _
    "UserSpecifyFolder:=", 0, _
    "QuantityId:=", 2, _
    "PlotFolder:=", "E Field", _
    "StreamlinePlot:=", False, _
    "AdjacentSidePlot:=", False, _
    "FullModelPlot:=", False, _
    "IntrinsicVar:=", "Freq:='10GHz' Phase='0deg'", _
    "FieldPlotGeometry:=", Array(1, 64, 0, 1, 6), _
    "PlotOnSurfaceOnly:=", False)

WScript.Echo "FIELD_PLOT_CREATED"
