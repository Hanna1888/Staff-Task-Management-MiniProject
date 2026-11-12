<%@ Page Title="" Language="C#" MasterPageFile="~/staff.Master" AutoEventWireup="true" CodeBehind="viewtaskstaff.aspx.cs" Inherits="miniproject.WebForm10" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   <asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="false"
    CssClass="table table-bordered table-striped" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1">

    <Columns>

        <asp:BoundField DataField="taskid" HeaderText="Task ID" />

        <asp:BoundField DataField="task" HeaderText="Task Description" />

        <asp:BoundField DataField="date" HeaderText="Task Date"
            DataFormatString="{0:dd-MM-yyyy}" />

        <asp:BoundField DataField="duedate" HeaderText="Due Date"
            DataFormatString="{0:dd-MM-yyyy}" />

        <asp:BoundField DataField="status" HeaderText="Status" />

        <asp:TemplateField HeaderText="Update Status">
    <ItemTemplate>

        

        <asp:Button ID="btnUpdate" runat="server"
            Text="Update"
            CommandName="UpdateStatus"
            CommandArgument='<%# Eval("taskid") %>'
            OnClick="btnUpdate_Click"
            CssClass="btn btn-primary btn-sm" />

    </ItemTemplate>
</asp:TemplateField>

    </Columns>

</asp:GridView>

</asp:Content>
