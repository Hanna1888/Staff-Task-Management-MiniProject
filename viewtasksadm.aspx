<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="viewtasksadm.aspx.cs" Inherits="miniproject.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"  CssClass="table table-bordered table-striped" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:BoundField DataField="taskid" HeaderText="taskid" />
            <asp:BoundField DataField="name" HeaderText="staff name" />
            <asp:BoundField DataField="task" HeaderText="task" />
            <asp:BoundField DataField="date" HeaderText="assigned date" />
            <asp:BoundField DataField="duedate" HeaderText="due date" />
            <asp:BoundField DataField="status" HeaderText="Status" />
        </Columns>
        
    </asp:GridView>
</asp:Content>
