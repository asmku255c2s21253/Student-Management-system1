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
using System.Data;
public partial class userhome : System.Web.UI.Page
{
    SqlDataAdapter dadapter;
    DataTable dt;
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = "Welcome " + Session["username"].ToString();

        TextBox2.Enabled = false;
        if (!IsPostBack)
        {
            bin1();
            bin2();
            tweetpost();
            likes();
            share();
            reply();
        }
    }
   
    public void tweetpost()
    {
        
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select * from tweets order by id desc", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView3.DataSource = ds;
            GridView3.DataBind();
        }
    }
    public void bin1()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select * from userreg where username='"+Session["username"].ToString()+"'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            //GridView1.DataSource = ds;
            //GridView1.DataBind();
        }
      
    }
    //protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    //{
    //    GridView1.PageIndex = e.NewPageIndex;
    //    bin1();
    //}
    //protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
    //{

    //}
    public void bin2()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select sum(tweet) as tweet,sum(following) as following,sum(followers) as followers from tweetfollowers where username='" + Session["username"].ToString() + "'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            //GridView2.DataSource = ds;
            //GridView2.DataBind();
        }
       
    }
    //protected void GridView2_PageIndexChanging(object sender, GridViewPageEventArgs e)
    //{
    //   // GridView2.PageIndex = e.NewPageIndex;
    //    bin2();
    //}
    //protected void GridView2_SelectedIndexChanged1(object sender, EventArgs e)
    //{

    //}
  
    private DataTable GetData2()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        using (SqlCommand cmd = new SqlCommand("Select words from stresswords"))
        {
            using (SqlDataAdapter sda = new SqlDataAdapter())
            {
                cmd.Connection = con;
                sda.SelectCommand = cmd;
                using (DataTable dt = new DataTable())
                {
                    sda.Fill(dt);
                    return dt;
                }
            }
        }
    }
    public void userdata()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select * from userreg where username='" + Session["username"].ToString() + "'", con);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session["username"] = dr["username"].ToString();
            Session["profile"] = dr["profile"].ToString();
        }
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        userdata();
        if (FileUpload1.HasFile)
        {
            String aa1 = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
            String SaveLocationsa1 = Server.MapPath("~/tweetpost/") + aa1;
            FileUpload1.PostedFile.SaveAs(SaveLocationsa1);
            DataTable dt = this.GetData2();
                    string intSpacedString = TextBox1.Text;
                    string co;
                    char[] spaceSeparator = new char[] { ' ' };
                    string[] filter;
                    filter = intSpacedString.Split(spaceSeparator, StringSplitOptions.None);

                    int c = 0;
                    foreach (string str in filter)
                    {

                        foreach (DataRow dr2 in dt.Rows)
                        {
                            foreach (DataColumn column in dt.Columns)
                            {
                                string s = dr2[column.ColumnName].ToString();

                                if (s == str)
                                {
                                    c = c + 1;
                                }

                              
                            }
                        }
                    }
                    string url = HttpContext.Current.Request.Url.AbsoluteUri;
                    if (c >= 1)
                    {
                        Class1 getcon1 = new Class1();
                        SqlConnection con1 = getcon1.connect();
                        SqlCommand cmd1 = new SqlCommand("insert into tweets values('" + Session["username"].ToString() + "','" + Session["profile"].ToString() + "','" + TextBox1.Text + "','" + aa1 + "','0','0','0','" + DateTime.Now.ToString("dd/MM/yyyy") + "','spam','','"+url+"')", con1);
                        cmd1.ExecuteNonQuery();
                        tweetpost();
                        check();
                        ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Tweet Posted Successfully');</script>");
   
                    }
                    else
                    {
                        Class1 getcon1 = new Class1();
                        SqlConnection con1 = getcon1.connect();
                        SqlCommand cmd1 = new SqlCommand("insert into tweets values('" + Session["username"].ToString() + "','" + Session["profile"].ToString() + "','" + TextBox1.Text + "','" + aa1 + "','0','0','0','" + DateTime.Now.ToString("dd/MM/yyyy") + "','unspam','','')", con1);
                        cmd1.ExecuteNonQuery();
                        tweetpost();
                        check();
                         ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Tweet Posted Successfully');</script>");
   
                    }
        }
        else
        {
            DataTable dt = this.GetData2();
              string intSpacedString = TextBox1.Text;
                 
                    char[] spaceSeparator = new char[] { ' ' };
                    string[] filter;
                    filter = intSpacedString.Split(spaceSeparator, StringSplitOptions.None);

                    int c = 0;
                    foreach (string str in filter)
                    {

                        foreach (DataRow dr2 in dt.Rows)
                        {
                            foreach (DataColumn column in dt.Columns)
                            {
                                string s = dr2[column.ColumnName].ToString();

                                if (s == str)
                                {
                                    c = c + 1;
                                }

                              
                            }
                        }
                    }
                    if (c >= 1)
                    {
                        Class1 getcon1 = new Class1();
                        SqlConnection con1 = getcon1.connect();
                        SqlCommand cmd1 = new SqlCommand("insert into tweets values('" + Session["username"].ToString() + "','" + Session["profile"].ToString() + "','" + TextBox1.Text + "','','0','0','0','" + DateTime.Now.ToString("dd/MM/yyyy") + "','spam','')", con1);
                        cmd1.ExecuteNonQuery();
                        tweetpost();
                        check();
                      //  ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Tweets negative');</script>");
   
                    }
                    else
                    {
                      Class1 getcon1 = new Class1();
                        SqlConnection con1 = getcon1.connect();
                        SqlCommand cmd1 = new SqlCommand("insert into tweets values('" + Session["username"].ToString() + "','" + Session["profile"].ToString() + "','" + TextBox1.Text + "','','0','0','0','" + DateTime.Now.ToString("dd/MM/yyyy") + "','unspam','')", con1);
                        cmd1.ExecuteNonQuery();
                        tweetpost();
                        check();
                        //ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Tweets positive');</script>");
   
                    }
        }
        }
    public void check()
    {
         Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select count(*) from tweetfollowers where username='" + Session["username"].ToString() + "'", con);
       int count=Convert.ToInt32(cmd.ExecuteScalar());
       if (count == 0)
       {
           Class1 getcon1 = new Class1();
           SqlConnection con1 = getcon1.connect();
           SqlCommand cmd1 = new SqlCommand("insert into tweetfollowers values('" + Session["username"].ToString() + "','1','0','0')", con1);
           cmd1.ExecuteNonQuery();
          

       }
       else
       {
           Class1 getcon2 = new Class1();
           SqlConnection con2 = getcon2.connect();
           SqlCommand cmd2 = new SqlCommand("update tweetfollowers set tweet=tweet+1 where username='" + Session["username"].ToString() + "'", con2);
           cmd2.ExecuteNonQuery();
       }
    }
    public void likes()
    {
        if (Request.QueryString["id1"] != null)
        {
            Class1 getcon = new Class1();
            SqlConnection con = getcon.connect();
            SqlCommand cmd = new SqlCommand("update tweets set likes=likes+1 where id='" + Request.QueryString["id1"].ToString() + "'", con);
            cmd.ExecuteNonQuery();
         //   ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Deleted Successfully!!!');</script>");
            tweetpost();
        }
    }
    public void share()
    {
        if (Request.QueryString["id3"] != null)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("select * from tweets where id='" + Request.QueryString["id3"].ToString() + "'", con1);
            SqlDataReader dr = cmd1.ExecuteReader();
            if (dr.Read())
            {
                Session["id"] = dr["id"].ToString();
                Session["tweettext"] = dr["tweettext"].ToString();
                Session["tweetphoto"] = dr["tweetphoto"].ToString();
                Session["status"] = dr["status"].ToString();
               
                //tweetpost();
                if (Session["status"].ToString() == "stress")
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Cannot Share!!!Try Another');</script>");
          
                }
                else
                {
                    userdata();
                    Class1 getcon3 = new Class1();
                    SqlConnection con3= getcon3.connect();
                    SqlCommand cmd3 = new SqlCommand("insert into tweets values('" + Session["username"].ToString() + "','" + Session["profile"].ToString() + "','" + Session["tweettext"].ToString() + "','" + Session["tweetphoto"].ToString() + "','0','0','0','" + DateTime.Now.ToString("dd/MM/yyyy") + "','unstress','')", con3);
                    cmd3.ExecuteNonQuery();

                    Class1 getcon = new Class1();
                    SqlConnection con = getcon.connect();
                    SqlCommand cmd = new SqlCommand("update tweets set share=share+1 where id='" + Session["id"].ToString() + "'", con);
                    cmd.ExecuteNonQuery();
                    tweetpost();
                    check();
                }
            }
        }
    }
    public void reply()
    {
        if (Request.QueryString["id2"] != null)
        {
            TextBox2.Enabled = true;
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("select * from tweets where id='" + Request.QueryString["id2"].ToString() + "'", con1);
            SqlDataReader dr = cmd1.ExecuteReader();
            if (dr.Read())
            {
               Label3.Text= dr["id"].ToString();
               Session["tweetuser"] = dr["username"].ToString();
                Session["userphoto"] = dr["userphoto"].ToString();
               Session["tweettext"] = dr["tweettext"].ToString();
               Session["tweetphoto"] = dr["tweetphoto"].ToString();
               
           
            }
        }
    }

    protected void Button2_Click1(object sender, EventArgs e)
    {
     //   String u=Session["username"].ToString();
     //String u1=TextBox2.Text;
     //   String u2= u +":"+u1;
     //   Class1 getcon = new Class1();
     //   SqlConnection con = getcon.connect();
     //   SqlCommand cmd = new SqlCommand("update tweets set reply=reply+1,replyname='"+u2+"' where id='" + Label3.Text + "'", con);
     //   cmd.ExecuteNonQuery();
     //   tweetpost();
       // check();

          Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd1 = new SqlCommand("insert into replytweet values('" + Request.QueryString["id2"].ToString() + "','" + Session["tweetuser"].ToString() + "','" + Session["userphoto"].ToString() + "','" + Session["tweettext"].ToString() + "','"+ Session["tweetphoto"].ToString()+"','"+Session["username"].ToString()+"','"+DateTime.Now.ToString()+"','active','" + TextBox2.Text + "')", con1);
        cmd1.ExecuteNonQuery();
       // tweetpost();
       // check();
        
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView3.PageIndex = e.NewPageIndex;
        tweetpost();
    }
}
