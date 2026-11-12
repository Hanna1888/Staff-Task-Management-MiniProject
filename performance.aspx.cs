using masterapplication;
using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniproject
{
    public partial class WebForm14 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string query = "select *from users";
                dpoperation db = new dpoperation();

                DataTable dt = new DataTable();
                dt = db.exetable(query);
                dropdownlist1.DataSource = dt;
                dropdownlist1.DataTextField = "name";
                dropdownlist1.DataValueField = "id";
                dropdownlist1.DataBind();

            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(dropdownlist1.SelectedValue);

            string query = "insert into performance values(" + id + ",'" + dropdownlist2.Text + "','" + dropdownlist3.Text + "','" + dropdownlist4.Text + "','" + textbox1.Text + "','" + DateTime.Now.ToString("yyyy-MM-dd") + "')";

            dpoperation db = new dpoperation();
            db.exenonquery(query);




            
        }
    }
}