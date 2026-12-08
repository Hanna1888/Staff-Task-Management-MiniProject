using masterapplication;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniproject
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string query = "select *from users";
                dpoperation db = new dpoperation();

                DataTable dt = new DataTable();
                dt = db.exetable(query);
                DropDownList1.DataSource = dt;
                DropDownList1.DataTextField = "name";
                DropDownList1.DataValueField ="id";
                DropDownList1.DataBind();

            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {

            int id = Convert.ToInt32(DropDownList1.SelectedValue);

            string query = "insert into tasks values('" + id + "','" + TextBox1.Text + "','" + DateTime.Now.ToString("yyyyMMdd") + "','" + Calendar1.SelectedDate.ToString("yyyyMMdd") + "','pending')";

            dpoperation db = new dpoperation();
            db.exenonquery(query);
            Response.Redirect("viewtasksadm.aspx");
        }
    }
}