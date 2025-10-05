<%@ Page Language="C#" MasterPageFile="~/home.master" AutoEventWireup="true" CodeFile="signup1.aspx.cs" Inherits="signup1" Title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
fieldset {
    border: 1px solid #c6c7cc;
  border-radius: 6px;
  font: 14px/1.4 "Helvetica Neue", Helvetica, Arial, sans-serif;
  overflow: hidden;
  width: 300px;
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
<div style="margin-left:450px;">
 <fieldset class="account-info" style="align:center;">
<h3 style="color:black;font: 14px/1.4 "Helvetica Neue", Helvetica, Arial, sans-serif;">Sign Up</h3>
<label style="color:Black;">
     Username&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
       <asp:TextBox ID="TextBox1" runat="server" Width="100%" Height="30px"></asp:TextBox> 
    </label>
<label style="color:Black;">
    Country&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:DropDownList ID="DropDownList1" runat="server" Width="100%" Height="30px">
        <asp:ListItem Text="Select"></asp:ListItem>
        <asp:ListItem Text="India"></asp:ListItem>
        <asp:ListItem Text="Srilanka"></asp:ListItem>
        </asp:DropDownList>
    </label>
<label style="color:Black;">
     Phoneno&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
       <asp:TextBox ID="TextBox3" runat="server" Width="100%" Height="30px"></asp:TextBox> 
    </label>
<label style="color:Black;">
     Photo&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:FileUpload ID="FileUpload1" runat="server" Width="100%" Height="30px"/>
    </label>
  </fieldset>
  <fieldset class="account-action">
    <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn" onclick="Button1_Click1" Width="100%" Height="40px"/>
  </fieldset>
</asp:Content>

