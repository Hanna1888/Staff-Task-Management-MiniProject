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
    public partial class WebForm12 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                int id = Convert.ToInt32(Session["id"]);

                string query = "select * from users where id='" + id + "'";
                dpoperation db = new dpoperation();
                DataTable dt = new DataTable();
                dt = db.exetable(query);

                if (dt.Rows.Count > 0)
                {
                    TextBox1.Text = dt.Rows[0]["id"].ToString();
                    TextBox2.Text = dt.Rows[0]["name"].ToString();
                    TextBox3.Text = dt.Rows[0]["email"].ToString();
                    TextBox5.Text = dt.Rows[0]["password"].ToString();
                    lblName.Text = dt.Rows[0]["name"].ToString();


                }

                string query1 = "select * from fileupload where id='" + id + "'";
                dpoperation db1 = new dpoperation();
                DataTable dt1 = new DataTable();
                dt1 = db1.exetable(query1);

                if (dt1.Rows.Count > 0)
                {
                    string filename = dt1.Rows[0]["filename"].ToString();
                    Image1.ImageUrl = ResolveUrl("~/images/" + filename);
                }
                
            }


        }
    }
    }

