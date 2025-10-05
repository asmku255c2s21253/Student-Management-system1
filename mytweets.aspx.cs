using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class mytweets : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = "Welcome " + Session["username"].ToString();

       
           
            

                get();

                del();
       
    }

    public void get()
    {
        Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd2 = new SqlCommand("select * from tweets where username='" + Session["username"].ToString() + "'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView3.DataSource = ds;
            GridView3.DataBind();
        }
    }


    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView3.PageIndex = e.NewPageIndex;
        get();
    }
    public void del()
    {

        if (Request.QueryString["id1"] != null)
        {

            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("delete   from tweets where id='" + Request.QueryString["id1"].ToString() + "'", con1);
            cmd1.ExecuteNonQuery();
            Response.Write("<script>alert('Spam Twitt Deleted Successfully')</script>");
            get();
        }
    }
}
