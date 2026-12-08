
<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/staff.Master" AutoEventWireup="true" CodeBehind="staffprofile.aspx.cs" Inherits="miniproject.WebForm12" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .profile-container {
        max-width: 850px;
        margin: 40px auto;
    }

    .profile-card {
        background: #fff;
        border-radius: 18px;
        overflow: hidden;
        box-shadow: 0 5px 25px rgba(0,0,0,0.08);
        border: none;
    }

    .profile-header {
        background: linear-gradient(135deg, #263b63, #4267a5);
        padding: 35px 20px 75px;
        text-align: center;
        color: white;
    }

    .profile-header h2 {
        font-weight: 700;
        margin-bottom: 8px;
    }

    .profile-header p {
        margin: 0;
        opacity: 0.85;
    }

    .profile-image {
        width: 140px;
        height: 140px;
        border-radius: 50%;
        object-fit: cover;
        border: 5px solid white;
        background: #eee;
        margin-top: -70px;
        position: relative;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    }

    .profile-details {
        padding: 25px 45px 40px;
    }

    .profile-details label {
        font-weight: 600;
        color: #39445a;
        margin-bottom: 8px;
    }

    .profile-details .form-control {
        height: 45px;
        border-radius: 8px;
        background: #f7f8fa;
        border: 1px solid #e2e6ed;
        color: #333;
        margin-bottom: 20px;
    }

    .profile-title {
        color: #263b63;
        font-weight: 700;
        margin-bottom: 25px;
    }

    .upload-btn {
        background: #263b63;
        color: white;
        border-radius: 8px;
        padding: 12px 25px;
        font-weight: 600;
        text-decoration: none;
        display: inline-block;
        transition: 0.3s;
    }

    .upload-btn:hover {
        background: #4267a5;
        color: white;
    }

    @media(max-width: 576px) {
        .profile-details {
            padding: 25px 20px;
        }
    }
</style>

<div class="container profile-container">

    <div class="card profile-card">

        <div class="profile-header">
            <h2>My Profile</h2>
            <p>Manage your personal information</p>
        </div>

        <div class="text-center">

            <asp:Image ID="Image1" runat="server"
                CssClass="profile-image" />

            <h4 class="mt-3 fw-bold text-dark">
                <asp:Label ID="lblName" runat="server"></asp:Label>
            </h4>

            <p class="text-muted">Staff Member</p>

        </div>

        <div class="profile-details">

            <h5 class="profile-title">Personal Information</h5>

            <label>Staff ID</label>
            <asp:TextBox ID="TextBox1" runat="server"
                CssClass="form-control" ReadOnly="true"></asp:TextBox>

            <label>Full Name</label>
            <asp:TextBox ID="TextBox2" runat="server"
                CssClass="form-control" ReadOnly="true"></asp:TextBox>

            <label>Email Address</label>
            <asp:TextBox ID="TextBox3" runat="server"
                CssClass="form-control" ReadOnly="true"></asp:TextBox>

            <label>Password</label>
            <asp:TextBox ID="TextBox5" runat="server"
                TextMode="Password"
                CssClass="form-control" ReadOnly="true"></asp:TextBox>

            <div class="text-center mt-3">

                <a href="fileupload.aspx" class="upload-btn">
                    Upload / Change Profile Photo
                </a>

            </div>

        </div>

    </div>

</div>

</asp:Content>
