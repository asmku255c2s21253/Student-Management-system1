<%@ Page Language="C#" MasterPageFile="~/userhome.master" AutoEventWireup="true" CodeFile="userhome.aspx.cs" Inherits="userhome" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script language="javascript" type="text/javascript">
    
      function likes(id1)
   {
    location.href='userhome.aspx?id1='+id1;
    }
      function reply(id2)
   {
    location.href='userhome.aspx?id2='+id2;

}
function reply2(id2) {
    location.href = 'viewreplies.aspx?id2=' + id2;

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
   
    
    <div align="center">
    <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>


<div>

      
<table>
<tr>
<td>
    <asp:Label ID="Label8" runat="server" Text="Tweet Text" ForeColor="#993300"></asp:Label> 
    <asp:TextBox ID="TextBox1" runat="server" Width="90%" Height="30px"></asp:TextBox> </td>
  </tr>
   <tr>
   <td>
       <asp:Label ID="Label9" runat="server" Text="Upload Photo" ForeColor="#993300"></asp:Label>
  
         <asp:FileUpload ID="FileUpload1" runat="server" /></td>
    </tr>
    <tr>
    <td>
        <asp:Button ID="Button1" runat="server" Text="Post" CssClass="btn" onclick="Button1_Click1" Width="100%" Height="40px"/>
</td></tr>
</table>
<table align=right>
<tr>
<td>
    <asp:Label ID="Label3" runat="server" Text=""></asp:Label>
</td>
</tr>
<tr>
<td>

   Reply Text
    <asp:TextBox ID="TextBox2" runat="server" Width="90%" Height="30px"></asp:TextBox> </td>
  </tr>
  
    <tr>
    <td>
        <asp:Button ID="Button2" runat="server" Text="Reply" CssClass="btn" onclick="Button2_Click1" Width="100%" Height="40px"/>
</td></tr>
</table>
            <%--<asp:DataList ID="DataList1" runat="server" RepeatColumns="1" RepeatDirection="Horizontal"
   Width="100%" CellPadding="10" CellSpacing="10" Height="207px" BorderColor="Black" BorderStyle="Solid">
   <HeaderTemplate>
     </HeaderTemplate>
   <ItemTemplate>
   <table>
   <tr>
        <td><asp:Image ID="Image1" runat="server" 
         ImageUrl='<%#"~/photos/"+ Eval("userphoto") %>' Height="50px" Width="75px"/>
     
   <asp:Label ID="Label1" runat="server" Text='<%# Eval("username") %>' Font-Bold="True"
         Font-Size="10pt" ForeColor="#336699" Width="100%" />
        
        <asp:Label ID="Label4" runat="server" Text='<%# Eval("replyname") %>' Font-Bold="True"
         Font-Size="10pt" ForeColor="#336699" Width="100%" />

        <asp:Label ID="Label2" runat="server" Text='<%# Eval("tweettext") %>' Font-Bold="True"
         Font-Size="10pt" ForeColor="#336699" Width="100%" />
        <asp:Image ID="Image2" runat="server" 
         ImageUrl='<%#"~/tweetpost/"+ Eval("tweetphoto") %>' Height="100px" Width="175px"/> 
           <a href="javascript:reply('<%#DataBinder.Eval(Container.DataItem,"id") %>')">
                        <h4 style="color:BlueViolet; font-size:12px;">Reply</h4></a> &nbsp;&nbsp;</td>
                                 </tr></table>
                
        </ItemTemplate>
        
   <ItemStyle HorizontalAlign="Center" VerticalAlign="Top"  />
</asp:DataList>	
--%>
<br />
<br />
<br />
<br />
<br />
<br />
    <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" 
                        BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                        CellPadding="4" ForeColor="Black" GridLines="Horizontal" Width="974px" 
                        AllowPaging="True" onpageindexchanging="GridView1_PageIndexChanging" 
                        PageSize="5">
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
                            
                 <asp:TemplateField  HeaderText="PHOTO">
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="85" ImageUrl='<%# "~/photos/" + Eval("userphoto") %>'   />
                    </ItemTemplate>
                   </asp:TemplateField> 
                   

                            
                            <asp:TemplateField HeaderText="Reply">
                 <ItemTemplate>
                    <a href="javascript:reply('<%# DataBinder.Eval(Container.DataItem,"id")%>')" ><h3 style="color:red; text-decoration: underline; font-family: 'Bell MT'; font-size: large; font-weight: 900; font-style: italic;">Reply</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>
              <asp:TemplateField HeaderText="View Replies">
                 <ItemTemplate>
                    <a href="javascript:reply2('<%# DataBinder.Eval(Container.DataItem,"id")%>')" ><h3 style="color:red; text-decoration: underline; font-family: 'Bell MT'; font-size: large; font-weight: 900; font-style: italic;"> View Replies</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>
       
                        </Columns>
                        <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
                        <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
                        <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                    </asp:GridView>
  </div>
  
  <div align="right" 
        style="position:absolute; margin-left:850px; margin-top:650px; top: -31px; left: 24px; border:solid 2px black;">

      

   </div>
    </div>
    <br />
    <br />
    <br />
    
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    
    <br />
    <br />
    <br /><br />
    <br />
    <br />
    
    <br />
    <br />
    <br /><br />
    <br />
    <br />
    
    <br />
    <br />
    <br /><br />
    <br />
    <br />
    
    <br />
    <br />
    <br />
</asp:Content>

