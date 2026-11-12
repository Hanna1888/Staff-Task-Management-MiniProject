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
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

       
            protected void Button2_Click(object sender, EventArgs e)
        {
            string query = "select * from users where email='"+TextBox1.Text+"' and password='"+TextBox2.Text+"'";

            dpoperation db = new dpoperation();
            DataTable dt = new DataTable();
            dt = db.exetable(query);

            if (dt.Rows.Count > 0)
            {
                Session["id"] = dt.Rows[0]["id"].ToString();

                if (dt.Rows[0]["type"].ToString() == "admin")
                {
                    Response.Redirect("adminhome.aspx");
                }
                else
                {
                    Response.Redirect("staffhome.aspx");
                }
            }
           
    }
    }
}