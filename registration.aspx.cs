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
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = " insert into users values('" + TextBox1.Text + "','" + TextBox3.Text + "','" + TextBox5.Text + "','staff')";
            dpoperation db = new dpoperation();
            DataTable dt = db.exetable(query);

        }
    }
}