<%@ Page Title="Customer Order Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerOrderManagement.aspx.cs" Inherits="Biashara_Premier.Sales.CustomerOrderManagement" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>


<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
   <style>
.dropbtnA {
  background-color: #4CAF50;
  color: white;
  padding: 16px;
  font-size: 16px;
  border: none;
  cursor: pointer;
}

.dropdownA {
  position: relative;
  display: inline-block;
}

.dropdownA-content {
  display: none;
  position: absolute;
  background-color: #f9f9f9;
  min-width: 160px;
  box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
  z-index: 1;
}

.dropdownA-content a {
  color: black;
  padding: 12px 16px;
  text-decoration: none;
  display: block;
}

.dropdownA-content a:hover {background-color: #f1f1f1}

.dropdownA:hover .dropdownA-content {
  display: block;
}

.dropdownA:hover .dropbtnA {
  background-color: #3e8e41;
}
</style> 
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Customer Order Management</h5>
    <div class ="row">
        <div class="col-sm-5 mt-3">
            <div class="row">
                <div class="col-sm-7">
                    <div class="form-group">
                   <label >Order</label>
                   <dx:ASPxComboBox  Width="100%" ID="cmbDescription" ClientInstanceName="cmbDescription" runat="server" Theme="MaterialCompact"   TextField="AccountName" ValueField="AccountNo" DataSourceID="ObjectDataSource1" OnCallback="cmbDescription_Callback">
                       <ClientSideEvents ValueChanged="function(s, e) {
	LoadOrderDetails(s, e)
}" />
                        </dx:ASPxComboBox>

                        <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetCustomerOders" TypeName="Biashara_Premier.Services.Inventory.AddingStockService"></asp:ObjectDataSource>

               </div>
                </div>
                <div class="col-sm-5">
                    <div class="form-group">
                   <label >&nbsp;&nbsp;&nbsp; </label>
                        <br />
                        <a href="javascript:Process()" class="btn btn-info ">PROCESS</a>
                         <a href="javascript:Refresh()" class="btn btn-primary float-right">REFRESH</a>
               </div>
                </div>
            </div>
               
            <div class="row">
                <div class="col-sm-12">
                    <div class="form-group">
                        <label>Comment</label>
                        <dx:ASPxMemo ID="txtComment" runat="server" ClientInstanceName="txtComment" Height="50px" Width="100%" Theme="MaterialCompact"></dx:ASPxMemo>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-sm-12">
                             
 <dx:ASPxGridView ID="ASPxGridView2" runat="server" ClientInstanceName="MainArticleGrid" Theme="MaterialCompact" Width="100%" AutoGenerateColumns="False" DataSourceID="ObjectDataSource3" OnCustomCallback="ASPxGridView2_CustomCallback"   >
                         <ClientSideEvents EndCallback="function(s, e) {
	TCallbackDone(s, e);
}" />
                         
                         
                         
                         <SettingsPager PageSize="50">
                         </SettingsPager>
                         <Settings ShowFooter="True" ShowGroupFooter="VisibleAlways" />
                         <SettingsDataSecurity AllowDelete="False" AllowEdit="False" AllowInsert="False" />
                         <Columns>
                             <dx:GridViewDataTextColumn FieldName="Code" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1" Visible="False">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Available" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3" Visible="False">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Quantity" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Cost" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                                 <PropertiesTextEdit DisplayFormatString="N2">
                                 </PropertiesTextEdit>
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Price" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7" Visible="False">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Discount" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="TaxRate" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataDateColumn FieldName="ExpiryDate" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10" Visible="False">
                                 <PropertiesDateEdit EditFormat="Custom" EditFormatString="dd MMM yyyy" DisplayFormatString="dd MMM yyyy">
                                 </PropertiesDateEdit>
                             </dx:GridViewDataDateColumn>
                             <dx:GridViewDataTextColumn FieldName="Total" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                                 <PropertiesTextEdit DisplayFormatString="N2">
                                 </PropertiesTextEdit>
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="BatchNumber" LoadReadOnlyValueFromDataModel="True" VisibleIndex="11" Visible="False">
                             </dx:GridViewDataTextColumn>
                             
                         </Columns>
                         <TotalSummary>
                              <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                         </TotalSummary>
                     </dx:ASPxGridView>
                     <asp:ObjectDataSource ID="ObjectDataSource3" runat="server" SelectMethod="GetTempStockArticles" TypeName="Biashara_Premier.Services.Inventory.AddingStockService"></asp:ObjectDataSource>
           
                </div>
            </div>

        </div>
        <div class="col-sm-7 mt-3">
            
            <div class="alert alert-secondary text-center  ">
                    <strong>INVOICE</strong>
                
                </div>
            

           
            

            <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="InvoiceGrid" runat="server" AutoGenerateColumns="False" DataSourceID="InvoiceDatasource" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="ASPxGridView1_CustomCallback">
                    <SettingsSearchPanel Visible="True" />
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Account_id" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="1">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="Date" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy">
                            </PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="InvoiceNo" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2" Caption="No">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="UserID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="5">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Status" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="OrderNo" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Comment" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="10">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CenterID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="11">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="MainiID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="12">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Signature" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="13">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Cost" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7" Caption="Total">
                            <PropertiesTextEdit DisplayFormatString="N2">
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Customer" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                        </dx:GridViewDataTextColumn>
                         <dx:GridViewDataTextColumn  VisibleIndex="9" >
                         <DataItemTemplate>
                             <a href="javascript:InvoicePreview(<%# Eval("ID") %>)" class="text-info">Invoice</a>|
                             <a href="javascript:DeliveryNote(<%# Eval("ID") %>)">Delivery Note</a>
                         </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                    </dx:ASPxGridView>

            
            
                    <asp:ObjectDataSource ID="InvoiceDatasource" runat="server" SelectMethod="GetInvoiceUserCenter" TypeName="Biashara_Premier.Services.Sales.CreditTNXService">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="1" Name="isCustomer" Type="Int32" />
                        </SelectParameters>
                    </asp:ObjectDataSource>
        </div>
    </div>

    <dx:ASPxCallback ID="ProcessCallBack" ClientInstanceName="ProcessCallBack" runat="server" OnCallback="ProcessCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
	ProcessCompleted(s, e)
}" />
    </dx:ASPxCallback>


    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="PreviewQuotation"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Invoice"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" OnLoad="ReportViewer1_Load" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\CustomerInvoice.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
</div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="PreviewNote"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Delivery Note"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer2" runat="server" OnLoad="ReportViewer2_Load" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\DeliveryNote.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
</div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
        function LoadOrderDetails(s, e) {

             MainArticleGrid.PerformCallback(cmbDescription.GetValue());
        }
        function Refresh() {
            cmbDescription.SetValue(null);
             MainArticleGrid.PerformCallback(0);
        }
        function Process() {
            var data = {
                ID: cmbDescription.GetValue()
                , Comment: txtComment.GetText()
            };

            ProcessCallBack.PerformCallback(JSON.stringify(data))
        }
        function ProcessCompleted(s, e) {
            Refresh()
            InvoiceGrid.PerformCallback()
        }

        function InvoicePreview(id) {
            var s = "<%: ReportViewer1.ClientID%>"

            __doPostBack(s, id.toString());

            PreviewQuotation.Show();
        }
         function DeliveryNote(id) {
            var s = "<%: ReportViewer2.ClientID%>"

            __doPostBack(s, id.toString());

            PreviewNote.Show();
        }
        
    </script>
</asp:Content>
