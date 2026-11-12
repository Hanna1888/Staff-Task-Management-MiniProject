<%@ Page Title="" Language="C#" MasterPageFile="~/staff.Master" AutoEventWireup="true" CodeBehind="viewperformance.aspx.cs" Inherits="miniproject.WebForm15" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid">

    <h2>My Performance</h2>

    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="true"
        CssClass="table table-bordered table-striped"
        EmptyDataText="No performance records found" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
    </asp:GridView>

</div>
</asp:Content>
