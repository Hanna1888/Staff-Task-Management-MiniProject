<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="Adminviewnotif.aspx.cs" Inherits="miniproject.WebForm16" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">

        <h2>Staff Notifications</h2>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="false"
            CssClass="table table-bordered table-striped">

            <Columns>

                <asp:BoundField DataField="nid" HeaderText="ID" />

                <asp:BoundField DataField="name" HeaderText="Staff Name" />

                <asp:BoundField DataField="notification" HeaderText="Notification" />

                <asp:BoundField DataField="date" HeaderText="Date"
                    DataFormatString="{0:dd-MM-yyyy}" />

            </Columns>

        </asp:GridView>

    </div>
</asp:Content>
