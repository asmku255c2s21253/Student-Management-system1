<%@ Page Title="" Language="C#" MasterPageFile="~/userhome.master" AutoEventWireup="true" CodeFile="searchfrnd.aspx.cs" Inherits="searchfrnd" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
     function accept(username)
   {
    location.href='searchfrnd.aspx?username='+username;
    }
     function profile(username1)
   {
    location.href='proview.aspx?username1='+username1;
    }

</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div align="center">
    <asp:Label ID="Label1" runat="server" Text="Search"></asp:Label>
    
  
    
          <asp:TextBox ID="TextBox1" runat="server" placeholder="search friends"></asp:TextBox>&nbsp;&nbsp;<asp:Button 
                     ID="Button1" runat="server" Text="Search" Font-Bold="True" 
                     Font-Italic="True" onclick="Button1_Click" 
                     ></asp:Button></div>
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

      

        
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                        CellPadding="4" ForeColor="#333333" AllowPaging="True" 
                        Height="403px" onpageindexchanging="GridView1_PageIndexChanging" 
                        PageSize="5" Width="849px" GridLines="None">
                    <RowStyle BackColor="#EFF3FB" Font-Bold="True" Font-Italic="True" 
                        Font-Names="Bell MT" />
                    <Columns>
                    
                        <asp:BoundField DataField="username" HeaderText="USERNAME" >
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>
                        <asp:BoundField DataField="emailid" HeaderText="EMAIL ADDRESS" >
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>
                       
                        <asp:TemplateField  HeaderText="profile">
                            <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" Height="85" ImageUrl='<%# "~/photos/" + Eval("profile") %>'   />
                            </ItemTemplate>
                    </asp:TemplateField>
                       
                      <asp:TemplateField HeaderText="Add Friend">
                 <ItemTemplate>
                    <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem,"username")%>')" ><h3 style="color:Red; font-family: 'Bell MT'; font-size: medium; font-weight: 900; font-style: italic;">Add Friend</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>  
            
                    </Columns>
                    <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#507CD1" Font-Bold="False" ForeColor="White" 
                        Font-Italic="True" Font-Names="Bell MT" />
                    <EditRowStyle BackColor="#2461BF" />
                    <AlternatingRowStyle Font-Italic="True" Font-Names="Bell MT" />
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

    