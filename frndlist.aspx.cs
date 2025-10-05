using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class frndlist : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = "Welcome " + Session["username"].ToString();
        get();
        if (!IsPostBack)
        {
            acc();
            rej();
        }

    }
    public void get()
    {
        Class1 jj = new Class1();
        SqlConnection conn = jj.connect();
        SqlCommand cmd = new SqlCommand("select postid,fromreq,toreq,date,status,photo from request where  fromreq='" + Session["username"].ToString() + "' or toreq='" + Session["username"].ToString() + "'", conn);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
    }

    public void acc()
    {

        if (Request.QueryString["postid"] != null)
        {

            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("update request set status='friend' where postid='" + Request.QueryString["postid"].ToString() + "'", con1);
            cmd1.ExecuteNonQuery();
            Response.Write("<script>alert('Friend Request Accepted Successfully')</script>");
            get();
        }
    }
    public void rej()
    {

        if (Request.QueryString["postid1"] != null)
        {

            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("update request set status='unfriend' where postid='" + Request.QueryString["postid1"].ToString() + "'", con1);
            cmd1.ExecuteNonQuery();
            Response.Write("<script>alert('Friend Request Rejected Successfully')</script>");
            get();
        }
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        get();
    }
}
