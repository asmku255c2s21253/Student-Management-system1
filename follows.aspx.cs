using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

using System.Data.SqlClient;
using System.IO;
using System.Text;
public partial class follows : System.Web.UI.Page
{
    SqlDataAdapter dadapter;
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            bin1();
            bin2();
            tweetpost();
            followuser();
        }

    }
    public void tweetpost()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        dadapter = new SqlDataAdapter("select * from userreg", con);
        dt = new DataTable();
        dadapter.Fill(dt);
        dadapter.Dispose();
        DataList1.DataSource = dt;
        DataList1.DataBind();
    }
    public void bin1()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select * from userreg where username='" + Session["username"].ToString() + "'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        bin1();
    }
    protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
    {

    }
    public void bin2()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select tweet,following,followers from tweetfollowers where username='" + Session["username"].ToString() + "'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView2.DataSource = ds;
            GridView2.DataBind();
        }

    }
    protected void GridView2_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView2.PageIndex = e.NewPageIndex;
        bin2();
    }
    protected void GridView2_SelectedIndexChanged1(object sender, EventArgs e)
    {

    }
    public void followuser()
    {
        if (Request.QueryString["id1"] != null)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("select * from userreg where id='" + Request.QueryString["id1"].ToString() + "'", con1);
            SqlDataReader dr = cmd1.ExecuteReader();
            if (dr.Read())
            {
                Session["users"] = dr["username"].ToString();
                
                    
                  

                    Class1 getcon = new Class1();
                    SqlConnection con = getcon.connect();
                    SqlCommand cmd = new SqlCommand("update tweetfollowers set followers=followers+1 where username='" + Session["users"].ToString() + "'", con);
                    cmd.ExecuteNonQuery();
                    follow1();
                    bin2();
                
                }
            }
        }
    public void follow1()
    {
        Class1 getcon3 = new Class1();
        SqlConnection con3 = getcon3.connect();
        SqlCommand cmd3 = new SqlCommand("update tweetfollowers set following=following+1 where username='" + Session["username"].ToString() + "'", con3);
        cmd3.ExecuteNonQuery();
    }
}
