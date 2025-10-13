Sub FormatSheet()
    '
    ' FormatSheet Macro
    ' Formats the active Excel sheet with a title, headers, and borders.
    '

    ' Set the title in cell A1
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").Interior.Color = RGB(79, 129, 189)
    Range("A1").Font.Color = RGB(255, 255, 255)
    Range("A1:C1").Merge

    ' Set the headers in row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Units Sold"
    Range("C3").Value = "Revenue"

    ' Format headers
    Range("A3:C3").Font.Bold = True
    Range("A3:C3").Interior.Color = RGB(217, 225, 242)

    ' Add borders to the data range
    Dim data_range As Range
    Set data_range = Range("A3:C10") ' Assuming data goes down to row 10
    With data_range.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With

    ' Auto-fit columns
    Columns("A:C").AutoFit

End Sub