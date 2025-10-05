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
public partial class overallstress : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            LoadChartData();
            Normaldata();
        }
    }
    private void LoadChartData()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();

        string query = "select count(*) as Stress,username from tweets where status='stress' group by username";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataSet ds = new DataSet();
        da.Fill(ds);

        Chart1.DataSource = ds;
        Chart1.Series["Series1"].XValueMember = "username";
        Chart1.Series["Series1"].YValueMembers = "Stress";

        Chart1.DataBind();
    }
    private void Normaldata()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();

        string query = "select count(*) as Stress,username from tweets where status!='stress' group by username";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataSet ds = new DataSet();
        da.Fill(ds);

        Chart2.DataSource = ds;
        Chart2.Series["Series1"].XValueMember = "username";
        Chart2.Series["Series1"].YValueMembers = "Stress";

        Chart2.DataBind();
    }
}
