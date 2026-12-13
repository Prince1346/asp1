<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="login.aspx.vb" Inherits="asp1.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style13 {
            width: 134px;
        }
        .auto-style18 {
            height: 53px;
        }
        .auto-style19 {
            width: 112px;
            height: 53px;
        }
        .auto-style21 {
            width: 112px;
            height: 45px;
        }
        .auto-style22 {
            height: 45px;
        }
        .auto-style23 {
            width: 112px;
            height: 47px;
        }
        .auto-style24 {
            height: 47px;
        }
        .auto-style25 {
            width: 51%;
            height: 101px;
            margin-left: 0px;
            margin-right: 0px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <table class="auto-style25">
        <tr>
            <td class="auto-style19">USERNAME:</td>
            <td class="auto-style18">
                <asp:TextBox ID="UnameLtxt" runat="server"></asp:TextBox>
            </td>
            <td class="auto-style18"></td>
        </tr>
        <tr>
            <td class="auto-style21">PASSWORD:</td>
            <td class="auto-style22">
                <asp:TextBox ID="pwdLtxt" runat="server" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style22"></td>
        </tr>
        <tr>
            <td class="auto-style23">USERTYPE:</td>
            <td class="auto-style24">
                <asp:DropDownList ID="utypelst" runat="server">
                    <asp:ListItem>STUDENT</asp:ListItem>
                    <asp:ListItem>ADMIN</asp:ListItem>
                    <asp:ListItem>FACULTY</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="auto-style24"></td>
        </tr>
        <tr>
            <td class="auto-style19">
            </td>
            <td class="auto-style18">
                <asp:Button ID="Button1" runat="server" Text="SUBMIT" />
            </td>
            <td class="auto-style18"></td>
        </tr>
    </table>
</asp:Content>
