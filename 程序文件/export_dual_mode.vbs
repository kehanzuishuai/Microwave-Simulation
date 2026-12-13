Option Explicit

Dim app, desktop, project, design, reportModule
Dim outDir, solution, dbExpr, phaseExpr, realExpr, imagExpr

outDir = "C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\results"
solution = "Setup1 : Sweep14"

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
desktop.RestoreWindow
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("DualMode_13p5_to_14p5GHz")
Set reportModule = design.GetModule("ReportSetup")

dbExpr = Array( _
    "dB(S(P1:1,P1:1))", "dB(S(P2:1,P1:1))", "dB(S(P3:1,P1:1))", _
    "dB(S(P1:2,P1:1))", "dB(S(P2:2,P1:1))", "dB(S(P3:2,P1:1))", _
    "dB(S(P1:1,P2:1))", "dB(S(P2:1,P2:1))", "dB(S(P3:1,P2:1))", _
    "dB(S(P1:2,P2:1))", "dB(S(P2:2,P2:1))", "dB(S(P3:2,P2:1))", _
    "dB(S(P1:1,P3:1))", "dB(S(P2:1,P3:1))", "dB(S(P3:1,P3:1))", _
    "dB(S(P1:2,P3:1))", "dB(S(P2:2,P3:1))", "dB(S(P3:2,P3:1))", _
    "dB(S(P1:1,P1:2))", "dB(S(P2:1,P1:2))", "dB(S(P3:1,P1:2))", _
    "dB(S(P1:2,P1:2))", "dB(S(P2:2,P1:2))", "dB(S(P3:2,P1:2))", _
    "dB(S(P1:1,P2:2))", "dB(S(P2:1,P2:2))", "dB(S(P3:1,P2:2))", _
    "dB(S(P1:2,P2:2))", "dB(S(P2:2,P2:2))", "dB(S(P3:2,P2:2))", _
    "dB(S(P1:1,P3:2))", "dB(S(P2:1,P3:2))", "dB(S(P3:1,P3:2))", _
    "dB(S(P1:2,P3:2))", "dB(S(P2:2,P3:2))", "dB(S(P3:2,P3:2))")

phaseExpr = Array( _
    "ang_deg(S(P1:1,P1:1))", "ang_deg(S(P2:1,P1:1))", "ang_deg(S(P3:1,P1:1))", _
    "ang_deg(S(P1:2,P1:1))", "ang_deg(S(P2:2,P1:1))", "ang_deg(S(P3:2,P1:1))", _
    "ang_deg(S(P1:1,P1:2))", "ang_deg(S(P2:1,P1:2))", "ang_deg(S(P3:1,P1:2))", _
    "ang_deg(S(P1:2,P1:2))", "ang_deg(S(P2:2,P1:2))", "ang_deg(S(P3:2,P1:2))", _
    "ang_deg(S(P1:1,P2:1))", "ang_deg(S(P2:1,P2:1))", "ang_deg(S(P3:1,P2:1))", _
    "ang_deg(S(P1:2,P2:1))", "ang_deg(S(P2:2,P2:1))", "ang_deg(S(P3:2,P2:1))", _
    "ang_deg(S(P1:1,P3:1))", "ang_deg(S(P2:1,P3:1))", "ang_deg(S(P3:1,P3:1))", _
    "ang_deg(S(P1:2,P3:1))", "ang_deg(S(P2:2,P3:1))", "ang_deg(S(P3:2,P3:1))", _
    "ang_deg(S(P1:1,P2:2))", "ang_deg(S(P2:1,P2:2))", "ang_deg(S(P3:1,P2:2))", _
    "ang_deg(S(P1:2,P2:2))", "ang_deg(S(P2:2,P2:2))", "ang_deg(S(P3:2,P2:2))", _
    "ang_deg(S(P1:1,P3:2))", "ang_deg(S(P2:1,P3:2))", "ang_deg(S(P3:1,P3:2))", _
    "ang_deg(S(P1:2,P3:2))", "ang_deg(S(P2:2,P3:2))", "ang_deg(S(P3:2,P3:2))")

