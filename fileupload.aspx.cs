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
    public partial class WebForm13 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            if (FileUpload1.HasFile)
            {


                FileUpload1.SaveAs(Server.MapPath("~/images/" + FileUpload1.FileName));
                int id = Convert.ToInt32(Session["id"]);


                string query = "insert into fileupload values('" + id + "','" + FileUpload1.FileName + "')";
                dpoperation db = new dpoperation();
                DataTable dt = new DataTable();
                dt = db.exetable(query);

            }
            else
            {
                Label1.Text = "no file uploaded";
            }
        }
    }
}