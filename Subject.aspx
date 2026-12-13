Public Class Subjects
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub cnbtn_Click(sender As Object, e As EventArgs) Handles cnbtn.Click
        Dim sub1 As String = ""
        For Each lstitm As ListItem In CBLSubject.Items
            If lstitm.Selected = True Then
                sub1 = sub1 + " " + lstitm.Text
            End If
        Next
        sub1 = sub1 + "<br>" + RBLSubject.SelectedItem.Text

        Literal1.Text = sub1
    End Sub
    'vbcrlf = new line but not used with literal control
End Class
