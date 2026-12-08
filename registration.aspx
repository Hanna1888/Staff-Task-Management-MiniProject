
<%@ Page Title="Registration" Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="miniproject.WebForm2" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>StaffFlow | Create Account</title>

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
            padding: 30px 15px;
            overflow-x: hidden;
        }

        .glow {
            position: fixed;
            width: 400px;
            height: 400px;
            background: #2563eb;
            filter: blur(160px);
            opacity: 0.17;
            top: -120px;
            left: -100px;
            z-index: -1;
        }

        .glow-two {
            position: fixed;
            width: 400px;
            height: 400px;
            background: #7c3aed;
            filter: blur(160px);
            opacity: 0.15;
            bottom: -120px;
            right: -100px;
            z-index: -1;
        }

        .register-wrapper {
            width: 100%;
            max-width: 1000px;
            min-height: 620px;
            display: flex;
            background: #101a2c;
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 25px 70px rgba(0,0,0,0.45);
        }

        /* LEFT PANEL */

        .register-left {
            width: 43%;
            padding: 50px 42px;
            background: linear-gradient(145deg, #173b70, #111d38 80%);
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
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

        .left-content {
            position: relative;
            z-index: 2;
        }

        .left-content h1 {
            font-size: 36px;
            line-height: 1.35;
            font-weight: 700;
            margin-bottom: 18px;
        }

        .left-content h1 span {
            color: #60a5fa;
        }

        .left-content p {
            color: #bdcbe0;
            font-size: 14px;
            line-height: 1.9;
        }

        .left-icon {
            position: absolute;
            right: -35px;
            bottom: 110px;
            font-size: 190px;
            color: rgba(255,255,255,0.045);
        }

        .left-footer {
            color: #9caec7;
            font-size: 12px;
        }

        /* RIGHT PANEL */

        .register-right {
            width: 57%;
            padding: 45px 65px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .heading {
            margin-bottom: 28px;
        }

        .heading h2 {
            color: #fff;
            font-size: 29px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .heading p {
            color: #8c9bb1;
            font-size: 14px;
        }

        .input-label {
            display: block;
            color: #dce5f3;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .input-box {
            position: relative;
            margin-bottom: 17px;
        }

        .input-box i {
            position: absolute;
            top: 17px;
            left: 16px;
            color: #8295b2;
            z-index: 2;
        }

        .register-input {
            width: 100%;
            height: 49px;
            padding: 10px 15px 10px 45px;
            background: #17243a;
            border: 1px solid #293a55;
            border-radius: 9px;
            color: white;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .register-input:focus {
            border-color: #3b82f6;
            background: #1a2942;
            box-shadow: 0 0 0 3px rgba(59,130,246,0.12);
            color: white;
        }

        .register-input::placeholder {
            color: #71819b;
        }

        .validator {
            display: block;
            color: #fb7185;
            font-size: 11px;
            margin-top: 5px;
            margin-bottom: 5px;
        }

        .register-button {
            width: 100%;
            height: 51px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(90deg, #2563eb, #4f83f1);
            color: white;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 12px;
        }

        .register-button:hover {
            background: linear-gradient(90deg, #1d4ed8, #3b82f6);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37,99,235,0.25);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            color: #8797af;
            font-size: 13px;
        }

        .login-link a {
            color: #60a5fa;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link a:hover {
            color: #93c5fd;
        }

        .secure-text {
            text-align: center;
            margin-top: 25px;
            font-size: 11px;
            color: #64748b;
        }

        @media(max-width: 768px) {
            .register-wrapper {
                max-width: 480px;
                flex-direction: column;
            }

            .register-left {
                width: 100%;
                min-height: 150px;
                padding: 25px 30px;
            }

            .left-content {
                display: none;
            }

            .left-footer {
                margin-top: 30px;
            }

            .left-icon {
                font-size: 90px;
                bottom: 10px;
            }

            .register-right {
                width: 100%;
                padding: 38px 28px;
            }
        }
    </style>
</head>

<body>

    <div class="glow"></div>
    <div class="glow-two"></div>

    <form id="form1" runat="server">

        <div class="register-wrapper">

            <!-- LEFT PANEL -->

            <div class="register-left">

                <div class="brand">
                    <i class="fas fa-layer-group"></i>
                    STAFFFLOW
                </div>

                <div class="left-content">
                    <h1>
                        Start your<br />
                        journey <span>with us.</span>
                    </h1>

                    <p>
                        Join your team workspace and make your daily
                        work more organized. Create your account to
                        manage tasks and stay connected.
                    </p>
                </div>

                <i class="fas fa-users left-icon"></i>

                <div class="left-footer">
                    © 2026 StaffFlow. All rights reserved.
                </div>

            </div>


            <!-- RIGHT PANEL -->

            <div class="register-right">

                <div class="heading">
                    <h2>Create Account</h2>
                    <p>Enter your details to register as a staff member.</p>
                </div>


                <!-- NAME -->

                <label class="input-label">Full Name</label>

                <div class="input-box">
                    <i class="fas fa-user"></i>

                    <asp:TextBox ID="TextBox1"
                        runat="server"
                        CssClass="register-input"
                        placeholder="Enter your full name">
                    </asp:TextBox>
                </div>

                <asp:RegularExpressionValidator
                    ID="RegularExpressionValidator1"
                    runat="server"
                    ControlToValidate="TextBox1"
                    ErrorMessage="Enter a valid name"
                    ValidationExpression="^[A-Za-z ]{3,}$"
                    CssClass="validator">
                </asp:RegularExpressionValidator>

                <asp:RequiredFieldValidator
                    ID="RequiredFieldValidator1"
                    runat="server"
                    ControlToValidate="TextBox1"
                    ErrorMessage="Name is required"
                    CssClass="validator">
                </asp:RequiredFieldValidator>


                <!-- EMAIL -->

                <label class="input-label">Email Address</label>

                <div class="input-box">
                    <i class="fas fa-envelope"></i>

                    <asp:TextBox ID="TextBox3"
                        runat="server"
                        CssClass="register-input"
                        TextMode="Email"
                        placeholder="Enter your email">
                    </asp:TextBox>
                </div>

                <asp:RegularExpressionValidator
                    ID="RegularExpressionValidator2"
                    runat="server"
                    ControlToValidate="TextBox3"
                    ErrorMessage="Enter a valid email address"
                    ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                    CssClass="validator">
                </asp:RegularExpressionValidator>

                <asp:RequiredFieldValidator
                    ID="RequiredFieldValidator2"
                    runat="server"
                    ControlToValidate="TextBox3"
                    ErrorMessage="Email is required"
                    CssClass="validator">
                </asp:RequiredFieldValidator>


                <!-- PASSWORD -->

                <label class="input-label">Password</label>

                <div class="input-box">
                    <i class="fas fa-lock"></i>

                    <asp:TextBox ID="TextBox5"
                        runat="server"
                        TextMode="Password"
                        CssClass="register-input"
                        placeholder="Create a password">
                    </asp:TextBox>
                </div>

                <asp:RegularExpressionValidator
                    ID="RegularExpressionValidator3"
                    runat="server"
                    ControlToValidate="TextBox5"
                    ErrorMessage="Password must contain at least 8 characters"
                    ValidationExpression=".{8,}"
                    CssClass="validator">
                </asp:RegularExpressionValidator>

                <asp:RequiredFieldValidator
                    ID="RequiredFieldValidator3"
                    runat="server"
                    ControlToValidate="TextBox5"
                    ErrorMessage="Password is required"
                    CssClass="validator">
                </asp:RequiredFieldValidator>


                <!-- REGISTER BUTTON -->

                <asp:Button ID="Button1"
                    runat="server"
                    Text="Create Account"
                    CssClass="register-button"
                    OnClick="Button1_Click" />


                <div class="login-link">
                    Already have an account?
                    <a href="login.aspx">Login here</a>
                </div>

                <div class="secure-text">
                    <i class="fas fa-shield-halved"></i>
                    Secure Staff Registration
                </div>

            </div>

        </div>

    </form>

</body>
</html>
