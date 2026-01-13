<%@ Page Title="Account Definition" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AccountDefinition.aspx.cs" Inherits="Biashara_Premier.Accounts.AccountDefinition" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Account Definition</h5>
    <div class="row">
        <div class="col-sm-4">
            
        <dx:ASPxRadioButtonList ID="rdoAccountType" runat="server" EnableTheming="True" ClientInstanceName="rdoAccountType" SelectedIndex="0" Theme="MaterialCompact" Width="100%">
            <ClientSideEvents ValueChanged="function(s, e) {
                var c= rdoAccountType.GetValue()
            CallbackPanel.PerformCallback(c);	
                if(c==1){
                cmbAccountGroup.PerformCallback(0);
                }
                else{cmbAccountGroup.PerformCallback(4);}
                  grdMainAccount.PerformCallback(0)
}" />
        <Items>
            <dx:ListEditItem Selected="True" Text="Financial Position" Value="1" />
            <dx:ListEditItem Text="Financial Performance" Value="2" />
        </Items>
    </dx:ASPxRadioButtonList>
            <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" ClientInstanceName="CallbackPanel" runat="server" Width="100%" OnCallback="ASPxCallbackPanel1_Callback">
                <PanelCollection>
                <dx:PanelContent runat="server">
          
            <dx:ASPxRadioButtonList ID="rdoFinancialPosition" ClientInstanceName="rdoFinancialPosition" runat="server" EnableTheming="True" SelectedIndex="0" Theme="MaterialCompact" Width="100%">
             <ClientSideEvents ValueChanged="function(s, e) {
                var c= rdoFinancialPosition.GetValue()
           	
               
                cmbAccountGroup.PerformCallback(c);
                 grdMainAccount.PerformCallback(0)
                
}" />
                
                <Items>
                <dx:ListEditItem Selected="True" Text="Non Current Asset" Value="0" />
                <dx:ListEditItem Text="Current Asset" Value="1" />
               
                <dx:ListEditItem Text="Liabilities" Value="2" />
                <dx:ListEditItem Text="Shareholder Equity" Value="3" />
               
            </Items>
        </dx:ASPxRadioButtonList>
        </dx:PanelContent>
    </PanelCollection>
            </dx:ASPxCallbackPanel>


            
        </div>
       
   <div class="col-sm-8">
       <div class="row">
           <div class="col-sm-5">
            <div class="form-group">
                <label>Account Group</label>
                <dx:ASPxComboBox ID="cmbAccountGroup" ClientInstanceName="cmbAccountGroup" Width="100%" runat="server" Theme="MaterialCompact" DataSourceID="AccountHeaderDataSource" OnCallback="cmbAccountGroup_Callback" TextField="HeaderName" ValueField="HeaderID">
                    <ClientSideEvents ValueChanged="function(s, e) {
	grdMainAccount.PerformCallback(cmbAccountGroup.GetValue())
}" />
                </dx:ASPxComboBox>
                <asp:ObjectDataSource ID="AccountHeaderDataSource" runat="server" SelectMethod="GetAnAccountHeader" TypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService">
                    <SelectParameters>
                        <asp:SessionParameter DefaultValue="0" Name="mode" SessionField="mode" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
            </div>
           </div>
       </div>

       <dx:ASPxGridView ID="AccountTable" ClientInstanceName="grdMainAccount" runat="server" AutoGenerateColumns="False" DataSourceID="grdDataSource" EnableTheming="True" OnCustomCallback="ASPxGridView1_CustomCallback" Theme="MaterialCompact" Width="100%" KeyFieldName="AccountNo">
           <SettingsEditing Mode="PopupEditForm">
           </SettingsEditing>
           <SettingsPopup>
               <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="Middle" Width="800px">
               </EditForm>
           </SettingsPopup>
           <SettingsExport EnableClientSideExportAPI="True">
           </SettingsExport>
           <EditFormLayoutProperties ColCount="2" ColumnCount="2">
               <Items>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Account No">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Account Name">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="2" ColumnName="Description" ColumnSpan="2">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Currency ">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Heander Account">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Disabled">
                   </dx:GridViewColumnLayoutItem>
                   <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Stock Adjastment">
                   </dx:GridViewColumnLayoutItem>
                   <dx:EditModeCommandLayoutItem ColSpan="2" ColumnSpan="2" HorizontalAlign="Right">
                   </dx:EditModeCommandLayoutItem>
               </Items>
           </EditFormLayoutProperties>
           <Columns>
               <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="16">
               </dx:GridViewCommandColumn>
               <dx:GridViewDataTextColumn FieldName="AccountNo" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataTextColumn FieldName="AccountName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataCheckColumn FieldName="isDeleted" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4" Caption="Disabled">
               </dx:GridViewDataCheckColumn>
               <dx:GridViewDataTextColumn FieldName="CreatedBy" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="5">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataDateColumn FieldName="DateCreated" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="6">
                   <PropertiesDateEdit DisplayFormatString="dd MMM yyyy HH:mm">
                   </PropertiesDateEdit>
               </dx:GridViewDataDateColumn>
               <dx:GridViewDataCheckColumn FieldName="isOneSided" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="7">
               </dx:GridViewDataCheckColumn>
               <dx:GridViewDataCheckColumn FieldName="isForeign" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8">
               </dx:GridViewDataCheckColumn>
               <dx:GridViewDataTextColumn FieldName="OpenBalance" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10" Visible="False">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataTextColumn FieldName="Currency" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="11" Caption="CarrenceName">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataCheckColumn FieldName="StockAdjastment" LoadReadOnlyValueFromDataModel="True" VisibleIndex="12">
               </dx:GridViewDataCheckColumn>
               <dx:GridViewDataCheckColumn FieldName="isHeader" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="13">
               </dx:GridViewDataCheckColumn>
               <dx:GridViewDataTextColumn FieldName="HeaderLevel" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="14">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataComboBoxColumn Caption="Currency " FieldName="CurrencyID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="9">
                   <PropertiesComboBox DataSourceID="CurrencyDataSource" TextField="Currency" ValueField="CurrencyID">
                   </PropertiesComboBox>
               </dx:GridViewDataComboBoxColumn>
               <dx:GridViewDataTextColumn FieldName="HeaderID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="1">
               </dx:GridViewDataTextColumn>
               <dx:GridViewDataComboBoxColumn Caption="Heander Account" FieldName="HeaderAccountNo" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="15">
                   <PropertiesComboBox DataSourceID="AccountHeaderSource" TextField="AccountName" ValueField="AccountNo">
                   </PropertiesComboBox>
               </dx:GridViewDataComboBoxColumn>
           </Columns>
           <Toolbars>
               <dx:GridViewToolbar>
                   <Items>
                       <dx:GridViewToolbarItem NavigateUrl="javascript:Preview()" Text="Chart of Account">
                           <Image IconID="spreadsheet_grandtotalsonrowscolumnspivottable_16x16">
                           </Image>
                       </dx:GridViewToolbarItem>
                       <dx:GridViewToolbarItem Command="ExportToPdf" Text="PDF">
                           <Image IconID="export_exporttopdf_16x16">
                           </Image>
                       </dx:GridViewToolbarItem>
                       <dx:GridViewToolbarItem Command="ExportToXlsx" Text="Excel">
                           <Image IconID="export_exporttoxls_16x16">
                           </Image>
                       </dx:GridViewToolbarItem>
                   </Items>
               </dx:GridViewToolbar>
           </Toolbars>
       </dx:ASPxGridView>
       <asp:ObjectDataSource ID="AccountHeaderSource" runat="server" SelectMethod="GetAccountHeaders" TypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService">
           <SelectParameters>
               <asp:SessionParameter DefaultValue="0" Name="ID" SessionField="header" Type="Int32" />
           </SelectParameters>
       </asp:ObjectDataSource>
       <asp:ObjectDataSource ID="grdDataSource" runat="server" SelectMethod="GetAccountsByHeaderID" TypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService" DataObjectTypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService+AcoDefModel" InsertMethod="SaveAccount" UpdateMethod="SaveAccount">
           <SelectParameters>
               <asp:SessionParameter DefaultValue="0" Name="Header" SessionField="header" Type="Int32" />
           </SelectParameters>
       </asp:ObjectDataSource>
       <asp:ObjectDataSource ID="CurrencyDataSource" runat="server" SelectMethod="GetCurrencys" TypeName="Biashara_Premier.Services.General.CurrencyService"></asp:ObjectDataSource>
  <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="PreviewChart"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Chart of Account"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" OnLoad="ReportViewer1_Load" OnReportError="ReportViewer1_ReportError" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\Account\rptChartOfAccounts.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
</div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>
       
   </div>     
    </div>
    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
         function Preview() {
            var s = "<%: ReportViewer1.ClientID%>"

            __doPostBack(s,"2021");

            PreviewChart.Show();
        }
    </script>
</asp:Content>
