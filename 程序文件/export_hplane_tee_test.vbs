Option Explicit

Dim app, desktop, project, design, reportModule
Dim outDir, solution

outDir = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\results"
solution = "Setup1 : Sweep1"

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set reportModule = design.GetModule("ReportSetup")

CreateCsv reportModule, "SParams_dB", "Rectangular Plot", solution, _
    Array("dB(S(P1,P1))", "dB(S(P2,P1))", "dB(S(P3,P1))", _
          "dB(S(P1,P2))", "dB(S(P2,P2))", "dB(S(P3,P2))", _
          "dB(S(P1,P3))", "dB(S(P2,P3))", "dB(S(P3,P3))"), _
    outDir & "\SParams_dB.csv"

CreateCsv reportModule, "SParams_phase", "Rectangular Plot", solution, _
    Array("ang_deg(S(P1,P1))", "ang_deg(S(P2,P1))", "ang_deg(S(P3,P1))", _
          "ang_deg(S(P1,P2))", "ang_deg(S(P2,P2))", "ang_deg(S(P3,P2))", _
          "ang_deg(S(P1,P3))", "ang_deg(S(P2,P3))", "ang_deg(S(P3,P3))"), _
    outDir & "\SParams_phase_deg.csv"

CreateCsv reportModule, "SParams_real", "Rectangular Plot", solution, _
    Array("re(S(P1,P1))", "re(S(P2,P1))", "re(S(P3,P1))", _
          "re(S(P1,P2))", "re(S(P2,P2))", "re(S(P3,P2))", _
          "re(S(P1,P3))", "re(S(P2,P3))", "re(S(P3,P3))"), _
    outDir & "\SParams_real.csv"

CreateCsv reportModule, "SParams_imag", "Rectangular Plot", solution, _
    Array("im(S(P1,P1))", "im(S(P2,P1))", "im(S(P3,P1))", _
          "im(S(P1,P2))", "im(S(P2,P2))", "im(S(P3,P2))", _
          "im(S(P1,P3))", "im(S(P2,P3))", "im(S(P3,P3))"), _
    outDir & "\SParams_imag.csv"

CreateCsv reportModule, "PowerBalance_P1", "Rectangular Plot", solution, _
    Array("mag(S(P1,P1))^2+mag(S(P2,P1))^2+mag(S(P3,P1))^2"), _
    outDir & "\PowerBalance_P1.csv"

CreateCsv reportModule, "PowerBalance_P2", "Rectangular Plot", solution, _
    Array("mag(S(P1,P2))^2+mag(S(P2,P2))^2+mag(S(P3,P2))^2"), _
    outDir & "\PowerBalance_P2.csv"

CreateCsv reportModule, "PowerBalance_P3", "Rectangular Plot", solution, _
    Array("mag(S(P1,P3))^2+mag(S(P2,P3))^2+mag(S(P3,P3))^2"), _
    outDir & "\PowerBalance_P3.csv"

project.Save
WScript.Echo "EXPORT_DONE=" & outDir

Sub CreateCsv(oReport, reportName, plotType, solutionName, expressions, fileName)
    On Error Resume Next
    oReport.DeleteReports Array(reportName)
    On Error GoTo 0

    oReport.CreateReport reportName, "Modal Solution Data", plotType, solutionName, _
        Array("Domain:=", "Sweep"), Array("Freq:=", Array("All")), _
        Array("X Component:=", "Freq", "Y Component:=", expressions), Array()
    oReport.ExportToFile reportName, fileName
    WScript.Echo "CSV=" & fileName
End Sub
