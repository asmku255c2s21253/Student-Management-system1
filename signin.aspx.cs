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
public partial class signin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select * from userreg where username='" + TextBox1.Text + "' and pwd='" + TextBox2.Text + "'", con);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session["username"] = TextBox1.Text;
            TextBox2.Text = dr["pwd"].ToString();
            Session["photo"] = dr["profile"].ToString();
            Session["status"] = dr["status"].ToString();

            if (Session["status"].ToString() == "Active")
            {
                Response.Redirect("userhome.aspx");
            }

            if (Session["status"].ToString() == "Block")
            {
                ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Your Account  Is Blocked Contact  Your Admin');</script>");
   
            }
            if (Session["status"].ToString() == "Deactive")
            {
                ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Please Wait From Admin Approvel');</script>");

            }
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Invalid Username and Password.Register Pls');</script>");
        }
    }
}
