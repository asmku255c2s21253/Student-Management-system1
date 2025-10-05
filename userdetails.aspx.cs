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
using System.Net;
using System.Net.Mail;
public partial class userdetails : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (!IsPostBack)
        //{
           
            active();
           block();
        ///}
        //string url = HttpContext.Current.Request.Url.AbsoluteUri;
        //Response.Write(url);

        bin1();
        //url add and view and mail click;
    }

    public void bin1()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand("select * from userreg order by id asc", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Not found');</script>");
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

    public void active()
    {

        if (Request.QueryString["id"]!=null)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("select * from userreg where id='" + Request.QueryString["id"].ToString() + "'", con1);
            SqlDataReader dr = cmd1.ExecuteReader();
            while (dr.Read())
            {
                Session["username1"] = dr["username"].ToString();
                Session["emailid1"] = dr["emailid"].ToString();
                Class1 getcon2 = new Class1();
                SqlConnection con2= getcon2.connect();
         

                SqlCommand cmd2 = new SqlCommand("update userreg  set status='Active' where id='" + Request.QueryString["id"].ToString() + "'", con2);
                cmd2.ExecuteNonQuery();
                MailMessage msg = new MailMessage(new MailAddress("testmailsend20@gmail.com"), new MailAddress(Session["emailid1"].ToString()));
                msg.Subject = "User Activation";
                msg.IsBodyHtml = true;
                msg.Body = "Username   " + Session["username1"].ToString() + " Your Account Is Activated";
                System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("testmailsend20@gmail.com", "dotnet_123");
                SmtpClient smclient = new SmtpClient();
                smclient.EnableSsl = true;
                smclient.UseDefaultCredentials = false;
                smclient.Credentials = nwcred;
                smclient.Host = "smtp.gmail.com";
                smclient.Port = 587;
                smclient.Send(msg);
                Response.Write("<script>alert('Mail Sent Successfully')</script>");
            }
            dr.Close();
        }
    }


    public void block()
    {
        if (Request.QueryString["id1"]!=null)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("select * from userreg where id='" + Request.QueryString["id1"].ToString() + "'", con1);
            SqlDataReader dr = cmd1.ExecuteReader();
            while (dr.Read())
            {
                Session["username1"] = dr["username"].ToString();
                Session["emailid1"] = dr["emailid"].ToString();
                Class1 getcon2 = new Class1();
                SqlConnection con2 = getcon2.connect();


                SqlCommand cmd2 = new SqlCommand("update userreg  set status='De Active' where id='" + Request.QueryString["id1"].ToString() + "'", con2);
                cmd2.ExecuteNonQuery();
                MailMessage msg = new MailMessage(new MailAddress("testmailsend20@gmail.com"), new MailAddress(Session["emailid1"].ToString()));
                msg.Subject = "User Blogged";
                msg.IsBodyHtml = true;
                msg.Body = "Username   " + Session["username1"].ToString() + " Your Account Is De Activated";
                System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("testmailsend20@gmail.com", "dotnet_123");
                SmtpClient smclient = new SmtpClient();
                smclient.EnableSsl = true;
                smclient.UseDefaultCredentials = false;
                smclient.Credentials = nwcred;
                smclient.Host = "smtp.gmail.com";
                smclient.Port = 587;
                smclient.Send(msg);
                Response.Write("<script>alert('Mail Sent Successfully')</script>");
            }
            dr.Close();
        }
    }
}
