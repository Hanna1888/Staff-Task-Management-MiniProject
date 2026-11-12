using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace masterapplication
{
    public class dpoperation

    {
        public SqlConnection con;
        public SqlCommand cmd;

        public dpoperation()
        {
            con = new SqlConnection("Data Source=DESKTOP-U4KB475\\SQLEXPRESS; Initial Catalog=stafftask;Integrated Security=True");
            cmd = new SqlCommand();
            cmd.Connection = con;
        }
        public SqlConnection getcon()
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            return con;
        }
        public void dbClose()
        {
            con.Close();
        }
        public int exenonquery(string sql)
        {
            getcon();
            cmd.CommandType = CommandType.Text;
            cmd.CommandText = sql;
            int i = cmd.ExecuteNonQuery();
            return i;
        }
        public DataTable exetable(string sql)
        {
            cmd.CommandType = CommandType.Text;
            cmd.CommandText = sql;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

    }
}