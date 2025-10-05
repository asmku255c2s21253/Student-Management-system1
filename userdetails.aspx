<%@ Page Language="C#" MasterPageFile="~/adminhome.master" AutoEventWireup="true" CodeFile="userdetails.aspx.cs" Inherits="userdetails" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script language="javascript" type="text/javascript">
     function active(id)
   {
    location.href='userdetails.aspx?id='+id;
    
    }

    function block(id1) 
   {

       location.href = 'userdetails.aspx?id1=' + id1;
    
    }
</script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<center><h2>User Details</h2></center>
 <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" 
       PageSize="5" onselectedindexchanged="GridView1_SelectedIndexChanged1" 
              Height="196px" Font-Bold="True"  HorizontalAlign="Center" 
            CellPadding="2" GridLines="None" 
         style="width: 483px;" 
                ForeColor="Black" BackColor="LightGoldenrodYellow" 
        BorderColor="Tan" BorderWidth="1px" Width="605px" >
            <RowStyle HorizontalAlign="Center"/>
                <Columns>
            <asp:BoundField DataField="username" HeaderText="Username"/>
            <asp:BoundField DataField="emailid" HeaderText="EmailId"/>
            <asp:BoundField DataField="country" HeaderText="Country"/>
            <asp:BoundField DataField="phoneno" HeaderText="Phoneno"/>
             <asp:BoundField DataField="status" HeaderText="Status"/>
                 <asp:TemplateField  HeaderText="PHOTO">
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="95" ImageUrl='<%# "~/photos/" + Eval("profile") %>' />
                    </ItemTemplate>
                   </asp:TemplateField> 
             <asp:TemplateField HeaderText="Action">
                 <ItemTemplate>
                    <a href="javascript:active('<%# DataBinder.Eval(Container.DataItem,"id")%>')" >Active</a>
                      </ItemTemplate>
             </asp:TemplateField>
               <asp:TemplateField HeaderText="Block">
                 <ItemTemplate>
                    <a href="javascript:block('<%# DataBinder.Eval(Container.DataItem,"id")%>')" >Block</a>
                      </ItemTemplate>
             </asp:TemplateField>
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
</asp:Content>

