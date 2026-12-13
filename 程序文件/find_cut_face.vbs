Option Explicit

Dim app, desktop, project, design, editor
Dim faces, i, id, center, area, bestId, bestArea, bestZ

Set app = CreateObject("Ansoft.ElectronicsDesktop")
Set desktop = app.GetAppDesktop()
Set project = desktop.GetActiveProject()
Set design = project.SetActiveDesign("SingleMode_8p2_to_12p4GHz")
Set editor = design.SetActiveEditor("3D Modeler")
faces = editor.GetFaceIDs("E_Cut_Slab")
bestId = -1
bestArea = -1
bestZ = -1

For i = 0 To UBound(faces)
    id = faces(i)
    area = editor.GetFaceArea(id)
    center = editor.GetFaceCenter(id)
    If area >= bestArea Then
        bestId = id
        bestArea = area
        bestZ = center(2)
    End If
    WScript.Echo "FACE=" & id & " AREA=" & area & " CENTER=" & center(0) & "," & center(1) & "," & center(2)
Next

WScript.Echo "BEST_FACE=" & bestId & " AREA=" & bestArea & " Z=" & bestZ
