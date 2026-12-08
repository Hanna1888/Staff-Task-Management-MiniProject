<%@ Page Title="" Language="C#" MasterPageFile="~/staff.Master"
    AutoEventWireup="true"
    CodeBehind="viewnotification.aspx.cs"
    Inherits="miniproject.WebForm11" %>

<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="container-fluid">

        <h2 class="mb-4">My Notifications</h2>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="false"
            CssClass="table table-bordered table-striped"
            EmptyDataText="No notifications available."
            GridLines="None">

            <Columns>

                <asp:BoundField DataField="id"
                    HeaderText="ID" />

                <asp:BoundField DataField="notification"
                    HeaderText="Notification" />

                <asp:BoundField DataField="date"
                    HeaderText="Date"
                    DataFormatString="{0:dd-MM-yyyy}"
                    HtmlEncode="false" />

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>