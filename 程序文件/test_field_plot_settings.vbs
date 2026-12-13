Option Explicit

Dim app, desktop, project, design, fields
Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set fields = design.GetModule("FieldsReporter")

fields.SetFieldPlotSettings "S_TestScaleNoUpdate", Array( _
    "NAME:FieldsPlotSettings", _
    "Real time mode:=", True, _
    Array("NAME:ColorMapSettings", _
        "ColorMapType:=", "Spectrum", _
        "SpectrumType:=", "Rainbow", _
        "UniformColor:=", Array(127, 255, 255), _
        "RampColor:=", Array(255, 127, 127)), _
    Array("NAME:Scale3DSettings", _
        "unit:=", 154, _
        "m_nLevels:=", 18, _
        "m_autoScale:=", False, _
        "minvalue:=", 0, _
        "maxvalue:=", 4500, _
        "log:=", False, _
        "IntrinsicMin:=", 0, _
        "IntrinsicMax:=", 4500, _
        "LimitFieldValuePrecision:=", False, _
        "FieldValuePrecisionDigits:=", 4, _
        "dB:=", False, _
        "ScaleType:=", 0, _
        "ValueNumberFormatTypeAuto:=", 0, _
        "ValueNumberFormatTypeScientific:=", False, _
        "ValueNumberFormatWidth:=", 8, _
        "ValueNumberFormatPrecision:=", 3), _
    Array("NAME:Marker3DSettings", _
        "MarkerType:=", 0, _
        "MarkerMapSize:=", False, _
        "MarkerMapColor:=", False, _
        "MarkerSize:=", 0.25), _
    Array("NAME:Arrow3DSettings", _
        "ArrowType:=", 1, _
        "ArrowMapSize:=", True, _
        "ArrowMapColor:=", True, _
        "ShowArrowTail:=", True, _
        "ArrowSize:=", 0.025, _
        "ArrowMinMagnitude:=", -0.5, _
        "ArrowMaxMagnitude:=", 4500, _
        "ArrowMagnitudeThreshold:=", 0, _
        "ArrowMagnitudeFilteringFlag:=", False, _
        "ArrowMinIntrinsicMagnitude:=", -0.5, _
        "ArrowMaxIntrinsicMagnitude:=", 4500), _
    Array("NAME:DeformScaleSettings", _
        "ShowDeformation:=", True, _
        "MinScaleFactor:=", 0, _
        "MaxScaleFactor:=", 1, _
        "DeformationScale:=", 0, _
        "ShowDeformationOutline:=", False))

fields.ExportPlotImageWithViewToFile "C:\Users\PC\AppData\Local\Temp\hfss_final\test_plotsettings.png", _
    "E Field", "S_TestScaleNoUpdate", 1600, 900, "isometric"
WScript.Echo "FIELD_PLOT_SETTINGS_DONE"
