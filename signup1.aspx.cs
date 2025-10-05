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
public partial class signup1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["username"].ToString() != null)
        {
            TextBox1.Text = Request.QueryString["username"].ToString();
        }
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        String aa1 = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
        String SaveLocationsa1 = Server.MapPath("~/photos/") + aa1;
        FileUpload1.PostedFile.SaveAs(SaveLocationsa1);
        Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd1 = new SqlCommand("update userreg set country='"+DropDownList1.SelectedItem.Text+"',phoneno='"+TextBox3.Text+"',profile='"+aa1+"' where username='"+TextBox1.Text+"'", con1);
        cmd1.ExecuteNonQuery();
        ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Register Successfully');</script>");
    }
}