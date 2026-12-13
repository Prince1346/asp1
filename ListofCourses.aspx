<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/StudentHome.Master" CodeBehind="ListofCourses.aspx.vb" Inherits="asp1.ListofCourses1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
    List of Courses</p>
<asp:BulletedList ID="BulletedList1" runat="server">
    <asp:ListItem>I.T</asp:ListItem>
    <asp:ListItem>CE</asp:ListItem>
    <asp:ListItem>ELECTRICAL</asp:ListItem>
    <asp:ListItem>ARCITECTURE</asp:ListItem>
</asp:BulletedList>
<p>
</p>
</asp:Content>
