Imports System.Data.SqlClient
Imports System.Data
Imports System.Web.Configuration

Public Class Login
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("con").ConnectionString)
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        Dim cmd As New SqlCommand("select count(*) from REG where USERNAME=@unm and PASSWORD=@pwd and USERTYPE=@ut", con)
        cmd.Parameters.Add("@unm", SqlDbType.VarChar, 50).Value = UnameLtxt.Text
        cmd.Parameters.Add("@pwd", SqlDbType.VarChar, 50).Value = pwdLtxt.Text
        cmd.Parameters.Add("@ut", SqlDbType.VarChar, 50).Value = utypelst.SelectedValue
        con.Open()
        Dim cnt As Integer
        cnt = cmd.ExecuteScalar()
        con.Close()
        If cnt = 1 Then
            Session("UERNAME") = UnameLtxt.Text
            If utypelst.SelectedValue = "STUDENT" Then
                Response.Redirect("StudentHome.aspx")
            ElseIf utypelst.SelectedValue = "FACULTY" Then
                Response.Redirect("FacultyHome.aspx")
            ElseIf utypelst.SelectedValue = "ADMIN" Then
                Response.Redirect("AdminHome.aspx")

            End If
        Else
            MsgBox("user not found")
        End If
    End Sub
End Class
