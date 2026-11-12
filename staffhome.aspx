<%@ Page Title="" Language="C#" MasterPageFile="~/staff.Master" AutoEventWireup="true" CodeBehind="staffhome.aspx.cs" Inherits="miniproject.WebForm9" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-fluid">

        <h2 style="color:#24324a;font-weight:700;">
            Welcome to Staff Dashboard
        </h2>

        <p style="color:#8492a6;">
            Manage your tasks and stay updated.
        </p>

        <div class="row mt-4">

            <div class="col-md-4 mb-3">
                <div class="card shadow-sm border-0 p-4">
                    <h6>Total Tasks</h6>
                    <h2 style="color:#3159a5;">0</h2>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card shadow-sm border-0 p-4">
                    <h6>Pending Tasks</h6>
                    <h2 style="color:#e59a27;">0</h2>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card shadow-sm border-0 p-4">
                    <h6>Completed Tasks</h6>
                    <h2 style="color:#278653;">0</h2>
                </div>
            </div>

        </div>

    </div>

</asp:Content>
