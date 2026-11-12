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
    public partial class WebForm11 : System.Web.UI.Page
    {
        
            protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                int id = Convert.ToInt32(Session["id"]);

                string query = "select * from notification where id='"+id+"'";

                dpoperation db = new dpoperation();
                DataTable dt = new DataTable();

                dt = db.exetable(query);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
        

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}