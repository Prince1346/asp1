Public Class UploadPhotoes
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        Dim spath As String = Request.PhysicalApplicationPath + "\images\"
        If FileUpload1.HasFile Then
            spath = spath + Server.HtmlEncode(FileUpload1.FileName)
            FileUpload1.SaveAs(spath)
            Response.Write("File Uploaded Successfully")
        Else
            Response.Write("File not uplaoded...")
        End If

    End Sub
End Class