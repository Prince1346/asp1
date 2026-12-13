<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="registration.aspx.vb" Inherits="asp1.registration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style13 {
            width: 211px;
        }
        .auto-style14 {
            width: 358px;
        }
        .auto-style18 {
            width: 229px;
            height: 45px;
        }
        .auto-style19 {
            width: 134px;
            height: 45px;
        }
        .auto-style20 {
            height: 45px;
        }
        .auto-style21 {
            width: 229px;
            height: 27px;
        }
        .auto-style22 {
            width: 134px;
            height: 27px;
        }
        .auto-style23 {
            height: 27px;
        }
        .auto-style24 {
            width: 229px;
            height: 47px;
        }
        .auto-style26 {
            height: 47px;
        }
        .auto-style27 {
            width: 134px;
            height: 47px;
        }
        .auto-style28 {
            width: 229px;
            height: 38px;
        }
        .auto-style29 {
            width: 134px;
            height: 38px;
        }
        .auto-style30 {
            height: 38px;
        }
        .auto-style31 {
            width: 229px;
            height: 46px;
        }
        .auto-style32 {
            width: 134px;
            height: 46px;
        }
        .auto-style33 {
            width: 229px;
            height: 30px;
        }
        .auto-style34 {
            width: 134px;
            height: 30px;
        }
        .auto-style35 {
            height: 30px;
        }
        .auto-style36 {
            width: 229px;
            height: 51px;
        }
        .auto-style37 {
            width: 134px;
            height: 51px;
        }
        .auto-style38 {
            height: 51px;
        }
        .auto-style39 {
            width: 229px;
            height: 41px;
        }
        .auto-style40 {
            width: 134px;
            height: 41px;
        }
        .auto-style41 {
            height: 41px;
        }
        .auto-style42 {
            width: 229px;
        }
        .auto-style43 {
            width: 134px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style18">NAME:</td>
            <td class="auto-style19">
                <asp:TextBox ID="nametxt" runat="server" Width="236px"></asp:TextBox>
            </td>
            <td class="auto-style20"></td>
        </tr>
        <tr>
            <td class="auto-style21">ADDRESS:</td>
            <td class="auto-style22">
                <asp:TextBox ID="addtxt" runat="server" Height="37px" TextMode="MultiLine" Width="235px"></asp:TextBox>
            </td>
            <td class="auto-style23"></td>
        </tr>
        <tr>
            <td class="auto-style24">AGE:</td>
            <td class="auto-style27">
                <asp:TextBox ID="agetxt" runat="server" TextMode="Number"></asp:TextBox>
            </td>
            <td class="auto-style26"></td>
        </tr>
        <tr>
            <td class="auto-style28">DOB:</td>
            <td class="auto-style29">
                <asp:TextBox ID="birthtxt" runat="server" Height="26px" TextMode="Date" Width="176px"></asp:TextBox>
            </td>
            <td class="auto-style30"></td>
        </tr>
        <tr>
            <td class="auto-style31">GENDER:</td>
            <td class="auto-style32">
                <asp:RadioButton ID="maleradio" runat="server" Text="Male" />
                <br />
                <asp:RadioButton ID="Femaleradio" runat="server" Text="Female" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style33">HOBBY:</td>
            <td class="auto-style34">
                <asp:CheckBox ID="CheckBox1" runat="server" Text="SINGING" />
                <br />
                <asp:CheckBox ID="CheckBox2" runat="server" Text="DANCING" />
                <br />
                <asp:CheckBox ID="CheckBox3" runat="server" Text="READING" />
            </td>
            <td class="auto-style35"></td>
        </tr>
        <tr>
            <td class="auto-style36">EMAIL:</td>
            <td class="auto-style37">
                <asp:TextBox ID="emailtxt" runat="server" TextMode="Email" Width="226px"></asp:TextBox>
            </td>
            <td class="auto-style38"></td>
        </tr>
        <tr>
            <td class="auto-style39">PASSWORD:</td>
            <td class="auto-style40">
                <asp:TextBox ID="pswdtxt" runat="server" TextMode="Password" Width="202px"></asp:TextBox>
            </td>
            <td class="auto-style41"></td>
        </tr>
        <tr>
            <td class="auto-style42">CONFORMPASSWORD:</td>
            <td class="auto-style43">
                <asp:TextBox ID="cpswdtxt" runat="server" TextMode="Password" Width="199px"></asp:TextBox>
            </td>
            <td></td>
        </tr>
        <tr>
            <td class="auto-style21">USERNAME:</td>
            <td class="auto-style22">
                <asp:TextBox ID="Unametxt" runat="server" Width="172px"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style42">USERTYPE:</td>
            <td class="auto-style43">
                <asp:DropDownList ID="UtypeDropDownList" runat="server">
                    <asp:ListItem>ADMIN</asp:ListItem>
                    <asp:ListItem>STUDENT</asp:ListItem>
                    <asp:ListItem>FACULTY</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td></td>
        </tr>
        <tr>
            <td class="auto-style42">PHONE-NO:</td>
            <td class="auto-style43">
                <asp:TextBox ID="Mnotxt" runat="server" TextMode="Number"></asp:TextBox>
            </td>
            <td></td>
        </tr>
        <tr>
            <td class="auto-style42"></td>
            <td class="auto-style43"></td>
            <td></td>
        </tr>
        <tr>
            <td class="auto-style42"></td>
            <td class="auto-style43">
                <asp:Button ID="Button1" runat="server" Text="SUBMIT" />
            </td>
            <td>
                <asp:Button ID="Button2" runat="server" Text="RESET" />
            </td>
        </tr>
      </table>
</asp:Content>
