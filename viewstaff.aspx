<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="viewstaff.aspx.cs" Inherits="miniproject.WebForm5" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2>View Staff</h2>

    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        CssClass="table table-bordered table-striped"
        Width="100%"
        DataKeyNames="id"
        OnRowEditing="GridView1_RowEditing"
        OnRowUpdating="GridView1_RowUpdating"
        OnRowCancelingEdit="GridView1_RowCancelingEdit"
        OnRowDeleting="GridView1_RowDeleting">

        <Columns>

            <asp:BoundField DataField="id" HeaderText="Staff ID" ReadOnly="True" />

            <asp:BoundField DataField="name" HeaderText="Staff Name" />

            <asp:BoundField DataField="email" HeaderText="Email" />

            <asp:BoundField DataField="password" HeaderText="Password" />

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton ID="btnEdit" runat="server"
                        Text="Edit"
                        CommandName="Edit"
                        CssClass="btn btn-primary btn-sm" />

                    <asp:LinkButton ID="btnDelete" runat="server"
                        Text="Delete"
                        CommandName="Delete"
                        CssClass="btn btn-danger btn-sm"
                        OnClientClick="return confirm('Are you sure you want to delete this staff?');" />
                </ItemTemplate>

                <EditItemTemplate>
                    <asp:LinkButton ID="btnUpdate" runat="server"
                        Text="Update"
                        CommandName="Update"
                        CssClass="btn btn-success btn-sm" />

                    <asp:LinkButton ID="btnCancel" runat="server"
                        Text="Cancel"
                        CommandName="Cancel"
                        CssClass="btn btn-secondary btn-sm" />
                </EditItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>

</asp:Content>