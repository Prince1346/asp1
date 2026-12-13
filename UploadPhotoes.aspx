<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/StudentHome.Master" CodeBehind="UploadPhotoes.aspx.vb" Inherits="asp1.UploadPhotoes" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            height: 26px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        Upload Photos<table class="auto-style1">
            <tr>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                </td>
            </tr>
            <tr>
                <td class="auto-style6"></td>
            </tr>
            <tr>
                <td>
                    <asp:Button ID="Button1" runat="server" Text="Upload" style="height: 29px" />
                </td>
            </tr>
        </table>
    </p>
</asp:Content>
