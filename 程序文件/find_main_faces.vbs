Option Explicit

Dim app, desktop, project, design, editor, faces, i

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")
faces = editor.GetFaceIDs("MainGuide")

For i = 0 To UBound(faces)
    WScript.Echo "FACE=" & faces(i) & " AREA=" & editor.GetFaceArea(faces(i))
Next
