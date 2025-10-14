Sub FormatSheet()
    '
    ' FormatSheet Macro
    '

    ' Set the width of all columns to 15
    Columns("A:Z").ColumnWidth = 15

    ' Format the first row as a header
    With Rows("1:1")
        .Font.Bold = True
        .Font.Color = RGB(255, 255, 255) ' White text
        .Interior.Color = RGB(0, 0, 0)   ' Black background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit the row height for the header
    Rows("1:1").EntireRow.AutoFit

    ' Format cells with numbers in columns B and C to display two decimal places
    Columns("B:C").Select
    Selection.NumberFormat = "0.00"

    ' Add a border to the used range
    Dim ws As Worksheet
    Set ws = ActiveSheet
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 0
    End With

End Sub