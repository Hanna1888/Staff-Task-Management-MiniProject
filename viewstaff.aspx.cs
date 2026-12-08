using masterapplication;
using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniproject
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        dpoperation db = new dpoperation();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bindstaff();
            }
        }

        void bindstaff()
        {
            string query = "select * from users where type='staff'";

            DataTable dt = db.exetable(query);

            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            bindstaff();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            GridViewRow row = GridView1.Rows[e.RowIndex];

            string name = ((TextBox)row.Cells[1].Controls[0]).Text;
            string email = ((TextBox)row.Cells[2].Controls[0]).Text;
            string password = ((TextBox)row.Cells[3].Controls[0]).Text;

            string query = "update users set name='" + name +
                           "', email='" + email +
                           "', password='" + password +
                           "' where id=" + id;

            db.exenonquery(query);

            GridView1.EditIndex = -1;
            bindstaff();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            bindstaff();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            string query = "delete from users where id=" + id;

            db.exenonquery(query);

            bindstaff();
        }
    }
}