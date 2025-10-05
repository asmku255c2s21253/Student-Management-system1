<%@ Page Language="C#" MasterPageFile="~/userhome.master" AutoEventWireup="true" CodeFile="follows.aspx.cs" Inherits="follows" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
    
      function followuser(id1)
   {
    location.href='follows.aspx?id1='+id1;
    }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div align="center">
<div align="left" style="margin-left:0px;">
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
            <asp:BoundField DataField="tweet" HeaderText="Tweet"/>
        <asp:BoundField DataField="following" HeaderText="Following"/>
        <asp:BoundField DataField="followers" HeaderText="Followers"/>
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
</div>
<div id = "dvGrid" align="right" 
        style="padding:10px; overflow:scroll;position:absolute; margin-left:400px; margin-top:350px; top: -31px; left: 24px; border:solid 2px black; height:350px;">

   
  <asp:DataList ID="DataList1" runat="server" RepeatColumns="1" RepeatDirection="Horizontal"
   Width="100%" Height="100%" CellPadding="10" CellSpacing="10" BorderColor="Black" BorderStyle="Solid">
   <HeaderTemplate>
     </HeaderTemplate>
   <ItemTemplate>
   <table>
   <tr>
   <td>
  <asp:Image ID="Image1" runat="server" 
         ImageUrl='<%#"~/photos/"+ Eval("profile") %>' Height="200px" Width="300px"/> </td>
         </tr>
         <tr>
         <td>
      <asp:Label ID="Label1" runat="server" Text='<%# Eval("username") %>' Font-Bold="True"
         Font-Size="10pt" ForeColor="#336699" Width="100%" /></td> </tr>
         <tr>
     <td>
        
       <a href="javascript:followuser('<%#DataBinder.Eval(Container.DataItem,"id") %>')">
                        <h4 style="color:BlueViolet; font-size:12px;">Follows</h4></a></td></tr> </table>
        </ItemTemplate>
   <ItemStyle HorizontalAlign="Center" VerticalAlign="Top"  />
</asp:DataList>	
 </div>
    </div>
</asp:Content>

