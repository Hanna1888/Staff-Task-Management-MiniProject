<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="notification.aspx.cs" Inherits="miniproject.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid px-4 py-4">

    <div class="mb-4">
        <h2 style="font-weight:700;color:#24324a;">Send Notification</h2>
        <p style="color:#8492a6;">Send important updates and announcements to your staff.</p>
    </div>

    <div class="row">

        
        <div class="col-md-7">

            <div class="card border-0 shadow-sm"
                 style="border-radius:15px;">

                <div class="card-body p-4">

                    <h5 class="mb-4" style="color:#24324a;">
                        <i class="fas fa-bell"></i>
                        Create Notification
                    </h5>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Select Staff</label>

                        <asp:DropDownList ID="DropDownList1"
                            runat="server"
                            CssClass="form-control">
                        </asp:DropDownList>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">
                            Notification Message
                        </label>

                        <asp:TextBox ID="TextBox1"
                            runat="server"
                            TextMode="MultiLine"
                            Rows="5"
                            CssClass="form-control"
                            placeholder="Enter your notification message...">
                        </asp:TextBox>
                    </div>

                    <asp:Button ID="Button1"
                        runat="server"
                        Text="Send Notification"
                        CssClass="btn btn-primary px-4 py-2"
                        OnClick="Button1_Click" />

                </div>
            </div>
        </div>

      
        <div class="col-md-5">

            <div class="card border-0 shadow-sm"
                 style="border-radius:15px;background:#eef3ff;">

                <div class="card-body p-4">

                    <div style="font-size:35px;color:#4169e1;">
                        <i class="fas fa-paper-plane"></i>
                    </div>

                    <h5 class="mt-3" style="color:#24324a;">
                        Stay Connected
                    </h5>

                    <p style="color:#68778d;">
                        Keep your staff informed about important
                        announcements, meetings, deadlines and updates.
                    </p>

                </div>
            </div>

        </div>

    </div>

    <div class="card border-0 shadow-sm mt-4"
         style="border-radius:15px;">

        <div class="card-body p-4">

            

            <div class="table-responsive">

                <asp:GridView ID="GridView1"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-hover"
                    GridLines="None"
                    EmptyDataText="No notifications sent yet.">

                    <Columns>

                        <asp:BoundField DataField="nid"
                            HeaderText="ID" />

                        <asp:BoundField DataField="name"
                            HeaderText="Staff Name" />

                        <asp:BoundField DataField="notification"
                            HeaderText="Message" />

                        <asp:BoundField DataField="date"
                            HeaderText="Date"
                            DataFormatString="{0:dd-MM-yyyy}" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>

</div>
</asp:Content>
