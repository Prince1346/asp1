<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="feedback.aspx.vb" Inherits="asp1.feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style13 {
        width: 92%;
        height: 345px;
    }
    .auto-style14 {
        height: 46px;
    }
    .auto-style15 {
        height: 46px;
        width: 97px;
    }
    .auto-style16 {
        width: 97px;
    }
    .auto-style18 {
        height: 131px;
    }
        .auto-style23 {
            height: 37px;
        }
        .auto-style27 {
            height: 27px;
        }
        .auto-style29 {
            height: 27px;
            width: 73px;
        }
        .auto-style30 {
            height: 37px;
            width: 73px;
        }
        .auto-style31 {
            height: 131px;
            width: 73px;
        }
        .auto-style32 {
            width: 73px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    &nbsp;&nbsp;
<table class="auto-style13">
    <tr>
        <td class="auto-style32">EMAIL-ID:</td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server" Height="21px" Width="365px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style29"> FEEDBACK:</td>
        <td class="auto-style27">
            <asp:TextBox ID="TextBox2" runat="server" Height="21px" Width="365px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style30">
            <asp:Button ID="Button1" runat="server" Text="SUBMIT" />
        </td>
        <td class="auto-style23">
            <asp:LinkButton ID="LinkButton1" runat="server">REVIEW</asp:LinkButton>
        </td>
    </tr>
    <tr>
        <td class="auto-style31">
            <asp:GridView ID="GridView1" runat="server">
            </asp:GridView>
        </td>
        <td class="auto-style18"></td>
    </tr>
</table>
</asp:Content>