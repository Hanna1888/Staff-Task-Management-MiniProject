<%@ Page Title="" Language="C#"  AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="miniproject.WebForm2" %>




<!DOCTYPE html>
<html>
<head runat="server">
    <title>Staff Registration</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="css/styles.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #101d35, #243b63, #42618d);
            font-family: Arial, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .register-container {
            width: 100%;
            max-width: 480px;
            padding: 20px;
        }

        .register-card {
            background: white;
            border-radius: 18px;
            padding: 40px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.25);
        }

        .register-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .register-heading h2 {
            color: #243b63;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .register-heading p {
            color: #8993a4;
            font-size: 14px;
        }

        .input-label {
            color: #34445f;
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 8px;
            display: block;
        }

        .register-input {
            width: 100%;
            height: 48px;
            border: 1px solid #dce2ec;
            border-radius: 9px;
            padding: 10px 14px;
            margin-bottom: 20px;
            outline: none;
            box-sizing: border-box;
            transition: 0.3s;
        }

        .register-input:focus {
            border-color: #42618d;
            box-shadow: 0 0 0 3px rgba(66,97,141,0.12);
        }

        .register-button {
            width: 100%;
            height: 49px;
            border: none;
            border-radius: 9px;
            background: #243b63;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .register-button:hover {
            background: #172945;
        }

        .login-link {
            text-align: center;
            margin-top: 24px;
            color: #7b8494;
            font-size: 14px;
        }

        .login-link a {
            color: #243b63;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        @media(max-width: 480px) {
            .register-card {
                padding: 28px 22px;
            }
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <div class="register-container">

            <div class="register-card">

                <div class="register-heading">
                    <h2>Create Account</h2>
                    <p>Register to access your staff dashboard</p>
                </div>

                <label class="input-label">Full Name</label>

                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="register-input"
                    placeholder="Enter your full name">
                </asp:TextBox>

                <label class="input-label">
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="enter name" ForeColor="Red" ValidationExpression="^[A-Za-z ]{3,}$"></asp:RegularExpressionValidator>
&nbsp;&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="***" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <br />
                Email Address</label>

                <asp:TextBox ID="TextBox3" runat="server"
                    CssClass="register-input"
                    TextMode="Email"
                    placeholder="Enter your email">
                </asp:TextBox>

                <label class="input-label">
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextBox3" ErrorMessage="enter in correct form" ForeColor="Red" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"></asp:RegularExpressionValidator>
&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox3" ErrorMessage="***" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <br />
                Password</label>

                <asp:TextBox ID="TextBox5" runat="server"
                    CssClass="register-input"
                    TextMode="Password"
                    placeholder="Create a password">
                </asp:TextBox>

                <label class="input-label">
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TextBox5" ErrorMessage="enter password" ForeColor="Red" ValidationExpression=".{8,}"></asp:RegularExpressionValidator>
&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox5" ErrorMessage="***" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <br />
                </label>

                <asp:Button ID="Button1" runat="server"
                    Text="Create Account"
                    CssClass="register-button"
                    OnClick="Button1_Click" />

                <div class="login-link">
                    Already have an account?
                    <a href="login.aspx">Login here</a>
                </div>

            </div>

        </div>

    </form>

</body>
</html>

