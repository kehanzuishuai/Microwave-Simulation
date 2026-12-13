Option Explicit

Dim app, desktop, project, design, solutions, mode
Dim names, modes, magnitudes, phases

If WScript.Arguments.Count < 1 Then
    WScript.Echo "Usage: set_sources.vbs <single_P1P2_0|single_P1P2_180|dual_P3M1|dual_P3M2>"
    WScript.Quit 1
End If

mode = WScript.Arguments(0)
Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()

Select Case mode
    Case "single_P3"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        names = Array("NAME:Names", "P1", "P2", "P3")
        modes = Array("NAME:Modes", 1, 1, 1)
        magnitudes = Array("NAME:Magnitudes", "0W", "0W", "1W")
        phases = Array("NAME:Phases", "0deg", "0deg", "0deg")
    Case "single_P1P2_0"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        names = Array("NAME:Names", "P1", "P2", "P3")
        modes = Array("NAME:Modes", 1, 1, 1)
        magnitudes = Array("NAME:Magnitudes", "0.5W", "0.5W", "0W")
        phases = Array("NAME:Phases", "0deg", "0deg", "0deg")
    Case "single_P1P2_180"
        Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
        names = Array("NAME:Names", "P1", "P2", "P3")
        modes = Array("NAME:Modes", 1, 1, 1)
        magnitudes = Array("NAME:Magnitudes", "0.5W", "0.5W", "0W")
        phases = Array("NAME:Phases", "0deg", "180deg", "0deg")
    Case "dual_P3M1"
        Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
        names = Array("NAME:Names", "P1", "P1", "P2", "P2", "P3", "P3")
        modes = Array("NAME:Modes", 1, 2, 1, 2, 1, 2)
        magnitudes = Array("NAME:Magnitudes", "0W", "0W", "0W", "0W", "1W", "0W")
        phases = Array("NAME:Phases", "0deg", "0deg", "0deg", "0deg", "0deg", "0deg")
    Case "dual_P3M2"
        Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
        names = Array("NAME:Names", "P1", "P1", "P2", "P2", "P3", "P3")
        modes = Array("NAME:Modes", 1, 2, 1, 2, 1, 2)
        magnitudes = Array("NAME:Magnitudes", "0W", "0W", "0W", "0W", "0W", "1W")
        phases = Array("NAME:Phases", "0deg", "0deg", "0deg", "0deg", "0deg", "0deg")
    Case Else
        WScript.Echo "Unknown source mode: " & mode
        WScript.Quit 2
End Select

Set solutions = design.GetModule("Solutions")
solutions.EditSources "TotalFields", names, modes, magnitudes, phases, False
project.Save
WScript.Echo "SOURCES_SET=" & mode
