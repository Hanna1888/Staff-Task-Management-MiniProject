<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="viewstaff.aspx.cs" Inherits="miniproject.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2>View Staff</h2>

    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        CssClass="table table-bordered table-striped"
        Width="100%" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">

        <Columns>
            <asp:BoundField DataField="id" HeaderText="Staff ID" />
            <asp:BoundField DataField="name" HeaderText="Staff Name" />
            <asp:BoundField DataField="email" HeaderText="Email" />
            <asp:BoundField DataField="password" HeaderText="Password" />
        </Columns>

    </asp:GridView>

</asp:Content>