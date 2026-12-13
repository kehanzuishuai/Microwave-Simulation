Option Explicit

Dim app, desktop, project, design, editor, fields, fso
Dim designName, prefix, solutionName, quantityName, folderName
Dim frequency, outputDir, width, height, geomType, objectName
Dim phase, frame, plotName, outputPath, intrinsicVar
Dim geomInfo, volumeSettings, surfaceSettings, faces
Dim scaleMin, scaleMax, arrowSize, arrowMapSize

If WScript.Arguments.Count < 11 Then
    WScript.Echo "Usage: export_field_animation_frames.vbs <design> <prefix> <solution> <quantity> <folder> <frequency> <outDir> <width> <height> <Volume|Surface> <objectName>"
    WScript.Quit 1
End If

designName = WScript.Arguments(0)
prefix = WScript.Arguments(1)
solutionName = WScript.Arguments(2)
quantityName = WScript.Arguments(3)
folderName = WScript.Arguments(4)
frequency = WScript.Arguments(5)
outputDir = WScript.Arguments(6)
width = CInt(WScript.Arguments(7))
height = CInt(WScript.Arguments(8))
geomType = WScript.Arguments(9)
objectName = WScript.Arguments(10)
If WScript.Arguments.Count >= 13 Then
    scaleMin = CStr(WScript.Arguments(11))
    scaleMax = CStr(WScript.Arguments(12))
End If
If WScript.Arguments.Count >= 14 Then
    arrowSize = CStr(WScript.Arguments(13))
End If
If WScript.Arguments.Count >= 15 Then
    arrowMapSize = LCase(CStr(WScript.Arguments(14))) = "true"
End If

Set fso = CreateObject("Scripting.FileSystemObject")
If Not fso.FolderExists(outputDir) Then
    CreateFolderRecursive outputDir
End If

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign(designName)
Set editor = design.SetActiveEditor("3D Modeler")
Set fields = design.GetModule("FieldsReporter")

If LCase(geomType) = "surface" Then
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

For frame = 0 To 35
    phase = frame * 10
    plotName = prefix & "_Ph" & CStr(phase)
    intrinsicVar = "Freq='" & frequency & "' Phase='" & CStr(phase) & "deg'"
    outputPath = fso.BuildPath(outputDir, prefix & "_" & Right("000" & CStr(frame), 3) & ".png")

    On Error Resume Next
    fields.DeleteFieldPlot Array(plotName)
    On Error GoTo 0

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
        ApplyFolderScale fields, folderName, scaleMin, scaleMax, arrowSize, arrowMapSize
    End If

    fields.ExportPlotImageWithViewToFile outputPath, folderName, plotName, width, height, ""
    fields.DeleteFieldPlot Array(plotName)
    WScript.Echo "FRAME=" & frame & " PHASE=" & phase
Next

Sub CreateFolderRecursive(folderPath)
    If fso.FolderExists(folderPath) Then
        Exit Sub
    End If
    Dim parentPath
    parentPath = fso.GetParentFolderName(folderPath)
    If Len(parentPath) > 0 And Not fso.FolderExists(parentPath) Then
        CreateFolderRecursive parentPath
    End If
    fso.CreateFolder folderPath
End Sub

Sub ApplyFolderScale(fieldsModule, targetFolder, minValue, maxValue, fixedArrowSize, mapArrowSize)
    If Len(fixedArrowSize) > 0 Then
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
                "m_nLevels:=", 18), _
            Array("NAME:Arrow3DSettings", _
                "ArrowType:=", 1, _
                "ArrowMapSize:=", mapArrowSize, _
                "ArrowMapColor:=", True, _
                "ShowArrowTail:=", True, _
                "ArrowSize:=", CDbl(fixedArrowSize)))
    Else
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
    End If
End Sub
