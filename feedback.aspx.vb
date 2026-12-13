Imports System.Data.SqlClient
Imports System.Data
Imports System.Web.Configuration

Public Class Feedback
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("con").ConnectionString)
    'SqlConnection con = New SqlConnection(WebConfigurationManager.ConnectionStrings["con"].ToString());

    ' Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("con").ConnectionString)
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If con.State = ConnectionState.Open Then
            con.Close()
        End If
    End Sub

    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        '  Dim cmd As New SqlCommand("insert into fbdatabase values()")
        Try
            Dim cmd As New SqlCommand("insert into DBD values(@e,@f) ", con)
            cmd.Parameters.Add("@e", SqlDbType.VarChar, 50).Value = TextBox1.Text
            cmd.Parameters.Add("@f", SqlDbType.VarChar, 50).Value = TextBox2.Text
            con.Open()
            cmd.ExecuteNonQuery()
            con.Close()
            MsgBox("Feedback inserted", MsgBoxStyle.OkOnly, "Message")
        Catch ex As Exception
            MsgBox(ex.Message)
            'Finally
            'If con.State = ConnectionState.Open Then
            'con.Close()
            'End If
        End Try
    End Sub

    Protected Sub LinkButton1_Click(sender As Object, e As EventArgs) Handles LinkButton1.Click
        Dim cmd As New SqlCommand("select * from DBD", con)
        Dim da As New SqlDataAdapter(cmd)
        Dim ds As New DataSet
        da.Fill(ds, "F")
        GridView1.DataSource = ds.Tables("F")
        Me.DataBind()
        'Gdvfeedback.DataBind()
    End Sub
End Class