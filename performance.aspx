<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="performance.aspx.cs" Inherits="miniproject.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-4">

    <h2>Add Staff Performance</h2>

    <div class="mb-3">
        <label>Staff Name</label>
        <asp:DropDownList ID="dropdownlist1" runat="server"
            CssClass="form-control">
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label>Completion Rating</label>
        <asp:DropDownList ID="dropdownlist2" runat="server"
            CssClass="form-control">
            <asp:ListItem Text="Select Rating" Value=""></asp:ListItem>
            <asp:ListItem>1</asp:ListItem>
            <asp:ListItem>2</asp:ListItem>
            <asp:ListItem>3</asp:ListItem>
            <asp:ListItem>4</asp:ListItem>
            <asp:ListItem>5</asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label>Teamwork Rating</label>
        <asp:DropDownList ID="dropdownlist3" runat="server"
            CssClass="form-control">
            <asp:ListItem Text="Select Rating" Value=""></asp:ListItem>
            <asp:ListItem>1</asp:ListItem>
            <asp:ListItem>2</asp:ListItem>
            <asp:ListItem>3</asp:ListItem>
            <asp:ListItem>4</asp:ListItem>
            <asp:ListItem>5</asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label>Punctuality Rating</label>
        <asp:DropDownList ID="dropdownlist4" runat="server"
            CssClass="form-control">
            <asp:ListItem Text="Select Rating" Value=""></asp:ListItem>
            <asp:ListItem>1</asp:ListItem>
            <asp:ListItem>2</asp:ListItem>
            <asp:ListItem>3</asp:ListItem>
            <asp:ListItem>4</asp:ListItem>
            <asp:ListItem>5</asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label>Feedback</label>
        <asp:TextBox ID="textbox1" runat="server"
            TextMode="MultiLine" Rows="4"
            CssClass="form-control">
        </asp:TextBox>
    </div>

    <asp:Button ID="btnsubmit" runat="server"
        Text="Submit Performance"
        CssClass="btn btn-primary"
        OnClick="btnsubmit_Click" />

</div>
</asp:Content>
