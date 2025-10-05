<%@ Page Title="" Language="C#" MasterPageFile="~/userhome.master" AutoEventWireup="true" CodeFile="frndlist.aspx.cs" Inherits="frndlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
     function accept(postid)
   {
       location.href = 'frndlist.aspx?postid=' + postid;
    }
    function reject(postid1)
   {
       location.href = 'frndlist.aspx?postid1=' + postid1;
    }

</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div align="center">
    <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
    
  
    
       


<div>

      

        
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                        CellPadding="4" ForeColor="#333333" AllowPaging="True" 
                        Height="403px" onpageindexchanging="GridView1_PageIndexChanging" 
                        PageSize="5" Width="849px" GridLines="None">
                    <RowStyle BackColor="#EFF3FB" Font-Bold="True" Font-Italic="True" 
                        Font-Names="Bell MT" />
                    <Columns>
                    
                       <asp:BoundField DataField="postid" HeaderText="ID">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            <asp:BoundField DataField="fromreq" HeaderText="FROM REQUEST">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            <asp:BoundField DataField="toreq" HeaderText="TO REQUEST">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                        <asp:BoundField DataField="date" HeaderText="DATE">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                            
                            <asp:BoundField DataField="status" HeaderText="STATUS">
                                <ItemStyle Font-Bold="True" Font-Italic="True" Font-Names="Bell MT" />
                            </asp:BoundField>
                        <asp:TemplateField  HeaderText="Photo">
                            <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" Height="85" ImageUrl='<%# "~/photos/" + Eval("photo") %>'   />
                            </ItemTemplate>
                    </asp:TemplateField>
                       
                      <asp:TemplateField HeaderText="Accept">
                 <ItemTemplate>
                    <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem,"postid")%>')" ><h3 style="color:Red; font-family: 'Bell MT'; font-size: medium; font-weight: 900; font-style: italic;">Accept</h3></a>
                 </ItemTemplate>
             </asp:TemplateField>  
             <asp:TemplateField HeaderText="Reject">
                 <ItemTemplate>
                    <a href="javascript:reject('<%# DataBinder.Eval(Container.DataItem,"postid")%>')" ><h3 style="color:Red; font-family: 'Bell MT'; font-size: medium; font-weight: 900; font-style: italic;">Reject</h3></a>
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

