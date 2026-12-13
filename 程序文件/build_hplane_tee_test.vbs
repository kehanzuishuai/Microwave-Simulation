Option Explicit

Dim app, desktop, project, design, editor, boundary, setupModule
Dim outProject, designName, port1Faces, port2Faces, port3Faces
Dim port1Obj, port2Obj, port3Obj

outProject = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\HPlaneTee_WR90_Reconstructed_v3.aedt"
designName = "SingleMode_8p2_to_12p4GHz"

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow

Set project = desktop.NewProject("HPlaneTee_WR90_Reconstructed_v3")
project.InsertDesign "HFSS", designName, "DrivenModal", ""
Set design = project.SetActiveDesign(designName)
Set editor = design.SetActiveEditor("3D Modeler")

editor.SetModelUnits Array( _
    "NAME:Units Parameter", _
    "Units:=", "mm", _
    "Rescale:=", False)

' Main guide: x=-35mm..57.86mm, y=0..22.86mm, z=0..10.16mm.
editor.CreateBox Array( _
    "NAME:BoxParameters", _
    "XPosition:=", "-35mm", "YPosition:=", "0mm", "ZPosition:=", "0mm", _
    "XSize:=", "92.86mm", "YSize:=", "22.86mm", "ZSize:=", "10.16mm", _
    "WhichAxis:=", "Z"), Array( _
    "NAME:Attributes", _
    "Name:=", "MainGuide", "Flags:=", "", "Color:=", "(170, 210, 235)", _
    "Transparency:=", 0.35, "PartCoordinateSystem:=", "Global", _
    "UDMId:=", "", "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

' H-plane branch: y=-35mm..1mm to overlap the main guide before uniting.
editor.CreateBox Array( _
    "NAME:BoxParameters", _
    "XPosition:=", "0mm", "YPosition:=", "-35mm", "ZPosition:=", "0mm", _
    "XSize:=", "22.86mm", "YSize:=", "36mm", "ZSize:=", "10.16mm", _
    "WhichAxis:=", "Z"), Array( _
    "NAME:Attributes", _
    "Name:=", "HBranch", "Flags:=", "", "Color:=", "(170, 210, 235)", _
    "Transparency:=", 0.35, "PartCoordinateSystem:=", "Global", _
    "UDMId:=", "", "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

editor.Unite Array( _
    "NAME:Selections", "Selections:=", "MainGuide,HBranch"), Array( _
    "NAME:UniteParameters", "KeepOriginals:=", False)

' Wave-port sheets.
editor.CreateRectangle Array( _
    "NAME:RectangleParameters", "IsCovered:=", True, _
    "XStart:=", "-35mm", "YStart:=", "0mm", "ZStart:=", "0mm", _
    "Width:=", "22.86mm", "Height:=", "10.16mm", "WhichAxis:=", "X"), Array( _
    "NAME:Attributes", "Name:=", "P1", "Flags:=", "", "Color:=", "(255, 80, 80)", _
    "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", _
    "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

editor.CreateRectangle Array( _
    "NAME:RectangleParameters", "IsCovered:=", True, _
    "XStart:=", "57.86mm", "YStart:=", "0mm", "ZStart:=", "0mm", _
    "Width:=", "22.86mm", "Height:=", "10.16mm", "WhichAxis:=", "X"), Array( _
    "NAME:Attributes", "Name:=", "P2", "Flags:=", "", "Color:=", "(80, 200, 120)", _
    "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", _
    "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

editor.CreateRectangle Array( _
    "NAME:RectangleParameters", "IsCovered:=", True, _
    "XStart:=", "0mm", "YStart:=", "-35mm", "ZStart:=", "0mm", _
    "Width:=", "10.16mm", "Height:=", "22.86mm", "WhichAxis:=", "Y"), Array( _
    "NAME:Attributes", "Name:=", "P3", "Flags:=", "", "Color:=", "(80, 130, 255)", _
    "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", _
    "MaterialValue:=", """vacuum""", "SolveInside:=", True, _
    "IsMaterialEditable:=", True, "UseMaterialAppearance:=", False, _
    "IsLightweight:=", False)

Set boundary = design.GetModule("BoundarySetup")

' Mode 1 integration lines align the TE10 electric field with +Z.
boundary.AssignWavePort Array( _
    "NAME:P1", "Objects:=", Array("P1"), "NumModes:=", 1, _
    "UseLineModeAlignment:=", False, "RenormalizeAllTerminals:=", True, _
    "DoDeembed:=", False, _
    "Modes:=", Array( _
        "NAME:Mode1", "ModeNum:=", 1, "UseIntLine:=", True, _
        "IntLine:=", Array( _
            "NAME:IntLine", _
            "Start:=", Array("-35mm", "11.43mm", "0mm"), _
            "End:=", Array("-35mm", "11.43mm", "10.16mm")), _
        "AlignmentGroup:=", 0, "CharImp:=", "Zwave"), _
    "ShowReporterFilter:=", False, "ReporterFilter:=", Array(True), _
    "UseAnalyticAlignment:=", False)

boundary.AssignWavePort Array( _
    "NAME:P2", "Objects:=", Array("P2"), "NumModes:=", 1, _
    "UseLineModeAlignment:=", False, "RenormalizeAllTerminals:=", True, _
    "DoDeembed:=", False, _
    "Modes:=", Array( _
        "NAME:Mode1", "ModeNum:=", 1, "UseIntLine:=", True, _
        "IntLine:=", Array( _
            "NAME:IntLine", _
            "Start:=", Array("57.86mm", "11.43mm", "0mm"), _
            "End:=", Array("57.86mm", "11.43mm", "10.16mm")), _
        "AlignmentGroup:=", 0, "CharImp:=", "Zwave"), _
    "ShowReporterFilter:=", False, "ReporterFilter:=", Array(True), _
    "UseAnalyticAlignment:=", False)

boundary.AssignWavePort Array( _
    "NAME:P3", "Objects:=", Array("P3"), "NumModes:=", 1, _
    "UseLineModeAlignment:=", False, "RenormalizeAllTerminals:=", True, _
    "DoDeembed:=", False, _
    "Modes:=", Array( _
        "NAME:Mode1", "ModeNum:=", 1, "UseIntLine:=", True, _
        "IntLine:=", Array( _
            "NAME:IntLine", _
            "Start:=", Array("11.43mm", "-35mm", "0mm"), _
            "End:=", Array("11.43mm", "-35mm", "10.16mm")), _
        "AlignmentGroup:=", 0, "CharImp:=", "Zwave"), _
    "ShowReporterFilter:=", False, "ReporterFilter:=", Array(True), _
    "UseAnalyticAlignment:=", False)

Set setupModule = design.GetModule("AnalysisSetup")
setupModule.InsertSetup "HfssDriven", Array( _
    "NAME:Setup1", "Frequency:=", "10GHz", "AdaptMultipleFreqs:=", False, _
    "PortsOnly:=", False, "MaxDeltaS:=", "0.02", "UseMatrixConv:=", False, _
    "MaximumPasses:=", 12, "MinimumPasses:=", 1, "MinimumConvergedPasses:=", 1, _
    "PercentRefinement:=", 30, "IsEnabled:=", True, "BasisOrder:=", 1, _
    "DoLambdaRefine:=", True, "DoMaterialLambda:=", True, "SetLambdaTarget:=", False, _
    "Target:=", 0.3333, "UseMaxTetIncrease:=", False, "PortAccuracy:=", 2, _
    "UseABCOnPort:=", False, "SetPortMinMaxTri:=", False, "UseDomains:=", False, _
    "UseIterativeSolver:=", False, "SaveRadFieldsOnly:=", False, "SaveAnyFields:=", True, _
    "UseMLFMM:=", False, "LambdaTargetForIESolver:=", 0.15, _
    "UseDefaultLambdaTgtForIESolver:=", True)

setupModule.InsertFrequencySweep "Setup1", Array( _
    "NAME:Sweep1", "IsEnabled:=", True, "RangeType:=", "LinearCount", _
    "RangeStart:=", "8.2GHz", "RangeEnd:=", "12.4GHz", "RangeCount:=", 43, _
    "Type:=", "Discrete", "SaveFields:=", True, "SaveRadFields:=", False)

project.SaveAs outProject, True
WScript.Echo "PROJECT_SAVED=" & outProject
WScript.Echo "DESIGN_CREATED=" & design.GetName()
WScript.Echo "READY_FOR_ANALYSIS"
