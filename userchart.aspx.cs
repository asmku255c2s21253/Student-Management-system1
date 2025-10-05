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
using System.Web.UI.DataVisualization.Charting;
public partial class userstress : System.Web.UI.Page
{
    SqlDataAdapter dadapter;
    DataSet dset;
    DataSet DS = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            string sql1 = "select distinct username from userreg";

            if (!this.IsPostBack)
            {
                dadapter = new SqlDataAdapter(sql1, con1);
                dset = new DataSet();
                dadapter.Fill(dset);
                DropDownList1.DataSource = dset.Tables[0];
                DropDownList1.DataTextField = "username";
                DropDownList1.DataValueField = "username";
                DropDownList1.DataBind();
            }
            DropDownList1.Items.Add("--Select Username--");
            DropDownList1.Items.FindByValue("--Select Username--").Selected = true;
        }
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadChartData();
        Normaldata();
    }
    private void LoadChartData()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();

        string query = "select count(*) as spam,username from tweets where username='"+DropDownList1.SelectedValue+"' and status='spam' group by username";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataSet ds = new DataSet();
        da.Fill(ds);

        Chart1.DataSource = ds;
        Chart1.Series["Series1"].XValueMember = "username";
        Chart1.Series["Series1"].YValueMembers = "spam";
      
        Chart1.DataBind();
    }
    private void Normaldata()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();

        string query = "select count(*) as spam,username from tweets where username='" + DropDownList1.SelectedValue + "' and status!='spam' group by username";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataSet ds = new DataSet();
        da.Fill(ds);

        Chart2.DataSource = ds;
        Chart2.Series["Series1"].XValueMember = "username";
        Chart2.Series["Series1"].YValueMembers = "spam";

        Chart2.DataBind();
    }
}
