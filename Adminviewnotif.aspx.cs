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
    public partial class WebForm16 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string query = "SELECT * FROM notification INNER JOIN users ON notification.id = users.id";

                dpoperation db = new dpoperation();

                DataTable dt = db.exetable(query);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}