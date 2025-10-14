Sub FormatSheet()
    '
    ' FormatSheet Macro
    ' Formats the active sheet with a title, headers, and borders.
    '

    '
    ' Set up the title
    '
    Range("A1").Select
    ActiveCell.FormulaR1C1 = "Sales Report"
    Selection.Font.Name = "Calibri"
    Selection.Font.Size = 18
    Selection.Font.Bold = True
    Selection.Interior.Color = RGB(79, 129, 189)
    Selection.Font.Color = RGB(255, 255, 255)
    Selection.HorizontalAlignment = xlCenter
    Selection.RowHeight = 25

    '
    ' Set up headers
    '
    Range("A2").Select
    ActiveCell.FormulaR1C1 = "Date"
    Range("B2").Select
    ActiveCell.FormulaR1C1 = "Product"
    Range("C2").Select
    ActiveCell.FormulaR1C1 = "Units Sold"
    Range("D2").Select
    ActiveCell.FormulaR1C1 = "Revenue"

    With Range("A2:D2")
        .Font.Bold = True
        .Interior.Color = RGB(184, 204, 228)
        .HorizontalAlignment = xlCenter
    End With

    '
    ' Add borders to headers and data range (assuming 10 rows of data)
    '
    With Range("A2:D12").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With

    '
    ' Auto-fit columns
    '
    Columns("A:D").EntireColumn.AutoFit

End Sub