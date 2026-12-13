Imports System.Data.SqlClient
Imports System.Globalization
Imports System.Web.Configuration

Public Class registration
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("con").ConnectionString)

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If con.State = ConnectionState.Open Then
            con.Close()
        End If
    End Sub

    ' Protected Sub CustomValidator1_ServerValidate(source As Object, args As ServerValidateEventArgs) Handles CustomValidator1.ServerValidate
    'Dim len As Integer = args.Value.Length
    'If len = 10 Then
    '       args.IsValid = True
    'Else
    '       args.IsValid = False
    'End If
    'End Sub

    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        If Page.IsValid Then
            Try
                Dim cmd As New SqlCommand("insert into REG values(@nm,@add,@bdt,@gen,@hob,@age,@unm,@pwd,@cpwd,@email,@ut,@mno)", con)
                cmd.Parameters.Add("@nm", SqlDbType.VarChar, 50).Value = nametxt.Text
                cmd.Parameters.Add("@add", SqlDbType.VarChar, 50).Value = addtxt.Text
                cmd.Parameters.Add("@bdt", SqlDbType.VarChar).Value = birthtxt.Text
                Dim gen As String = " "
                If maleradio.Checked Then
                    gen = maleradio.Text
                ElseIf Femaleradio.Checked Then
                    gen = Femaleradio.Text
                End If
                Dim h As String = ""
                If CheckBox1.Checked Then
                    h = CheckBox1.Text
                End If
                If CheckBox2.Checked Then
                    h = h + "," + CheckBox2.Text
                End If
                If CheckBox3.Checked Then
                    h = h + "," + CheckBox3.Text
                End If
                cmd.Parameters.Add("@gen", SqlDbType.VarChar, 50).Value = gen
                cmd.Parameters.Add("@hob", SqlDbType.VarChar, 50).Value = h
                cmd.Parameters.Add("@age", SqlDbType.VarChar).Value = agetxt.Text
                cmd.Parameters.Add("@unm", SqlDbType.VarChar, 50).Value = Unametxt.Text
                cmd.Parameters.Add("@pwd", SqlDbType.VarChar, 50).Value = pswdtxt.Text
                cmd.Parameters.Add("@cpwd", SqlDbType.VarChar, 50).Value = cpswdtxt.Text
                cmd.Parameters.Add("@email", SqlDbType.VarChar, 50).Value = emailtxt.Text
                cmd.Parameters.Add("@ut", SqlDbType.VarChar, 50).Value = UtypeDropDownList.SelectedValue
                cmd.Parameters.Add("@mno", SqlDbType.Decimal).Value = Mnotxt.Text
                con.Open()
                cmd.ExecuteNonQuery()
                con.Close()
                MsgBox("Registration Successful", MsgBoxStyle.OkOnly, "result")
                Response.Redirect("Login.aspx")
            Catch ex As Exception
                MsgBox(ex.Message)
            End Try
        End If
    End Sub

    Protected Sub Button2_Click(sender As Object, e As EventArgs) Handles Button2.Click
        nametxt.Text = ""
        addtxt.Text = " "
        birthtxt.Text = ""
    End Sub

    Protected Sub pswdtxt_TextChanged(sender As Object, e As EventArgs) Handles pswdtxt.TextChanged

    End Sub
End Class