realExpr = Array( _
    "re(S(P1:1,P1:1))", "re(S(P2:1,P1:1))", "re(S(P3:1,P1:1))", _
    "re(S(P1:2,P1:1))", "re(S(P2:2,P1:1))", "re(S(P3:2,P1:1))", _
    "re(S(P1:1,P1:2))", "re(S(P2:1,P1:2))", "re(S(P3:1,P1:2))", _
    "re(S(P1:2,P1:2))", "re(S(P2:2,P1:2))", "re(S(P3:2,P1:2))", _
    "re(S(P1:1,P2:1))", "re(S(P2:1,P2:1))", "re(S(P3:1,P2:1))", _
    "re(S(P1:2,P2:1))", "re(S(P2:2,P2:1))", "re(S(P3:2,P2:1))", _
    "re(S(P1:1,P3:1))", "re(S(P2:1,P3:1))", "re(S(P3:1,P3:1))", _
    "re(S(P1:2,P3:1))", "re(S(P2:2,P3:1))", "re(S(P3:2,P3:1))", _
    "re(S(P1:1,P2:2))", "re(S(P2:1,P2:2))", "re(S(P3:1,P2:2))", _
    "re(S(P1:2,P2:2))", "re(S(P2:2,P2:2))", "re(S(P3:2,P2:2))", _
    "re(S(P1:1,P3:2))", "re(S(P2:1,P3:2))", "re(S(P3:1,P3:2))", _
    "re(S(P1:2,P3:2))", "re(S(P2:2,P3:2))", "re(S(P3:2,P3:2))")

imagExpr = Array( _
    "im(S(P1:1,P1:1))", "im(S(P2:1,P1:1))", "im(S(P3:1,P1:1))", _
    "im(S(P1:2,P1:1))", "im(S(P2:2,P1:1))", "im(S(P3:2,P1:1))", _
    "im(S(P1:1,P1:2))", "im(S(P2:1,P1:2))", "im(S(P3:1,P1:2))", _
    "im(S(P1:2,P1:2))", "im(S(P2:2,P1:2))", "im(S(P3:2,P1:2))", _
    "im(S(P1:1,P2:1))", "im(S(P2:1,P2:1))", "im(S(P3:1,P2:1))", _
    "im(S(P1:2,P2:1))", "im(S(P2:2,P2:1))", "im(S(P3:2,P2:1))", _
    "im(S(P1:1,P3:1))", "im(S(P2:1,P3:1))", "im(S(P3:1,P3:1))", _
    "im(S(P1:2,P3:1))", "im(S(P2:2,P3:1))", "im(S(P3:2,P3:1))", _
    "im(S(P1:1,P2:2))", "im(S(P2:1,P2:2))", "im(S(P3:1,P2:2))", _
    "im(S(P1:2,P2:2))", "im(S(P2:2,P2:2))", "im(S(P3:2,P2:2))", _
    "im(S(P1:1,P3:2))", "im(S(P2:1,P3:2))", "im(S(P3:1,P3:2))", _
    "im(S(P1:2,P3:2))", "im(S(P2:2,P3:2))", "im(S(P3:2,P3:2))")

CreateCsv reportModule, "Dual_SParams_dB", solution, dbExpr, outDir & "\Dual_SParams_dB.csv"
CreateCsv reportModule, "Dual_SParams_phase", solution, phaseExpr, outDir & "\Dual_SParams_phase_deg.csv"
CreateCsv reportModule, "Dual_SParams_real", solution, realExpr, outDir & "\Dual_SParams_real.csv"
CreateCsv reportModule, "Dual_SParams_imag", solution, imagExpr, outDir & "\Dual_SParams_imag.csv"

project.Save
WScript.Echo "DUAL_EXPORT_DONE=" & outDir

Sub CreateCsv(oReport, reportName, solutionName, expressions, fileName)
    On Error Resume Next
    oReport.DeleteReports Array(reportName)
    On Error GoTo 0

    oReport.CreateReport reportName, "Modal Solution Data", "Rectangular Plot", solutionName, _
        Array("Domain:=", "Sweep"), Array("Freq:=", Array("All")), _
        Array("X Component:=", "Freq", "Y Component:=", expressions), Array()
    oReport.ExportToFile reportName, fileName
    WScript.Echo "CSV=" & fileName
End Sub
