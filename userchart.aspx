<%@ Page Language="C#" MasterPageFile="~/adminhome.master" AutoEventWireup="true" CodeFile="userchart.aspx.cs" Inherits="userstress" Title="Untitled Page" %>
<%@ Register Assembly="System.Web.DataVisualization, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div align="center">
  <asp:DropDownList ID = "DropDownList1" runat = "server" ValidationGroup="updatevalidaiton" AutoPostBack="true" onselectedindexchanged="DropDownList1_SelectedIndexChanged" >
    </asp:DropDownList>
<br />
<asp:Chart ID="Chart1" runat="server" Width="649px" BackColor="#BCE0A8">
         
         <Legends>
            <asp:Legend Alignment="Center" Docking="Right" IsTextAutoFit="true" Name="Default"
                LegendStyle="Column" />
        </Legends>
            <Series>
                <asp:Series Name="Series1" LegendText="Spam Level">
                </asp:Series>
                
       
            </Series>
           <ChartAreas>
               <asp:ChartArea Name="ChartArea1">
               </asp:ChartArea>
           </ChartAreas>
       </asp:Chart>
       <asp:Chart ID="Chart2" runat="server" Width="649px" BackColor="#BCE0A8">
         
         <Legends>
            <asp:Legend Alignment="Center" Docking="Right" IsTextAutoFit="true" Name="Default"
                LegendStyle="Column" />
        </Legends>
            <Series>
                
                 <asp:Series Name="Series1" LegendText="Normal State">
                </asp:Series>
       
            </Series>
           <ChartAreas>
               <asp:ChartArea Name="ChartArea2">
               </asp:ChartArea>
           </ChartAreas>
       </asp:Chart>
       </div>
</asp:Content>

