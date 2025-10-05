<%@ Page Title="" Language="C#" MasterPageFile="~/userhome.master" AutoEventWireup="true" CodeFile="mytweets.aspx.cs" Inherits="mytweets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">

    function del(id1) 
  {
    location.href = 'mytweets.aspx?id1=' + id1;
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
<%--<div align="left" style="margin-left:0px;">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" 
       PageSize="5" onselectedindexchanged="GridView1_SelectedIndexChanged1" 
              Height="198px" Font-Bold="True"  HorizontalAlign="Center" 
            CellPadding="2" GridLines="None" 
         style="width: 283px; margin-left:50px;" 
                ForeColor="Black" BackColor="white" 
        BorderColor="white" BorderWidth="1px" >
            <RowStyle HorizontalAlign="Center"/>
                <Columns>
            <asp:BoundField DataField="username" HeaderText=""/>
            <asp:TemplateField  HeaderText="">
                 <ItemTemplate>
                     <asp:Image ID="profile" runat="server" Height="100" Width="100px" ImageUrl='<%# "~/photos/"+Eval("profile") %>'   />
                 </ItemTemplate>
             </asp:TemplateField>
                 </Columns>
            <FooterStyle BackColor="Tan" />
            <PagerStyle ForeColor="DarkSlateBlue" HorizontalAlign="Center" 
                BackColor="white" />
            <SelectedRowStyle BorderColor="white" BackColor="white" 
                ForeColor="GhostWhite"  />
            <HeaderStyle BorderColor="white"  HorizontalAlign="Center" BackColor="white" 
                Font-Bold="True" />
            <AlternatingRowStyle BackColor="white" />
        </asp:GridView>
         <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" 
            OnPageIndexChanging="GridView2_PageIndexChanging" AllowPaging="True" 
       PageSize="5" onselectedindexchanged="GridView2_SelectedIndexChanged1" 
              Height="198px" Font-Bold="True"  HorizontalAlign="Center" 
            CellPadding="2" GridLines="None" 
         style="width:283px; margin-left:50px;" 
                ForeColor="Black" BackColor="LightGoldenrodYellow" 
        BorderColor="Tan" BorderWidth="1px" >
            <RowStyle HorizontalAlign="Center"/>
                <Columns>
            
                 </Columns>
            <FooterStyle BackColor="Tan" />
            <PagerStyle ForeColor="DarkSlateBlue" HorizontalAlign="Center" 
                BackColor="PaleGoldenrod" />
            <SelectedRowStyle BorderColor="Orange" BackColor="DarkSlateBlue" 
                ForeColor="GhostWhite"  />
            <HeaderStyle BorderColor="Orange"  HorizontalAlign="Center" BackColor="Tan" 
                Font-Bold="True" />
            <AlternatingRowStyle BackColor="PaleGoldenrod" />
        </asp:GridView>
</div>--%>

<div>

      

        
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

