<%@ Page Title="POS" Language="C#" MasterPageFile="~/Site.Master"  AutoEventWireup="true" CodeBehind="POS.aspx.cs" Inherits="Biashara_Premier.Sales.POS" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>POS</h5>
    <asp:HiddenField ID="articleMapps" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="AllAticles" ClientIDMode="Static" runat="server" />
    
    <dx:ASPxCallback ID="PaymentCallBack" ClientInstanceName="PaymentCallBack" runat="server" OnCallback="PaymentCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
	OnCallbackComplete(s,e)
}" />
         
    </dx:ASPxCallback>
    <hr />
    <div class="row">
        <div class="col-sm-5">
            <div class="card">
                <div class="card-header">
            <div class="row">
                <div class="w-25 p-1">
                    <asp:Panel ID="G1" runat="server"></asp:Panel>
                </div>
                <div class="w-25 p-1">
                            <asp:Panel ID="G2" runat="server"></asp:Panel>
                </div>
                <div class="w-25 p-1">
                    <asp:Panel ID="G3" runat="server"></asp:Panel>
                </div>
                <div class="w-25 p-1">
                    
                    <input type="button" id="btnShowPop"  class="posButonGroup w-75" value=">>" />
                </div>
                 
            </div>
                </div>
                <div class="card-body">
            <div class="row">
                <div class="w-25 p-1"  ><input type="button"  id="1" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button"  id="2" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="3"  class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="4"  class="posButon" /></div>
                 
            </div>
            <div class="row">
                <div class="w-25 p-1" ><input type="button" id="5"  class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button"  id="6" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="7"  class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="8" class="posButon" /></div>
                 
            </div>
            <div class="row">
                <div class="w-25 p-1" ><input type="button" id="9" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="10"  class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="11"  class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="12" class="posButon" /></div>
                 
            </div>
            <div class="row">
                <div class="w-25 p-1" ><input type="button" id="13" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="14"" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="15" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="16" class="posButon" /></div>
                 
            </div>
            <div class="row">
                <div class="w-25 p-1" ><input type="button" id="17" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="18" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="19" class="posButon" /></div>
                 <div class="w-25 p-1"><input type="button" id="20" class="posButon" /></div>
                 
            </div>
                </div>

            </div>


            

            
        </div>
         <div class="col-sm-7">
             <div class="card">
                 <div class="card-header">
                     <div class="row">
                        
                     
                <div class="w-50">
                    <dx:ASPxComboBox ID="cmbArticle" CssClass="form-control" runat="server" DataSourceID="ObjectDataSource1" TextField="Description" ValueField="Description">
                        <ClientSideEvents QueryCloseUp="function(s, e) {
                            DeleteItem(s.lastSuccessText,1);
	
}" />
                    </dx:ASPxComboBox>
                
                    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetArticles" TypeName="Biashara_Premier.Services.ArticleService"></asp:ObjectDataSource>
                
             </div>
             <div class="w-50">
                 <asp:TextBox ID="txtArticle" ClientIDMode="Static" runat="server" CssClass="form-control"></asp:TextBox>
             </div>
                     </div>
                 </div>
                 <div class="card-body" style="height:340px; overflow:auto">
                     <dx:ASPxGridView ID="ASPxGridView1" runat="server" ClientInstanceName="POSGrid" Theme="MaterialCompact" Width="100%" AutoGenerateColumns="False" DataSourceID="ObjectDataSource2" OnCustomCallback="ASPxGridView1_CustomCallback">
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
                                     
                                             <input type="button" class="btn  btn-outline-info"  onclick="DeleteItem('<%# Eval("Description")%>',1)" value="+" />
                                         
                                             <input type="button" class="btn btn-outline-danger"  onclick="DeleteItem('<%# Eval("Description")%>',-1)" value="-" />
                                        
                                     
                                 </DataItemTemplate>
                             </dx:GridViewDataTextColumn>
                         </Columns>
                         <TotalSummary>
                              <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                         </TotalSummary>
                     </dx:ASPxGridView>
                     <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetPOSArticle" TypeName="Biashara_Premier.Services.Sales.POSService"></asp:ObjectDataSource>
                 </div>
                 <div class="card-footer">
                     <div class="row">
                         <div class="w-25 p-1">
                             <input type="button" value="PAY" style="width:100%;" id="btnPay" class="btn btn-info" />
                         </div>
                           <div class="w-50 p-1"><input type="button" value="CLEAR" id="btnClear" style="width:100%;" class="btn  btn-info"  /> </div>
                           <div class="w-25 p-1"><input type="button" value="ORDER" id="btnPressOrder" style="width:100%;" class="btn btn-info"  /></div>
                     </div>
                 </div>
             </div>
             
         </div>
    </div>

    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="PopGroup"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Groups"
        PopupVerticalAlign="WindowCenter" Width="600" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True" CloseAction="CloseButton">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <div style="min-height:300px"><asp:Panel ID="pnlButtonGroup" runat="server"></asp:Panel></div>
                
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="ASPxPopupControl3" runat="server" ClientInstanceName="AlertPop"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Error!"
        PopupVerticalAlign="WindowCenter" Width="300" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True" CloseAction="None" ShowCloseButton="False" ShowHeader="False" ShowSizeGrip="False">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <div class="alert alert-danger">
                    <div class="row">
                    <strong>Error!</strong> There is no Items to Make Payment.
                    </div>
                    <br />
                    <div class="row">
                        <div class="col-sm-12">
                            <input type="button" id="btnAlertClose" class="btn btn-danger float-right" value="OK" />
                        </div>
                    </div>

                </div>
                
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="PopPayment"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Payment"
        PopupVerticalAlign="WindowCenter" Width="300" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True" CloseAction="None" ShowCloseButton="False">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
             <div class="form-group">
                 <label>Payable</label>
                 <asp:TextBox ID="txtPayable" CssClass="form-control text-right" ClientIDMode="Static" ReadOnly="true" runat="server"></asp:TextBox>
             </div>
              <div class="form-group">
                 <label>Payable</label>
                 <asp:TextBox ID="txtAmount" ClientIDMode="Static" CssClass="form-control text-right"  runat="server"></asp:TextBox>
             </div>  
                <div class="form-group">
                 <label>Change</label>
                 <asp:TextBox ID="txtChange" ClientIDMode="Static"  CssClass="form-control  text-right" ReadOnly="true" runat="server"></asp:TextBox>
             </div> 
                <div class="row">
                    <div class="col-sm-12">
                        <input type="button" value="PAY" id="btnMakePayment" style="width:80px" class="btn btn-primary" />
                        <input type="button" value="CANCEL" id="btnCancelPay" style="width:80px" class="btn btn-secondary float-right" />
                    </div>
                    
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="ASPxPopupControl4" runat="server" ClientInstanceName="OrderManager"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Order Manager"
        PopupVerticalAlign="Above" Width="600" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True" CloseAction="CloseButton">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
               
                       <dx:ASPxRadioButtonList ID="ASPxRadioButtonList1" runat="server" ClientInstanceName="OrderSetting" ValueType="System.String" EnableTheming="True" RepeatDirection="Horizontal" Theme="MaterialCompact" Width="100%">
                           <ClientSideEvents ValueChanged="function(s, e) {
	OrderSettingValueChanged(s, e)
}" />
                           <Items>
                               <dx:ListEditItem Text="POS ORDER" Value="1" />
                               <dx:ListEditItem Text="MEMBER ORDER" Value="2" />
                               <dx:ListEditItem Text="CREDIT ORDER" Value="3" />
                           </Items>
                       </dx:ASPxRadioButtonList>
                      <div class="card">

                          <div class="card-body">
                              <asp:Panel ID="pnlOrderLocation" runat="server"></asp:Panel>
                          </div>
                      </div> 

                
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>


    <dx:ASPxPopupControl ID="ASPxPopupControl5" runat="server" ClientInstanceName="POSOrderCustomer"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Order Manager"
        PopupVerticalAlign="Above" Width="400" Theme="MaterialCompact" BackColor="WhiteSmoke" AllowDragging="True" CloseAction="CloseButton">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
               
                       
                      <div class="card">

                          <div class="card-body">
                              <div class="row">
                                  <div class="w-25 p-1"><input type="button" id="N_1" style="width:100%" class="OrderCustomerNo" value="1"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_2" style="width:100%" class="OrderCustomerNo" value="2"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_3" style="width:100%" class="OrderCustomerNo" value="3"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_4" style="width:100%" class="OrderCustomerNo" value="4"/></div>
                              </div>
                               <div class="row">
                                  <div class="w-25 p-1"><input type="button" id="N_5" style="width:100%" class="OrderCustomerNo" value="5"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_6" style="width:100%" class="OrderCustomerNo" value="6"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_7" style="width:100%" class="OrderCustomerNo" value="7"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_8" style="width:100%" class="OrderCustomerNo" value="8"/></div>
                              </div>
                               <div class="row">
                                  <div class="w-25 p-1"><input type="button"  id="N_9" style="width:100%" class="OrderCustomerNo" value="9"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_10" style="width:100%" class="OrderCustomerNo" value="10"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_11" style="width:100%" class="OrderCustomerNo" value="11"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_12" style="width:100%" class="OrderCustomerNo" value="12"/></div>
                              </div>
                               <div class="row">
                                  <div class="w-25 p-1"><input type="button" id="N_13" style="width:100%" class="OrderCustomerNo" value="13"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_14" style="width:100%" class="OrderCustomerNo" value="14"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_15" style="width:100%" class="OrderCustomerNo" value="15"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_16" style="width:100%" class="OrderCustomerNo" value="16"/></div>
                              </div>
                               <div class="row">
                                  <div class="w-25 p-1"><input type="button" id="N_17" style="width:100%" class="OrderCustomerNo" value="17"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_18" style="width:100%" class="OrderCustomerNo" value="18"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_19" style="width:100%" class="OrderCustomerNo" value="19"/></div>
                                  <div class="w-25 p-1"><input type="button" id="N_20" style="width:100%" class="OrderCustomerNo" value="20"/></div>
                              </div>
                          </div>
                      </div> 

                
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <dx:ASPxCallback ID="OrderLocationCallBack" ClientInstanceName="OrderLocationCallBack" runat="server" OnCallback="OrderLocationCallBack_Callback">

        <ClientSideEvents CallbackComplete="function(s, e) {
	OrderLocationCallBackEnd(s, e);
}" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="CustomerNoCallBack" ClientInstanceName="CustomerNoCallBack"  runat="server" OnCallback="CustomerNoCallBack_Callback">
           <ClientSideEvents CallbackComplete="function(s, e) {
	CustomerNoCallBackEnd(s, e)
}" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="PressOrderCallBack" ClientInstanceName="PressOrderCallBack" runat="server" OnCallback="PressOrderCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
PressOrderCallBackCompleted(s, e)
	 
}" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="MakePaymentCallBack" runat="server" ClientInstanceName="MakePaymentCallBack" OnCallback="MakePaymentCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
PaymentCompleted(s,e)	
}" />
        
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="AddCheckCallBack" ClientInstanceName="AddCheckCallBack" OnCallback="AddCheckCallBack_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
VerifyAdding(s,e)	
}" />
</dx:ASPxCallback>
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script src="../lib/js/POS.js?v=<%:Guid.NewGuid().ToString()%>"></script>
    <script>
       
    </script>
</asp:Content>
