Option Explicit

Dim app, desktop, project, design, editor, fields
Dim designName, plotName, solutionName, quantityName, folderName
Dim intrinsicVar, outputPath, geomType, objectName, width, height, viewOrientation
Dim geomInfo, volumeSettings, surfaceSettings, faces
Dim scaleMin, scaleMax

If WScript.Arguments.Count < 11 Then
WScript.Echo "Usage: export_field_plot.vbs <design> <plotName> <solution> <quantity> <folder> <intrinsic> <output> <width> <height> <Volume|Surface> <objectName> [viewOrientation]"
    WScript.Quit 1
End If

designName = WScript.Arguments(0)
plotName = WScript.Arguments(1)
solutionName = WScript.Arguments(2)
quantityName = WScript.Arguments(3)
folderName = WScript.Arguments(4)
intrinsicVar = WScript.Arguments(5)
outputPath = WScript.Arguments(6)
width = CInt(WScript.Arguments(7))
height = CInt(WScript.Arguments(8))
geomType = WScript.Arguments(9)
objectName = WScript.Arguments(10)
If WScript.Arguments.Count >= 12 Then
    viewOrientation = WScript.Arguments(11)
End If
If WScript.Arguments.Count >= 14 Then
    scaleMin = CStr(WScript.Arguments(12))
    scaleMax = CStr(WScript.Arguments(13))
End If

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign(designName)
Set editor = design.SetActiveEditor("3D Modeler")
Set fields = design.GetModule("FieldsReporter")

On Error Resume Next
If LCase(geomType) = "surface" Then
    editor.HideObjects Array("MainGuide")
    editor.ShowObjects Array(objectName)
Else
    editor.ShowObjects Array("MainGuide")
End If
On Error GoTo 0

On Error Resume Next
fields.DeleteFieldPlot Array(plotName)
On Error GoTo 0

If LCase(geomType) = "face" Then
    geomInfo = Array(1, "Surface", "FacesList", 1, objectName)
ElseIf LCase(geomType) = "surfaceobject" Then
    faces = editor.GetFaceIDs(objectName)
    geomInfo = Array(1, "Surface", "FacesList", 1, CStr(faces(0)))
ElseIf LCase(geomType) = "surface" Then
    faces = editor.GetFaceIDs(objectName)
    geomInfo = Array(1, "Surface", "FacesList", 1, CStr(faces(0)))
Else
    geomInfo = Array(1, "Volume", "ObjList", 1, objectName)
End If

volumeSettings = Array( _
    "NAME:PlotOnVolumeSettings", _
    "PlotIsoSurface:=", True, _
    "PointSize:=", 1, _
    "Refinement:=", 0, _
    "CloudSpacing:=", 0.5, _
    "CloudMinSpacing:=", -1, _
    "CloudMaxSpacing:=", -1, _
    Array("NAME:Arrow3DSpacingSettings", _
        "ArrowUniform:=", True, _
        "ArrowSpacing:=", 4.0, _
        "MinArrowSpacing:=", 0, _
        "MaxArrowSpacing:=", 0), _
    "EnableGaussianSmoothing:=", False)

surfaceSettings = Array( _
    "NAME:PlotOnSurfaceSettings", _
    "Filled:=", True, _
    "IsoValType:=", "Fringe", _
    "SmoothShade:=", True, _
    "AddGrid:=", False, _
    "MapTransparency:=", True, _
    "Transparency:=", 0, _
    "ArrowUniform:=", True, _
    "ArrowSpacing:=", 0.1, _
    "GridColor:=", Array(255, 255, 255))

If LCase(geomType) = "volume" Then
    fields.CreateFieldPlot Array( _
        "NAME:" & plotName, _
        "SolutionName:=", solutionName, _
        "QuantityName:=", quantityName, _
        "PlotFolder:=", folderName, _
        "UserSpecifyName:=", 0, _
        "UserSpecifyFolder:=", 0, _
        "IntrinsicVar:=", intrinsicVar, _
        "PlotGeomInfo:=", geomInfo, _
        "FilterBoxes:=", Array(0), _
        volumeSettings), "Field"
Else
    fields.CreateFieldPlot Array( _
        "NAME:" & plotName, _
        "SolutionName:=", solutionName, _
        "QuantityName:=", quantityName, _
        "PlotFolder:=", folderName, _
        "UserSpecifyName:=", 0, _
        "UserSpecifyFolder:=", 0, _
        "IntrinsicVar:=", intrinsicVar, _
        "PlotGeomInfo:=", geomInfo, _
        "FilterBoxes:=", Array(0), _
        surfaceSettings), "Field"
End If

If Len(scaleMax) > 0 Then
    ApplyFolderScale fields, folderName, scaleMin, scaleMax
End If

On Error Resume Next
editor.CreatePoint Array( _
    "NAME:PointParameters", _
    "PointX:=", "0", "PointY:=", "0", "PointZ:=", "0"), Array( _
    "NAME:Attributes", "Name:=", "TempClearSelection", _
    "Color:=", "(143, 175, 143)")
editor.Delete Array("NAME:Selections", "Selections:=", "TempClearSelection")
On Error GoTo 0

fields.ExportPlotImageWithViewToFile outputPath, folderName, plotName, width, height, viewOrientation
WScript.Echo "FIELD_IMAGE=" & outputPath

Sub ApplyFolderScale(fieldsModule, targetFolder, minValue, maxValue)
    fieldsModule.SetPlotFolderSettings targetFolder, Array( _
        "NAME:FieldsPlotSettings", _
        "Real Time mode:=", True, _
        Array("NAME:ColorMaPSettings", _
            "ColorMapType:=", "Spectrum", _
            "SpectrumType:=", "Rainbow", _
            "UniformColor:=", Array(127, 255, 255), _
            "RampColor:=", Array(255, 127, 127)), _
        Array("NAME:Scale3DSettings", _
            "minvalue:=", CDbl(minValue), _
            "maxvalue:=", CDbl(maxValue), _
            "log:=", False, _
            "dB:=", False, _
            "ScaleType:=", 1, _
            "m_nLevels:=", 18))
End Sub
