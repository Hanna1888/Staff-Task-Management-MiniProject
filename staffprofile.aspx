<%@ Page Title="" Language="C#" MasterPageFile="~/staff.Master" AutoEventWireup="true" CodeBehind="staffprofile.aspx.cs" Inherits="miniproject.WebForm12" %>


    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="container mt-4">

    <h2>My Profile</h2>

    <div class="card p-4 shadow">

        <div class="text-center mb-4">

            <asp:Image ID="Image1" runat="server"
                Width="130px" Height="130px"
                CssClass="rounded-circle"
                ImageUrl="~/images/default.png" />

        </div>

        <label>Staff ID</label>
        <asp:TextBox ID="TextBox1" runat="server"
            CssClass="form-control mb-3" ReadOnly="true"></asp:TextBox>

        <label>Full Name</label>
        <asp:TextBox ID="TextBox2" runat="server"
            CssClass="form-control mb-3" ReadOnly="true"></asp:TextBox>

        <label>Email</label>
        <asp:TextBox ID="TextBox3" runat="server"
            CssClass="form-control mb-3" ReadOnly="true"></asp:TextBox>

        <label>Password</label>
        <asp:TextBox ID="TextBox5" runat="server"

            CssClass="form-control" ReadOnly="true"></asp:TextBox>

        <a href="fileupload.aspx" class="btn btn-primary">
            Upload Profile Photo
        </a>

    </div>

</div>
</asp:Content>
