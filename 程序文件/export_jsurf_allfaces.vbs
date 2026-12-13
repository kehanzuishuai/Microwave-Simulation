Option Explicit

Dim app, desktop, project, design, editor, fields

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")
Set fields = design.GetModule("FieldsReporter")

On Error Resume Next
fields.DeleteFieldPlot Array("Jsurf_AllFaces")
On Error GoTo 0

fields.CreateFieldPlot Array( _
    "NAME:Jsurf_AllFaces", _
    "SolutionName:=", "Setup1 : LastAdaptive", _
    "QuantityName:=", "Mag_Jsurf", _
    "PlotFolder:=", "Jsurf", _
    "UserSpecifyName:=", 0, _
    "UserSpecifyFolder:=", 0, _
    "IntrinsicVar:=", "Freq='10GHz' Phase='0deg'", _
    "PlotGeomInfo:=", Array(1, "Surface", "FacesList", 10, _
        "38", "37", "40", "7", "62", "8", "63", "10", "11", "12"), _
    "FilterBoxes:=", Array(0), _
    Array("NAME:PlotOnSurfaceSettings", _
        "Filled:=", True, _
        "IsoValType:=", "Fringe", _
        "SmoothShade:=", True, _
        "AddGrid:=", False, _
        "MapTransparency:=", True, _
        "Transparency:=", 0, _
        "ArrowUniform:=", True, _
        "ArrowSpacing:=", 0.1, _
        "GridColor:=", Array(255, 255, 255))), "Field"

fields.ExportPlotImageWithViewToFile "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\final_figures\static\10GHz_AllFaces_Jsurf.png", "Jsurf", "Jsurf_AllFaces", 1600, 900, "isometric"
WScript.Echo "JSURF_ALL_FACES"
