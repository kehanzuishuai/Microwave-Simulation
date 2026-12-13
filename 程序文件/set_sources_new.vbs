Option Explicit

Dim app, desktop, project, design, solutions, mode

If WScript.Arguments.Count < 1 Then
    WScript.Quit 1
End If

mode = WScript.Arguments(0)
Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()

Select Case mode
    Case "single_P3"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", "1W", "Phase:=", "0deg"), _
            "FieldType:=", "TotalFields")
    Case "single_P1P2_0"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", "0.5W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", "0.5W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            "FieldType:=", "TotalFields")
    Case "single_P1P2_180"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", "0.5W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", "0.5W", "Phase:=", "180deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            "FieldType:=", "TotalFields")
    Case "dual_P3M1"
        Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P1:2", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:2", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", "1W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:2", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            "FieldType:=", "NoIncidentWave")
    Case "dual_P3M2"
        Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P1:2", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P2:2", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", "0W", "Phase:=", "0deg"), _
            Array("Name:=", "P3:2", "Magnitude:=", "1W", "Phase:=", "0deg"), _
            "FieldType:=", "NoIncidentWave")
    Case "dual_P1M1", "dual_P1M2", "dual_P2M1", "dual_P2M2"
        Dim p1m1, p1m2, p2m1, p2m2, p3m1, p3m2
        p1m1 = "0W" : p1m2 = "0W"
        p2m1 = "0W" : p2m2 = "0W"
        p3m1 = "0W" : p3m2 = "0W"
        If mode = "dual_P1M1" Then p1m1 = "1W"
        If mode = "dual_P1M2" Then p1m2 = "1W"
        If mode = "dual_P2M1" Then p2m1 = "1W"
        If mode = "dual_P2M2" Then p2m2 = "1W"
        Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
        Set solutions = design.GetModule("Solutions")
        solutions.EditSources Array( _
            Array("Name:=", "P1:1", "Magnitude:=", p1m1, "Phase:=", "0deg"), _
            Array("Name:=", "P1:2", "Magnitude:=", p1m2, "Phase:=", "0deg"), _
            Array("Name:=", "P2:1", "Magnitude:=", p2m1, "Phase:=", "0deg"), _
            Array("Name:=", "P2:2", "Magnitude:=", p2m2, "Phase:=", "0deg"), _
            Array("Name:=", "P3:1", "Magnitude:=", p3m1, "Phase:=", "0deg"), _
            Array("Name:=", "P3:2", "Magnitude:=", p3m2, "Phase:=", "0deg"), _
            "FieldType:=", "NoIncidentWave")
End Select

project.Save
WScript.Echo "SOURCES_OK=" & mode
