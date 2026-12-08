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
            int id = Convert.ToInt32(Session["id"]);

            dpoperation db = new dpoperation();

            if (FileUpload1.HasFile)
            {
                string filename = FileUpload1.FileName;

                string path=Server.MapPath("~/images/" + filename);
                FileUpload1.SaveAs(path);

                string check = "select * from fileupload where id='" + id + "'";
                DataTable dt = db.exetable(check);

                if (dt.Rows.Count > 0)
                {
                    string query = "update fileupload set filename='" + FileUpload1.FileName + "' where id='" + id + "'";
                    db.exenonquery(query);
                }
                else
                {
                    string query = "insert into fileupload(id,filename) values('"+id+ "','"+filename+"'')";
                    db.exenonquery(query);
                }

                Response.Redirect("staffprofile.aspx");
            }
            else
            {
                Label1.Text = "No new photo selected. Existing photo remains unchanged.";
            }
        }
    }
}