Public Class Subjects
    Inherits System.Web.UI.Page

    Protected Sub Page_Loads(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub cnbtn_Click(sender As Object, e As EventArgs) Handles Button1.Click
        Dim sub1 As String = ""
        For Each lstitm As ListItem In CheckBoxList1.Items
            If lstitm.Selected = True Then
                sub1 = sub1 + " " + lstitm.Text
            End If
        Next
        sub1 = sub1 + "<br>" + RadioButtonList1.SelectedItem.Text

        Literal1.Text = sub1
    End Sub

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

    End Sub
End Class