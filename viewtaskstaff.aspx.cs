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
    public partial class WebForm10 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadtasks();
            }
        }

        void loadtasks()
        {
            int id = Convert.ToInt32(Session["id"]);

                string query = "select * from tasks where id='" + id + "'";
                dpoperation db = new dpoperation();
                DataTable dt = new DataTable();

                dt = db.exetable(query);

                GridView1.DataSource = dt;
                GridView1.DataBind();

            }
        

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            
            Button btn = (Button)sender;
            GridViewRow row = (GridViewRow)btn.NamingContainer;

            int taskid = Convert.ToInt32(btn.CommandArgument);
            DropDownList ddl = (DropDownList)row.FindControl("ddlStatus");
            string status = ddl.SelectedValue;

            string query = "update tasks set status='"+status+"' where taskid='" + taskid + "'";

            dpoperation db = new dpoperation();
            db.exenonquery(query);
            loadtasks();

            Response.Redirect("viewtaskstaff.aspx");
        }
        
    }
}