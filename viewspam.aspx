<%@ Page Title="" Language="C#" MasterPageFile="~/adminhome.master" AutoEventWireup="true" CodeFile="viewspam.aspx.cs" Inherits="viewspam" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script language="javascript" type="text/javascript">
    
      function del(id1)
   {
    location.href='viewspam.aspx?id1='+id1;
    }
      function reply(id2)
   {
    location.href='userhome.aspx?id2='+id2;

}
function reply2(id2) {
    location.href = 'adminviewreplies.aspx?id2=' + id2;

}
      function share(id3)
   {
    location.href='userhome.aspx?id3='+id3;
    }
        </script>
        <style type="text/css">


fieldset {
    border: 1px solid #c6c7cc;
  border-radius: 6px;
  font: 14px/1.4 "Helvetica Neue", Helvetica, Arial, sans-serif;
  overflow: hidden;
  width: 300px;
  margin-right:200px;
}
input {
  border-radius: 5px;
  font: 14px/1.4 "Helvetica Neue", Helvetica, Arial, sans-serif;
  margin: 0;
}
.account-info {
  padding: 20px 20px 0 20px;
}
.account-info label {
  color: #FFF;
  display: block;
  font-weight: bold;
  margin-bottom: 20px;
}
.account-info input,select {
  background: #fff;
  border: 1px solid #c6c7cc;
   box-shadow: inset 0 1px 1px rgba(0, 0, 0, .1);
  color: #636466;
  padding: 2px;
  margin-top: 6px;
  width: 150;
}
.account-action {
  background: #f0f0f2;
  border-top: 1px solid #c6c7cc;
  padding: 20px;
align:center;
}
.account-action .btn {
  background: linear-gradient(#49708f, #293f50);
  border: 0;
  color: #fff;
  cursor: pointer;
  font-weight: bold;
  float: center;
  padding: 8px 16px;
}
.account-action label {
  color:black;
  font-size: 12px;
  float: center;
  margin: 10px 0 0 20px;
}
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" 
                        BackColor="White" BorderColor="#CCCCCC" 
    BorderStyle="None" BorderWidth="1px" 
                        CellPadding="4" ForeColor="Black" Width="974px" 
                        AllowPaging="True" 
                        PageSize="5" 
    onpageindexchanging="GridView3_PageIndexChanging">
                        <Columns>
                            <asp:BoundField DataField="id" HeaderText="S.No">
                                <ItemStyle Font-Bold="True" Font-Italic="True" />
                            </asp:BoundField>
                            <asp:BoundField DataField="username" HeaderText="Twitted By">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            <asp:BoundField DataField="tweettext" HeaderText="Twitt Message">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            <asp:BoundField DataField="postdatetime" HeaderText="Date Of Post">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            <asp:BoundField DataField="twitturl" HeaderText="Twitturl">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            
                 <asp:TemplateField  HeaderText="PHOTO">
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="85" ImageUrl='<%# "~/photos/" + Eval("userphoto") %>'   />
                    </ItemTemplate>
                   </asp:TemplateField> 
                
                          
                          
              <asp:TemplateField HeaderText="View Replies">
                 <ItemTemplate>
                    <a href="javascript:reply2('<%# DataBinder.Eval(Container.DataItem,"id")%>')" ><h3 style="color:red; text-decoration: underline; font-family: 'Bell MT'; font-size: large; font-weight: 900; font-style: italic;"> View Replies</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>
        <asp:TemplateField HeaderText="Delete">
                 <ItemTemplate>
                    <a href="javascript:del('<%# DataBinder.Eval(Container.DataItem,"id")%>')" ><h3 style="color:red; text-decoration: underline; font-family: 'Bell MT'; font-size: large; font-weight: 900; font-style: italic;"> Delete</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
                        <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
                        <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                    </asp:GridView>
  </div>

</asp:Content>

