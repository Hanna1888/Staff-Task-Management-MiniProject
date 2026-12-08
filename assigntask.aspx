
<%@ Page Title="Assign Task" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="assigntask.aspx.cs" Inherits="miniproject.WebForm6" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .task-container {
        max-width: 750px;
        margin: 35px auto;
        padding: 30px;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
    }

    .task-heading {
        font-size: 26px;
        font-weight: 700;
        color: #263445;
        margin-bottom: 8px;
    }

    .task-subtitle {
        color: #7b8794;
        font-size: 14px;
        margin-bottom: 28px;
    }

    .form-group {
        margin-bottom: 23px;
    }

    .form-label {
        display: block;
        font-size: 15px;
        font-weight: 600;
        color: #344054;
        margin-bottom: 9px;
    }

    .form-control-custom {
        width: 100%;
        padding: 12px 14px;
        border: 1px solid #d5dce5;
        border-radius: 7px;
        font-size: 14px;
        outline: none;
        box-sizing: border-box;
        background: #fff;
    }

    .form-control-custom:focus {
        border-color: #0d6efd;
        box-shadow: 0 0 5px rgba(13,110,253,0.15);
    }

    .task-textarea {
        min-height: 110px;
        resize: vertical;
    }

    .calendar-wrapper {
        overflow-x: auto;
        margin-top: 5px;
    }

    .calendar-wrapper table {
        border-radius: 8px;
    }

    .assign-btn {
        background: #0d6efd;
        color: white;
        border: none;
        padding: 12px 28px;
        border-radius: 7px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }

    .assign-btn:hover {
        background: #084298;
    }

</style>

<div class="task-container">

    <div class="task-heading">Assign New Task</div>
    <div class="task-subtitle">
        Select a staff member, enter the task details and set a due date.
    </div>

    <div class="form-group">
        <asp:Label ID="Label1" runat="server"
            Text="Select Staff Member"
            CssClass="form-label">
        </asp:Label>

        <asp:DropDownList ID="DropDownList1" runat="server"
            CssClass="form-control-custom"
            Width="100%"
            AutoPostBack="True"
            OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
        </asp:DropDownList>
    </div>

    <div class="form-group">
        <asp:Label ID="Label2" runat="server"
            Text="Task Description"
            CssClass="form-label">
        </asp:Label>

        <asp:TextBox ID="TextBox1" runat="server"
            TextMode="MultiLine"
            CssClass="form-control-custom task-textarea"
            placeholder="Enter the task details here...">
        </asp:TextBox>
    </div>

    <div class="form-group">
        <asp:Label ID="Label3" runat="server"
            Text="Select Due Date"
            CssClass="form-label">
        </asp:Label>

        <div class="calendar-wrapper">
            <asp:Calendar ID="Calendar1" runat="server"
                BackColor="White"
                BorderColor="#e0e6ed"
                BorderWidth="1px"
                Font-Names="Arial"
                Font-Size="10pt"
                ForeColor="#344054"
                Height="190px"
                Width="100%"
                NextPrevFormat="FullMonth">

                <DayHeaderStyle Font-Bold="True" BackColor="#f1f5f9" />
                <NextPrevStyle Font-Bold="True" ForeColor="#0d6efd" />
                <OtherMonthDayStyle ForeColor="#b0b8c4" />
                <SelectedDayStyle BackColor="#0d6efd" ForeColor="White" />
                <TitleStyle BackColor="#0d6efd" Font-Bold="True"
                    Font-Size="12pt" ForeColor="White" Height="40px" />
                <TodayDayStyle BackColor="#e7f1ff" ForeColor="#0d6efd" />

            </asp:Calendar>
        </div>
    </div>

    <asp:Button ID="Button2" runat="server"
        Text="Assign Task"
        CssClass="assign-btn"
        OnClick="Button2_Click" />

</div>

</asp:Content>
