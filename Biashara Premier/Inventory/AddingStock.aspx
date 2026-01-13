<%@ Page Title="Adding Stock" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddingStock.aspx.cs" Inherits="Biashara_Premier.Inventory.AddingStock" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Adding Stock</h5>
    <div class="row">
        <div class="col-sm-4 mt-3">
            <br />
    <dx:ASPxRadioButtonList ID="ASPxRadioButtonList1" ClientInstanceName="rdoManager" runat="server" EnableTheming="True" Width="100%" SelectedIndex="0" Theme="MaterialCompact" RepeatDirection="Horizontal">
        <ClientSideEvents ValueChanged="function(s, e) {
rdoChanged(s,e)	
}" />
        <Items>
            <dx:ListEditItem Selected="True" Text="Manual" Value="0" />
            <dx:ListEditItem Text="Order" Value="1" />
        </Items>
    </dx:ASPxRadioButtonList>
        </div>
        <div class="col-sm-8 mt-3">
            
            <div class="row">

            
        <div class="col-sm-4">
            <div class="form-group">
                <label id="lbltnxType">Stock Adjustment Account</label>
                <dx:ASPxComboBox ID="cmbDescription" ClientInstanceName="cmbDescription" runat="server" Theme="MaterialCompact" Width="100%" DataSourceID="cmbModeDatasource" TextField="AccountName" ValueField="AccountNo" OnCallback="cmbDescription_Callback"></dx:ASPxComboBox>
                <asp:ObjectDataSource ID="cmbModeDatasource" runat="server" SelectMethod="GetAccountCombo" TypeName="Biashara_Premier.Services.Inventory.AddingStockService">
                    <SelectParameters>
                        <asp:SessionParameter DefaultValue="0" Name="mode" SessionField="AddingStockMode" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>
            </div>
        </div>
        <div class="col-sm-4">
            <div class="form-group">
                <label>Date</label>
                <dx:ASPxDateEdit ID="dtDate" runat="server" ClientInstanceName="dtDate" Theme="MaterialCompact" Width="100%" EditFormat="Custom" EditFormatString="dd MMMM yyyy"></dx:ASPxDateEdit>
            </div>
        </div>
        <div class="col-sm-4">
            <label>&nbsp; </label>
            <br />
            <a href="javascript:Process()" class="btn btn-info">PROCESS</a>
        </div>
      </div>

            
        </div>
    </div>
  <div class="row">
  <div class="col-sm-4 mt-3">
         <div class="card">
                        <div class="card-body">
                            
                                    <div class="form-group">
                                        <label>Article</label>
                                        <dx:ASPxComboBox ID="cmbArticle" ClientInstanceName="cmbArticle" DataSourceID="ItemDatasource" TextField="Description" ValueField="ID"  runat="server" Width="100%" Theme="MaterialCompact">
                                            <ClientSideEvents ValueChanged="function(s, e) {
	ArticleSelected(s,e)
}" />
                                        </dx:ASPxComboBox>
                                        <asp:ObjectDataSource ID="ItemDatasource" runat="server" SelectMethod="GetArticles" TypeName="Biashara_Premier.Services.ArticleService"></asp:ObjectDataSource>

                                    </div>
                              <div class="row">
                                  <div class="col-sm-6">
                                    <div class="form-group">
                                        <label>Quantity</label>
                                        <dx:ASPxTextBox ID="txtQuantity" ClientInstanceName="txtQuantity" runat="server" Width="100%" Theme="MaterialCompact" HorizontalAlign="Right"></dx:ASPxTextBox>
                                    </div>
                                  </div>
                                  <div class="col-sm-6">
                                    <div class="form-group">
                                        <label>Cost</label>
                                         <dx:ASPxTextBox ID="txtCost" ClientInstanceName="txtCost" runat="server" Width="100%" Theme="MaterialCompact" HorizontalAlign="Right"></dx:ASPxTextBox>
                                    </div>
                                  </div>
                              </div>
                                     <div class="row">
                                  <div class="col-sm-6">
                                    <div class="form-group">
                                        <label>Batch No</label>
                                        <dx:ASPxTextBox ID="txtBatchMo" ClientInstanceName="txtBatchMo" runat="server" Width="100%" Theme="MaterialCompact"></dx:ASPxTextBox>
                                    </div>
                                  </div>
                                  <div class="col-sm-6">
                                    <div class="form-group">
                                        <label>Expiry Date</label>
                                             <dx:ASPxDateEdit ID="dtExpiry" ClientInstanceName="dtExpiry" runat="server" Theme="MaterialCompact" Width="100%" EditFormat="Custom" EditFormatString="dd MMMM yyyy"></dx:ASPxDateEdit>
                                    </div>
                                  </div>
                              </div>                              
                                    <div class="form-group">
                                        
                                        <a href ="javascript:AddItem()" class="btn btn-info">Add Item</a>
                                    </div>
                                
                           </div>
                    </div>
       </div>
      <div class="col-sm-8 mt-3">
          
 <dx:ASPxGridView ID="ASPxGridView2" runat="server" ClientInstanceName="MainArticleGrid" Theme="MaterialCompact" Width="100%" AutoGenerateColumns="False" DataSourceID="ObjectDataSource3" OnCustomCallback="ASPxGridView2_CustomCallback"  >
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
                             <dx:GridViewDataDateColumn FieldName="ExpiryDate" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10">
                                 <PropertiesDateEdit EditFormat="Custom" EditFormatString="dd MMM yyyy" DisplayFormatString="dd MMM yyyy">
                                 </PropertiesDateEdit>
                             </dx:GridViewDataDateColumn>
                             <dx:GridViewDataTextColumn FieldName="Total" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                                 <PropertiesTextEdit DisplayFormatString="N2">
                                 </PropertiesTextEdit>
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="BatchNumber" LoadReadOnlyValueFromDataModel="True" VisibleIndex="11">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn VisibleIndex="12">
                                 <DataItemTemplate>
                                   
                                      <input type="button" class="btn  btn-outline-info"  onclick="Modify('<%# Eval("ID")%>',1, '<%# Eval("Cost")%>', '<%# Eval("ExpiryDate")%>','<%# Eval("BatchNumber")%>')" value="+" />                                         
                                      <input type="button" class="btn btn-outline-danger"  onclick="Modify('<%# Eval("ID")%>','-1', '<%# Eval("Cost")%>', '<%# Eval("ExpiryDate")%>','<%# Eval("BatchNumber")%>')" value="-" />
                            </DataItemTemplate>
                           </dx:GridViewDataTextColumn>
                         </Columns>
                         <TotalSummary>
                              <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                         </TotalSummary>
                     </dx:ASPxGridView>
                     <asp:ObjectDataSource ID="ObjectDataSource3" runat="server" SelectMethod="GetTempStockArticles" TypeName="Biashara_Premier.Services.Inventory.AddingStockService"></asp:ObjectDataSource>
           
       
      </div>
            </div>


    <dx:ASPxCallback ID="CostCallBack" ClientInstanceName="CostCallBack" runat="server" OnCallback="CostCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
	txtCost.SetValue(e.result);
txtQuantity.SetValue(1);
            txtBatchMo.SetValue('');
            dtExpiry.SetDate(null);
}" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="AddCallback" ClientInstanceName="AddCallback" runat="server" OnCallback="AddCallback_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
MainArticleGrid.PerformCallback('');
            
}" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="ProcessCallBack" runat="server" ClientInstanceName="ProcessCallBack" OnCallback="ASPxCallback1_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
	ProcessCompleted(s, e)
}" />
    </dx:ASPxCallback>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script src="../lib/js/StockMan.js?v=<%:Guid.NewGuid().ToString() %>"></script>
</asp:Content>
