<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Biashara_Premier._Default" %>
<%@ Register Assembly="Syncfusion.EJ.Web, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" Namespace="Syncfusion.JavaScript.Web" TagPrefix="ej" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="Syncfusion.EJ, Version=19.3460.0.43, Culture=neutral, PublicKeyToken=3d67ed1f87d44c89" namespace="Syncfusion.JavaScript.Models" tagprefix="ej" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
    <style>
        .card1{
            height:100px
        }
        .RedCard {
            color:firebrick;
        }
        body{
            background-color:#F8F8F8;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server" >
    <h5>Dashboard</h5>
    <div class="row">
        <div class="col-sm-3">
            <div class="info-box mb-3 card1">
              <span class="info-box-icon bg-danger elevation-1"><i class="fas fa-shopping-cart"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Sales</span>
                <span class="info-box-number">1,000,000,000.00</span>
              </div>
              <!-- /.info-box-content -->
            </div>

  <div class="card mt-2">
      <div class="card-body">
<dx:BootstrapPieChart ID="BootstrapPieChart1" Height="300px"  runat="server" DataSourceID="Top3DataSource" EncodeHtml="True" LoadingIndicatorText="" Palette="Carmine" TitleText="TOP 3 SALES" Width="100%">
                <SeriesCollection>
                    <dx:BootstrapPieChartSeries ArgumentField="Company" ValueField="Sales">
                        <Label ConnectorVisible="True" Position="Outside" Visible="True">
                        </Label>
                    </dx:BootstrapPieChartSeries>
                </SeriesCollection>
                <SettingsLegend HorizontalAlignment="Left" ItemsAlignment="Left" ItemTextPosition="Right" Orientation="Horizontal" RowCount="3" VerticalAlignment="Bottom" />
<TitleSettings Text="TOP 3 SALES">
<SubTitleSettings Offset="0"></SubTitleSettings>
</TitleSettings>
            </dx:BootstrapPieChart>
      </div>

  </div>        

              
            
            <asp:ObjectDataSource ID="Top3DataSource" runat="server" SelectMethod="GetTopSales" TypeName="Biashara_Premier.Services.DashBoard.DashboardService"></asp:ObjectDataSource>
        </div>
        <div class="col-sm-6">
             <div class="card mt-2">
      <div class="card-body">
<dx:bootstrapchart runat="server" ID="chrtDah1" DataSourceID="Chat1DataSource" EncodeHtml="True" Height="400px" LoadingIndicatorText="" Palette="Carmine" TitleText="SALES REVENUE" Width="100%">
<ArgumentAxis TickVisible="False" MinorTickVisible="False"></ArgumentAxis>

                <SeriesCollection>
                    <dx:BootstrapChartBarSeries ArgumentField="Month" BarPadding="-1" ValueField="Sales">
                    </dx:BootstrapChartBarSeries>
                </SeriesCollection>

<SettingsCommonAxis TickVisible="False" MinorTickVisible="False"></SettingsCommonAxis>

                <SettingsLegend Visible="False" />

<TitleSettings Text="SALES REVENUE">
<SubTitleSettings Offset="0"></SubTitleSettings>
</TitleSettings>
            </dx:bootstrapchart>

      </div></div>

            
            <asp:ObjectDataSource ID="Chat1DataSource" runat="server" SelectMethod="GetChartSales" TypeName="Biashara_Premier.Services.DashBoard.DashboardService"></asp:ObjectDataSource>
        </div>
        <div class="col-sm-3">
               <div class="info-box mb-3 card1">
              <span class="info-box-icon bg-info elevation-1"><i class="fas fa-tag"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Expenses</span>
                <span class="info-box-number">800,000,000.00</span>
              </div>
              <!-- /.info-box-content -->
            </div>

            <div class="card mt-2">
      <div class="card-body">
        <dx:BootstrapPieChart ID="BootstrapPieChart2" Height="300px"  runat="server" DataSourceID="TopExpensesDataSource" EncodeHtml="True" LoadingIndicatorText="" Palette="Ocean" TitleText="TOP 3 EXPENSES" Width="100%" Type="Doughnut">
                <SeriesCollection>
                    <dx:BootstrapPieChartSeries ArgumentField="Account" ValueField="Sales">
                        <Label ConnectorVisible="True" Position="Outside" Visible="True">
                        </Label>
                    </dx:BootstrapPieChartSeries>
                </SeriesCollection>
                <SettingsLegend HorizontalAlignment="Left" ItemsAlignment="Left" ItemTextPosition="Right" Orientation="Horizontal" RowCount="3" VerticalAlignment="Bottom" />
<TitleSettings Text="TOP 3 EXPENSES">
<SubTitleSettings Offset="0"></SubTitleSettings>
</TitleSettings>
            </dx:BootstrapPieChart>
                      <asp:ObjectDataSource ID="TopExpensesDataSource" runat="server" SelectMethod="GetTopExpense" TypeName="Biashara_Premier.Services.DashBoard.DashboardService"></asp:ObjectDataSource>

      </div>

  </div>
        </div>
    </div>
    <div class="row bg-light ">
       
            <div class="col-sm-3 mt-2">
            <div class="info-box mb-3">
              <span class="info-box-icon bg-success elevation-1"><i class="fas fa-users"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Customer Orders</span>
                <span class="info-box-number">60</span>
              </div>
              <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
          </div>
        <div class="col-sm-3 mt-2">
            <div class="info-box mb-3">
              <span class="info-box-icon bg-lightblue elevation-1"><i class="fas fa-sync-alt"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Fund Request</span>
                <span class="info-box-number">760</span>
              </div>
              <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
          </div>
        <div class="col-sm-3 mt-2">
            <div class="info-box mb-3">
              <span class="info-box-icon bg-teal elevation-1"><i class="fas fa-envelope"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Invoice</span>
                <span class="info-box-number">60</span>
              </div>
              <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
          </div>
        <div class="col-sm-3 mt-2">
            <div class="info-box mb-3">
              <span class="info-box-icon bg-red elevation-1"><i class="far fa-copy"></i></span>

              <div class="info-box-content">
                <span class="info-box-text">Voucher</span>
                <span class="info-box-number">7</span>
              </div>
              <!-- /.info-box-content -->
            </div>
            <!-- /.info-box -->
          </div>
       
    </div>

    <div class="row">
        <div class="col-sm-6">
            <div class="card bg-light">
              <div class="card-header border-0">
                <h3 class="card-title">Products</h3>
                
              </div>
              <div class="card-body table-responsive p-0">
                <table class="table table-striped table-valign-middle">
                  <thead>
                  <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Sales</th>
                    <th>More</th>
                  </tr>
                  </thead>
                  <tbody>
                  <tr>
                    <td>
                    <i class="far fa-bookmark"></i>
                      ROM 1
                    </td>
                    <td>130,000,000</td>
                    <td>
                      <small class="text-success mr-1">
                        <i class="fas fa-arrow-up"></i>
                        12%
                      </small>
                      12,000 Sold
                    </td>
                    <td>
                      <a href="#" class="text-muted">
                        <i class="fas fa-search"></i>
                      </a>
                    </td>
                  </tr>
                  <tr>
                    <td>
                          <i class="far fa-bookmark"></i>
                      ROM 2
                    </td>
                    <td>29,000,000</td>
                    <td>
                      <small class="text-warning mr-1">
                        <i class="fas fa-arrow-down"></i>
                        0.5%
                      </small>
                      123,234 Sold
                    </td>
                    <td>
                      <a href="#" class="text-muted">
                        <i class="fas fa-search"></i>
                      </a>
                    </td>
                  </tr>
                  <tr>
                    <td>
                          <i class="far fa-bookmark"></i>
                     Crashed Coal
                    </td>
                    <td>1,230,000</td>
                    <td>
                      <small class="text-danger mr-1">
                        <i class="fas fa-arrow-down"></i>
                        3%
                      </small>
                      198 Sold
                    </td>
                    <td>
                      <a href="#" class="text-muted">
                        <i class="fas fa-search"></i>
                      </a>
                    </td>
                  </tr>
                  <tr>
                    <td>
                          <i class="far fa-bookmark"></i>
                      Others
                     
                    </td>
                    <td>1,000,000</td>
                    <td>
                      <small class="text-success mr-1">
                        <i class="fas fa-arrow-up"></i>
                        63%
                      </small>
                      87 Sold
                    </td>
                    <td>
                      <a href="#" class="text-muted">
                        <i class="fas fa-search"></i>
                      </a>
                    </td>
                  </tr>
                  </tbody>
                </table>
              </div>
            </div>
        </div>
        <div class="col-sm-6">
            <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="AccountTNXDataSource" EnableTheming="True" Theme="Metropolis" Width="100%">
                <Settings ShowFooter="True" />
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="AccountNO" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DR" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                        <PropertiesTextEdit DisplayFormatString="N2">
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CR" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                        <PropertiesTextEdit DisplayFormatString="N2">
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="AccountName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                    </dx:GridViewDataTextColumn>
                </Columns>
                <TotalSummary>
                    <dx:ASPxSummaryItem FieldName="DR" ShowInColumn="DR" ShowInGroupFooterColumn="DR" SummaryType="Sum" />
                    <dx:ASPxSummaryItem FieldName="CR" ShowInColumn="CR" ShowInGroupFooterColumn="CR" SummaryType="Sum" />
                </TotalSummary>
                <Styles>
                    <Header BackColor="#3C8DBC" Font-Bold="True" ForeColor="White">
                     </Header>
                    <AlternatingRow CssClass="bg-light" Enabled="True">
                    </AlternatingRow>
                </Styles>
            </dx:ASPxGridView>
            <asp:ObjectDataSource ID="AccountTNXDataSource" runat="server" SelectMethod="GetAccountTNXSelectedtMoth" TypeName="Biashara_Premier.Services.General.Dashboard">
                <SelectParameters>
                    <asp:SessionParameter Name="date" SessionField="CurrentDate" Type="DateTime" />
                    <asp:SessionParameter DefaultValue="0" Name="userID" SessionField="UserID" Type="Int32" />
                </SelectParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
    
  
    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    
</asp:Content>
