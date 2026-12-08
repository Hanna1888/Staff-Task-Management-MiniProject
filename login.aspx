
<%@ Page Title="Login" Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="miniproject.WebForm3" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>Staff Management | Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
            background: #080e1b;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
            overflow-x: hidden;
        }

        .background-glow {
            position: fixed;
            width: 450px;
            height: 450px;
            background: #2563eb;
            filter: blur(170px);
            opacity: 0.18;
            top: -150px;
            left: -100px;
            z-index: -1;
        }

        .background-glow2 {
            position: fixed;
            width: 400px;
            height: 400px;
            background: #7c3aed;
            filter: blur(160px);
            opacity: 0.15;
            bottom: -150px;
            right: -100px;
            z-index: -1;
        }

        .login-wrapper {
            width: 100%;
            max-width: 1000px;
            min-height: 580px;
            display: flex;
            background: #101a2c;
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 25px 70px rgba(0,0,0,0.45);
        }

        .login-left {
            width: 48%;
            padding: 55px 45px;
            background: linear-gradient(145deg, #173b70, #111d38 75%);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .brand {
            font-size: 23px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .brand i {
            color: #60a5fa;
            margin-right: 10px;
        }

        .welcome-content {
            position: relative;
            z-index: 1;
        }

        .welcome-content h1 {
            font-size: 38px;
            font-weight: 700;
            line-height: 1.3;
            margin-bottom: 20px;
        }

        .welcome-content h1 span {
            color: #60a5fa;
        }

        .welcome-content p {
            color: #bdcbe0;
            font-size: 15px;
            line-height: 1.8;
        }

        .welcome-icon {
            position: absolute;
            right: -35px;
            bottom: 70px;
            font-size: 210px;
            color: rgba(255,255,255,0.045);
        }

        .left-footer {
            color: #9caec7;
            font-size: 12px;
        }

        .login-right {
            width: 52%;
            padding: 65px 55px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-heading {
            margin-bottom: 35px;
        }

        .login-heading h2 {
            color: #fff;
            font-size: 29px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .login-heading p {
            color: #8c9bb1;
            font-size: 14px;
        }

        .form-label {
            color: #dce5f3;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 22px;
        }

        .input-group-custom i {
            position: absolute;
            left: 16px;
            top: 17px;
            color: #8295b2;
            z-index: 2;
        }

        .custom-input {
            width: 100%;
            height: 52px;
            padding: 12px 15px 12px 45px;
            background: #17243a;
            border: 1px solid #293a55;
            border-radius: 9px;
            color: white;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .custom-input:focus {
            border-color: #3b82f6;
            background: #1a2942;
            box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
            color: white;
        }

        .custom-input::placeholder {
            color: #71819b;
        }

        .validator {
            color: #fb7185;
            font-size: 12px;
            display: block;
            margin-top: 5px;
        }

        .remember-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 5px 0 28px;
            color: #aebbd0;
            font-size: 13px;
        }

        .remember-row input {
            accent-color: #3b82f6;
            margin-right: 7px;
        }

        .login-btn {
            width: 100%;
            height: 52px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(90deg, #2563eb, #4f83f1);
            color: white;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: linear-gradient(90deg, #1d4ed8, #3b82f6);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37,99,235,0.25);
        }

        .signup-text {
            text-align: center;
            margin-top: 28px;
            color: #8797af;
            font-size: 13px;
        }

        .signup-text a {
            color: #60a5fa;
            text-decoration: none;
            font-weight: 600;
        }

        .signup-text a:hover {
            color: #93c5fd;
        }

        .secure-text {
            text-align: center;
            margin-top: 35px;
            font-size: 11px;
            color: #64748b;
        }

        @media(max-width: 768px) {
            .login-wrapper {
                max-width: 470px;
                flex-direction: column;
            }

            .login-left {
                width: 100%;
                min-height: 190px;
                padding: 25px 30px;
            }

            .welcome-content {
                display: none;
            }

            .left-footer {
                margin-top: 35px;
            }

            .welcome-icon {
                font-size: 100px;
                bottom: 20px;
            }

            .login-right {
                width: 100%;
                padding: 40px 30px;
            }
        }
    </style>
</head>

<body>

    <div class="background-glow"></div>
    <div class="background-glow2"></div>

    <form id="form1" runat="server">

        <div class="login-wrapper">

            <!-- LEFT SIDE -->

            <div class="login-left">

                <div class="brand">
                    <i class="fas fa-layer-group"></i>
                    STAFFFLOW
                </div>

                <div class="welcome-content">
                    <h1>
                        Manage your<br />
                        work <span>smarter.</span>
                    </h1>

                    <p>
                        Welcome to your Staff Task Management System.
                        Stay organized, manage tasks and keep your
                        team connected in one place.
                    </p>
                </div>

                <i class="fas fa-chart-line welcome-icon"></i>

                <div class="left-footer">
                    © 2026 StaffFlow. All rights reserved.
                </div>

            </div>


            <!-- RIGHT SIDE -->

            <div class="login-right">

                <div class="login-heading">
                    <h2>Welcome Back!</h2>
                    <p>Enter your details to access your account.</p>
                </div>


                <!-- EMAIL -->

                <div>
                    <label class="form-label">Email Address</label>

                    <div class="input-group-custom">
                        <i class="fas fa-envelope"></i>

                        <asp:TextBox ID="TextBox1"
                            runat="server"
                            CssClass="custom-input"
                            placeholder="Enter your email">
                        </asp:TextBox>
                    </div>

                    <asp:RequiredFieldValidator
                        ID="RequiredFieldValidator2"
                        runat="server"
                        ControlToValidate="TextBox1"
                        ErrorMessage="Email is required"
                        ForeColor="Red"
                        CssClass="validator">
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator
                        ID="RegularExpressionValidator1"
                        runat="server"
                        ControlToValidate="TextBox1"
                        ErrorMessage="Enter a valid email address"
                        ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                        CssClass="validator">
                    </asp:RegularExpressionValidator>
                </div>


                <!-- PASSWORD -->

                <div style="margin-top: 20px;">

                    <label class="form-label">Password</label>

                    <div class="input-group-custom">
                        <i class="fas fa-lock"></i>

                        <asp:TextBox ID="TextBox2"
                            runat="server"
                            TextMode="Password"
                            CssClass="custom-input"
                            placeholder="Enter your password">
                        </asp:TextBox>
                    </div>

                    <asp:RequiredFieldValidator
                        ID="RequiredFieldValidator3"
                        runat="server"
                        ControlToValidate="TextBox2"
                        ErrorMessage="Password is required"
                        CssClass="validator">
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator
                        ID="RegularExpressionValidator2"
                        runat="server"
                        ControlToValidate="TextBox2"
                        ErrorMessage="Password must contain at least 8 characters"
                        ValidationExpression=".{8,}"
                        CssClass="validator">
                    </asp:RegularExpressionValidator>

                </div>


                <!-- REMEMBER PASSWORD -->

                <div class="remember-row">

                    <asp:CheckBox ID="CheckBox1"
                        runat="server"
                        Text="Remember Password" />

                </div>


                <!-- LOGIN BUTTON -->

                <asp:Button ID="Button2"
                    runat="server"
                    Text="Sign In"
                    CssClass="login-btn"
                    OnClick="Button2_Click" />


                <!-- SIGN UP -->

                <div class="signup-text">
                    Don't have an account?
                    <a href="registration.aspx">Create Account</a>
                </div>

                <div class="secure-text">
                    <i class="fas fa-shield-halved"></i>
                    Secure Staff Login
                </div>

            </div>

        </div>

    </form>

</body>
</html>
