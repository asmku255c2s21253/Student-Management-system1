using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class searchfrnd : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack != null)
        {
            accept();
        }
    }
    public void getdata()
    {

        Class1 jj = new Class1();
        SqlConnection conn = jj.connect();

        SqlCommand cmd = new SqlCommand("select username,emailid,profile from userreg where username='" + TextBox1.Text + "'", conn);

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        getdata();
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        getdata();

    }
    public void accept()
    {

        if (Request.QueryString["username"] != null)
        {

            Class1 jj = new Class1();
            SqlConnection conn = jj.connect();
            SqlCommand cmd = new SqlCommand("insert into request values ('" + Session["username"].ToString() + "','" + Request.QueryString["username"].ToString() + "','" + DateTime.Now.ToString("dd/MM/yy") + "','" + Session["photo"].ToString() + "','unfriend')", conn);
            cmd.ExecuteNonQuery();
            Response.Write("<script> alert('Friend Request Send')</script>");

        }
    }
    public void profile()
    {
        if (Request.QueryString["username1"] != null)
        {

            Response.Redirect("proview.aspx");
        }

    }
   
}
