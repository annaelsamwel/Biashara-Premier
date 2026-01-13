<%@ Page Title="Journal Entry" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="JournalEntry.aspx.cs" Inherits="Biashara_Premier.Accounts.JournalEntry" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
     <h5>Journal Entry</h5>
    <div class="row">
        <div class="col-sm-4" style="width:100%; text-align:center">
            <div class="card">
                <div class="card-body">
                    <div class="form-group">
                <label>Date</label>
                <dx:ASPxDateEdit ID="dtDate" runat="server" ClientInstanceName="dtDate" DisplayFormatString="dd MMMM yyyy" EditFormat="Custom" Theme="MaterialCompact" Width="100%" EditFormatString="dd MMMM yyyy" EnableTheming="True"></dx:ASPxDateEdit>
            </div>
             <div class="form-group">
                <label>Source Account</label>
                 <dx:ASPxComboBox ID="cmbAccount" runat="server" ClientInstanceName="cmbAccount" Theme="MaterialCompact" Width="100%" DataSourceID="SourceAccountDataSource" TextField="AccountName" ValueField="AccountNo"></dx:ASPxComboBox>
                 <asp:ObjectDataSource ID="SourceAccountDataSource" runat="server" SelectMethod="GetAccounts" TypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService"></asp:ObjectDataSource>
            </div>
            <div class="form-group">
                <div class="row">
                    <div class="col-sm-6">
                    <label>Source Amount</label>
                    <dx:ASPxTextBox ID="txtAmount" runat="server"  HorizontalAlign="Right" ClientInstanceName="txtAmount" Width="170px" Theme="MaterialCompact"></dx:ASPxTextBox>
 
                    </div>
              <div class="col-sm-6">
            <dx:ASPxRadioButtonList ID="rdoList" CssClass="mt-2 float-right"  ClientInstanceName="rdoList"  runat="server" EnableTheming="True" RepeatDirection="Horizontal" Theme="MaterialCompact">
                    <Items>
                        <dx:ListEditItem Text="DR" Value="1" Selected="true" />
                        <dx:ListEditItem Text="CR" Value="0" />
                    </Items>
                </dx:ASPxRadioButtonList>
              </div>
               </div>
               
            </div>
          
            

                </div>
            </div>
           
        </div>
        <div class="col-sm-8" style="min-height:500px">
            <dx:ASPxGridView ID="grvDestin" KeyFieldName="AccounNo" ClientInstanceName="grvDestin" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="grvDestin_CustomCallback">
                <SettingsEditing Mode="PopupEditForm">
                </SettingsEditing>
                <Settings ShowFooter="True" />
                <SettingsPopup>
                    <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="400px">
                    </EditForm>
                </SettingsPopup>
                <EditFormLayoutProperties>
                    <Items>
                        <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Account">
                        </dx:GridViewColumnLayoutItem>
                        <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Amount">
                        </dx:GridViewColumnLayoutItem>
                        <dx:EditModeCommandLayoutItem ColSpan="1">
                        </dx:EditModeCommandLayoutItem>
                    </Items>
                </EditFormLayoutProperties>
                <Columns>
                    <dx:GridViewCommandColumn ShowDeleteButton="True" ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="3">
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="Amount" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                        <PropertiesTextEdit DisplayFormatString="N2">
                            <ValidationSettings>
                                <RequiredField IsRequired="True" />
                            </ValidationSettings>
                            <Style HorizontalAlign="Right">
                            </Style>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn Caption="Account" FieldName="AccounNo" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="DestAccountDataSource" TextField="AccountName" ValueField="AccountNo">
                            <ValidationSettings>
                                <RequiredField IsRequired="True" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="AccountNo" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0">
                    </dx:GridViewDataTextColumn>
                </Columns>
                <TotalSummary>
                    <dx:ASPxSummaryItem DisplayFormat="N2" FieldName="Amount" ShowInColumn="Amount" ShowInGroupFooterColumn="Amount" SummaryType="Sum" Tag="Total:" ValueDisplayFormat="N2" />
                </TotalSummary>
            </dx:ASPxGridView>
            <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetDestAccount" TypeName="Biashara_Premier.Services.Accounts.JournalEntryService" DataObjectTypeName="Biashara_Premier.Services.Accounts.JournalEntryService+JournalEntryModelD" DeleteMethod="DeleteTemp" InsertMethod="SaveTemp" UpdateMethod="SaveTemp"></asp:ObjectDataSource>
            <asp:ObjectDataSource ID="DestAccountDataSource" runat="server" SelectMethod="GetAccounts" TypeName="Biashara_Premier.Services.Accounts.AccountDefinitionService"></asp:ObjectDataSource>
       <div class="float-right mt-2" >
           <a class="btn btn-info" href="javascript:SaveJournal()">SAVE DATA</a>
           <a class="btn btn-danger" href="javascript:CancelJournal()">CANCEL</a>
       </div>
            <dx:ASPxCallback ID="CancelCallback" ClientInstanceName="callbackCancel" runat="server" OnCallback="CancelCallback_Callback">
                <ClientSideEvents CallbackComplete="function(s, e) {
grvDestin.PerformCallback('');	
}" />
            </dx:ASPxCallback>
            <dx:ASPxCallback ID="ssCall" ClientInstanceName="ssCall" runat="server" OnCallback="ssCall_Callback">
                <ClientSideEvents CallbackComplete="function(s, e) {
	svingCompletedxxx(s, e)
}" />
            </dx:ASPxCallback>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script >
        function CancelJournal() {
            callbackCancel.PerformCallback("");
            cmbAccount.SetValue(null)
            txtAmount.SetText("")
            dtDate.SetDate(null)
            rdoList.SetValue(1)
        }
        function SaveJournal() {
             if (dtDate.GetDate() == null) {
                alert("Select Date")
                return
            }
            if (cmbAccount.GetValue() == "") {
                alert("Select Source Account")
                return
            }
            if (txtAmount.GetText() == "") {
                alert("Enter Source Amount")
                return
            }

            var data = {
                 AccountNo:cmbAccount.GetValue(),
                Amount: txtAmount.GetText(),
                isDR:rdoList.GetValue(),
                Date:dtDate.GetDate()
            }
             ssCall.PerformCallback(JSON.stringify(data));
             
        }
        function svingCompletedxxx(s, e) {
            if (e.result == "OK") {
                CancelJournal()
            } else {
                alert(e.result)
            }

          
        }
    </script>
</asp:Content>
