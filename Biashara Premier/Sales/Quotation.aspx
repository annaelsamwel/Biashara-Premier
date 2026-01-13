<%@ Page Title="Quotation" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Quotation.aspx.cs" Inherits="Biashara_Premier.Sales.Quotation" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>
        <asp:Label ID="Label1" runat="server" Text="Quotation"></asp:Label></h5>

    

    <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetQuotation" TypeName="Biashara_Premier.Services.Sales.CreditTNXService">
        <SelectParameters>
            <asp:QueryStringParameter DefaultValue="9" Name="Type" QueryStringField="q" Type="String" />
            <asp:SessionParameter DefaultValue="-1" Name="CenterID" SessionField="BusinessCenter" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>

    <div class="card">
        <div class="card-body">
            <a href="javascript:OpenNewQuote()" class="btn btn-info float-right"><i class="fas fa-plus-circle"></i> New Quotation</a>
<dx:ASPxGridView ID="ASPxGridView1" runat="server" ClientInstanceName="MainGrid" AutoGenerateColumns="False" DataSourceID="ObjectDataSource2" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="ASPxGridView1_CustomCallback">
        <ClientSideEvents CustomButtonClick="function(s, e) {
	console.dir(e)
}" EndCallback="function(s, e) {
	  CancelAdd();
}" />
        <SettingsDataSecurity AllowDelete="False" AllowEdit="False" AllowInsert="False" />
        <SettingsSearchPanel Visible="True" />
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="1" ShowInCustomizationForm="True">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Account" FieldName="Account_id" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2" ShowInCustomizationForm="True">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="isCustomer" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4" ShowInCustomizationForm="True">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataDateColumn FieldName="Date" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5" ShowInCustomizationForm="True">
                <PropertiesDateEdit EditFormat="Custom" EditFormatString="dd MMM yyyy">
                </PropertiesDateEdit>
            </dx:GridViewDataDateColumn>
            <dx:GridViewDataDateColumn Caption="Valid To" FieldName="ValidityTo" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="6">
                <PropertiesDateEdit EditFormat="Custom" EditFormatString="dd MMM yyyy">
                </PropertiesDateEdit>
            </dx:GridViewDataDateColumn>
            <dx:GridViewDataTextColumn FieldName="QuoteNo" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0" ShowInCustomizationForm="True">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Name" FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3" ShowInCustomizationForm="True">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Status" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn VisibleIndex="8" Width="250" >
               <DataItemTemplate>
                   <a class="text-info" href="javascript:Preview(<%# Eval("ID") %>)"><i class="fas fa-print"></i> Preview</a>
                   <%#CheckStatus(Eval("Status").ToString(),Eval("ID"))  %>
                   <%-- --%>
               </DataItemTemplate>
            </dx:GridViewDataTextColumn>
        </Columns>
        <Styles>
            <Header BackColor="#17A2B8" Font-Bold="True" ForeColor="White">
            </Header>
            <AlternatingRow BackColor="#EEEEEE" Enabled="True">
            </AlternatingRow>
        </Styles>
    </dx:ASPxGridView>

                
        </div>
    </div>

<dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="AddQuotation"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Quotation"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True"  CloseAction="None" ShowCloseButton="False">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
            <div class="container-fluid">
            <div class="row">
            <div class="col-sm-6">
                <div class="form-group">
                    <asp:Label ID="lblType" runat="server" Text="Customer"></asp:Label>
                    <dx:ASPxComboBox ID="ASPxComboBox1" ClientInstanceName="cmbCustomer"  runat="server" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" TextField="Description" ValueField="Account_id" Width="100%"></dx:ASPxComboBox>
                    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetCustomerSupliers" TypeName="Biashara_Premier.Services.General.CustomerSuplierService">
                        <SelectParameters>
                            <asp:QueryStringParameter DefaultValue="0" Name="isCustomer" QueryStringField="q" Type="Int32" />
                        </SelectParameters>
                    </asp:ObjectDataSource>
                </div>

            </div>
            <div class="col-sm-3">
                <div class="form-group">
                    <asp:Label ID="Label2" runat="server" Text="Date"></asp:Label>
                    <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" ClientInstanceName="dtDate" EditFormat="Custom" EditFormatString="dd MMM yyyy" Theme="MaterialCompact" Width="100%"></dx:ASPxDateEdit>
                </div>

            </div>
                 <div class="col-sm-3">
                <div class="form-group">
                    <asp:Label ID="Label3" runat="server" Text="Valid To"></asp:Label>
                    <dx:ASPxDateEdit ID="dtValidity" ClientInstanceName="dtValidity" runat="server" EditFormat="Custom" EditFormatString="dd MMM yyyy" Theme="MaterialCompact" Width="100%"></dx:ASPxDateEdit>
                </div>

            </div>
            </div>               
                <div class="row">
                    <div class="col-sm-6">
                        <div class="form-group">
                            <label>Item</label>
                             <dx:ASPxComboBox ID="cmbItem" ClientInstanceName="cmbItem" runat="server" ValueType="System.String" DataSourceID="ItemDatasource" EnableTheming="True" TextField="Description" Theme="MaterialCompact" ValueField="ID" Width="100%"></dx:ASPxComboBox>
                            <asp:ObjectDataSource ID="ItemDatasource" runat="server" SelectMethod="GetArticles" TypeName="Biashara_Premier.Services.ArticleService"></asp:ObjectDataSource>
                        </div>
                    </div>

                    <div class="col-sm-3">
                        <div class="form-group">
                            <label>Quantity</label>
                            <dx:ASPxTextBox ID="txtQuantity" ClientInstanceName="txtQuantity"   runat="server" Width="100%" Theme="MaterialCompact" HorizontalAlign="Right"></dx:ASPxTextBox>
                        </div>
                    </div>
                       <div class="col-sm-3">
                           <label>&nbsp;</label>
                           <a href="javascript:AddItem()" class="btn btn-info w-100">Add</a>
                       </div>
                </div>
                <div style="height:300px;width:100%; overflow:auto">

 <dx:ASPxGridView ID="ASPxGridView2" runat="server" ClientInstanceName="QuoteGrid" Theme="MaterialCompact" Width="100%" AutoGenerateColumns="False" DataSourceID="ObjectDataSource3" OnCustomCallback="ASPxGridView2_CustomCallback" >
                         <ClientSideEvents EndCallback="function(s, e) {
	TCallbackDone(s, e);
}" />
                         
                         
                         
                         <SettingsPager PageSize="50">
                         </SettingsPager>
                         <Settings ShowFooter="True" ShowGroupFooter="VisibleAlways" />
                         <SettingsDataSecurity AllowDelete="False" AllowEdit="False" AllowInsert="False" />
                         <Columns>
                             <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Code" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Qty" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3" Width="50px">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Price" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="SalePrice" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6" Width="100px">
                                 <PropertiesTextEdit DisplayFormatString="N2">
                                 </PropertiesTextEdit>
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Total" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7" Width="120px">
                                 <PropertiesTextEdit DisplayFormatString="N2">
                                 </PropertiesTextEdit>
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="TaxRate" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="5">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="TaxCategory" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="DiscountCategory" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Discount" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="10">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="tnxTempID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="11">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="GuidValue" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="12">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="Comment" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="13">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="QtyOrdered" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="14">
                             </dx:GridViewDataTextColumn>
                             <dx:GridViewDataTextColumn FieldName="EFD" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="15">
                             </dx:GridViewDataTextColumn>

                             <dx:GridViewDataTextColumn VisibleIndex="16" Width="100">
                                 <DataItemTemplate>
                                     
                                             <input type="button" class="btn  btn-outline-info"  onclick="AddRemove('<%# Eval("ID")%>',1)" value="+" />
                                         
                                             <input type="button" class="btn btn-outline-danger"  onclick="AddRemove('<%# Eval("ID")%>',-1)" value="-" />
                                        
                                     
                                 </DataItemTemplate>
                             </dx:GridViewDataTextColumn>
                         </Columns>
                         <TotalSummary>
                              <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                         </TotalSummary>
                     </dx:ASPxGridView>
                     <asp:ObjectDataSource ID="ObjectDataSource3" runat="server" SelectMethod="GetPOSArticle" TypeName="Biashara_Premier.Services.Sales.POSService"></asp:ObjectDataSource>
           
              </div>  
            <br />
                <div class="row">

                    <div class="col-sm-12">
                        <input type="button" value="PROCESS" id="btnProcess" onclick="ProcessData()" style="width:100px" class="btn btn-primary" />
                        <input type="button" value="CANCEL" id="btnQuoteCancel" onclick="CancelAdd()" style="width:100px" class="btn btn-secondary float-right" />
                    </div>
                    
                </div>
                <br />
            </div>
              
                
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxCallback ID="CheckCallBack" runat="server" ClientInstanceName="CheckCallBack" OnCallback="CheckCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
            SaveQuotation(s,e);

}" />
    </dx:ASPxCallback>


    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="PreviewQuotation"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Quotation"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" OnLoad="ReportViewer1_Load" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\Quotation.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
</div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script type="text/javascript">
        function OpenNewQuote() {
               AddQuotation.Show();
        }
        function AddItem() {
            if (cmbItem.GetValue() == null) {
                alert("Please select Item");
                return;
            }
             if (txtQuantity.GetValue() == null) {
                alert("Please enter quantities");
                return;
            }
            if(isNaN(txtQuantity.GetValue())){
                alert(txtQuantity.GetValue() + " is not a number");
                 return;
            }

            if (txtQuantity.GetValue() <1) {
                alert("Quantity must be greater than one");
                return;
            }
            AddRemove(cmbItem.GetValue().toString(), txtQuantity.GetValue().toString())
            cmbItem.SetValue(null)
            txtQuantity.SetValue(1)
        }

        function AddRemove(item, value) {
              QuoteGrid.PerformCallback("Add|"+ item.toString() + "|" + value.toString()  )
        }

         function CancelAdd() {
             QuoteGrid.PerformCallback("Clear|0|0")
             AddQuotation.Hide();
        }


        function ProcessData() {
            if (cmbCustomer.GetValue() == null) {
                alert("Select Customer")
                return;
            }
            if (dtDate.GetDate() == null) {
                 alert("Select Date")
                return;
            }

             if (dtValidity.GetDate() == null) {
                 alert("Select Validity Date")
                return;
            }
            CheckCallBack.PerformCallback("");
            
        }

        function SaveQuotation(s, e) {
            if (e.result == "0") {
                alert("Please Add Item")
                return;
            }

            var data = {
                Customer: cmbCustomer.GetValue()
                , Date: dtDate.GetDate()
                , Validity: dtValidity.GetDate()

            }
            MainGrid.PerformCallback(JSON.stringify(data))
          
        }
        function Preview(id) {
            var s = "<%: ReportViewer1.ClientID%>"

            __doPostBack(s, id.toString());

            PreviewQuotation.Show();
        }
        function CreateOrder(id) {
            var data = {
                ID: id               
            }
            MainGrid.PerformCallback(JSON.stringify(data))
        }
    </script>
</asp:Content>
