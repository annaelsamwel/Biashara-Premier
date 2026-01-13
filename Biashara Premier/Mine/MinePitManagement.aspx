<%@ Page Title="Mine Pit Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MinePitManagement.aspx.cs" Inherits="Biashara_Premier.Mine.MinePitManagement" %>

<%@ Register Assembly="DevExpress.Web.ASPxSpellChecker.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxSpellChecker" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Headers" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Mine Pit Management</h5>
    <div class="row">
        <div class="col-sm-4">
            <div class="form-group">
                <label>Mine Project</label>
                <dx:ASPxComboBox ID="cmbMineProject" runat="server" ClientInstanceName="cmbMineProject" DataSourceID="MinProjectDataSource" TextField="MineName" Theme="MaterialCompact" ValueField="ID" Width="100%">
                    <ClientSideEvents ValueChanged="function(s, e) {
grvPitList.PerformCallback(cmbMineProject.GetValue())	
}" />
                </dx:ASPxComboBox>
                </div>
        </div>
    </div>
    <asp:ObjectDataSource ID="MinProjectDataSource" runat="server" SelectMethod="GetMineProjects" TypeName="Biashara_Premier.Services.Mine.MiningService" DataObjectTypeName="Biashara_Premier.Services.Mine.MiningService+MineProjectModel" InsertMethod="SaveMineProject" UpdateMethod="SaveMineProject"></asp:ObjectDataSource>
                <dx:ASPxGridView ID="ASPxGridView1" KeyFieldName="ID" ClientInstanceName="grvPitList" runat="server" AutoGenerateColumns="False" DataSourceID="MinePitDataSource" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="ASPxGridView1_CustomCallback">
                    <SettingsEditing  Mode="PopupEditForm">
                    </SettingsEditing>
                    <SettingsPopup>
                        <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter" Width="800px">
                        </EditForm>
                    </SettingsPopup>
                    <SettingsSearchPanel Visible="True" />
                    <EditFormLayoutProperties ColCount="2" ColumnCount="2">
                        <Items>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Name">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Target Quantity">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="2" ColumnName="Description" ColumnSpan="2">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="coordinate 1">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="coordinate 2">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="coordinate 3">
                            </dx:GridViewColumnLayoutItem>
                            <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="coordinate 4">
                            </dx:GridViewColumnLayoutItem>
                            <dx:EditModeCommandLayoutItem ColSpan="2" ColumnSpan="2" HorizontalAlign="Right">
                            </dx:EditModeCommandLayoutItem>
                        </Items>
                    </EditFormLayoutProperties>
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="11">
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
                            <PropertiesTextEdit>
                                <ValidationSettings SetFocusOnError="True">
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="DateCreated" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="3">
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="UserID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Location1" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5" Caption="coordinate 1">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Location2" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6" Caption="coordinate 2">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Location3" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7" Caption="coordinate 3">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Location4" LoadReadOnlyValueFromDataModel="True" VisibleIndex="8" Caption="coordinate 4">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="MineProjectID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TargetQuantity" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10">
                            <PropertiesTextEdit DisplayFormatString="N2">
                                <ValidationSettings SetFocusOnError="True">
                                </ValidationSettings>
                            </PropertiesTextEdit>
                            <CellStyle HorizontalAlign="Right">
                            </CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn VisibleIndex="12">
                            <DataItemTemplate>
                                <a href="javascript:Features(<%#Eval("ID")%>,<%#Eval("ProjectID")%>)">Features</a>
                              
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn VisibleIndex="15">
                            <DataItemTemplate>
                                
                                 <a href="javascript:ProjectReview('<%#Eval("Status")%>',<%#Eval("ID")%>)"><%#Eval("Status")%></a>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Name" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                           
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="ProjectID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="13">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Status" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="14">
                        </dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
                <asp:ObjectDataSource ID="MinePitDataSource" runat="server" SelectMethod="GetMinePit" TypeName="Biashara_Premier.Services.Mine.MiningService" DataObjectTypeName="Biashara_Premier.Services.Mine.MiningService+MinePitModel" InsertMethod="SaveMinePit" UpdateMethod="SaveMinePit"></asp:ObjectDataSource>
    
    
    
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="frmFeature" MinHeight="200"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Feature"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxGridView ID="grdFeature" KeyFieldName="ID" runat="server" ClientInstanceName="grdFeature" AutoGenerateColumns="False" DataSourceID="FeatureDataSource" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCustomCallback="grdFeature_CustomCallback">
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" ShowInCustomizationForm="True" ShowNewButtonInHeader="True" VisibleIndex="6">
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="0">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PitID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="1">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Length" Caption="Length(M)" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="3">
                            <PropertiesTextEdit DisplayFormatString="N2">
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Width" Caption="Width(M)" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="4">
                            <PropertiesTextEdit DisplayFormatString="N2">
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Depth" Caption="Depth(M)" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="5">
                            <PropertiesTextEdit DisplayFormatString="N2">
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn Caption="Feature" FieldName="FeatureID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="2">
                            <PropertiesComboBox DataSourceID="AttrFeatureDataSource" TextField="AttrDescription" ValueField="attrId">
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                    </Columns>
                </dx:ASPxGridView>

                <asp:ObjectDataSource ID="FeatureDataSource" runat="server" SelectMethod="GetMinePitFeature" TypeName="Biashara_Premier.Services.Mine.MiningService" DataObjectTypeName="Biashara_Premier.Services.Mine.MiningService+MinePitFeatureModel" InsertMethod="SaveMinePitFeature" UpdateMethod="SaveMinePitFeature"></asp:ObjectDataSource>
                <asp:ObjectDataSource ID="AttrFeatureDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="128" Name="ID" Type="Int32" />
                    </SelectParameters>
                </asp:ObjectDataSource>

            </dx:PopupControlContentControl>

        </ContentCollection>

    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="frmStartProject" MinHeight="200"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Mining Start"
        PopupVerticalAlign="WindowCenter" Width="300" Theme="MaterialCompact" BackColor="White" AllowDragging="True"    >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                <div class="container-fluid">
                    <div class="form-group">
                        <label>Start Date</label>
                        <dx:ASPxDateEdit ID="dtStartDate" ClientInstanceName="dtStartDate" Width="100%" Theme="MaterialCompact" runat="server" EditFormat="Custom" EditFormatString="dd MMMM yyyy"></dx:ASPxDateEdit>
                    </div>
                    <div class="form-group">
                        <label>End Date</label>
                        <dx:ASPxDateEdit ID="dtEndDate" Width="100%" ClientInstanceName="dtEndDate" Theme="MaterialCompact" runat="server" EditFormat="Custom" EditFormatString="dd MMMM yyyy"></dx:ASPxDateEdit>
                    </div>
                    <br />
                    <a href="javascript:CancelStart()" class="btn btn-danger">CANCEL</a>
                     <a href="javascript:MiningStart()" class="btn btn-lightblue float-right">SUBMIT</a>
                    <br />
                </div>


            </dx:PopupControlContentControl>

        </ContentCollection>
        
    </dx:ASPxPopupControl>
    <dx:ASPxCallback ID="ASPxCallback1" ClientInstanceName="ManageStartCallBack" runat="server" OnCallback="ASPxCallback1_Callback">
        <ClientSideEvents CallbackComplete="function(s, e) {
	if(e.result=='OK')
{
            grvPitList.PerformCallback(cmbMineProject.GetValue());
            CancelStart()
}
else{
alert('Start Date is greater than end date')
}
}" />
    </dx:ASPxCallback>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
        function Features(ID,P) {
            frmFeature.Show();
            var Data = { ID: ID, Project: P }
            grdFeature.PerformCallback(JSON.stringify(Data));
        }
        var Currxxx
        function ProjectReview(a, ID) {
            if (a == "START MINING") {
                Currxxx = ID;
                frmStartProject.Show();
            }
           
        }
        function MiningStart() {
            if (dtStartDate.GetDate() == null) {
                alert("Enter Start Date")
                return;
            }

            if (dtEndDate.GetDate() == null) {
                alert("Enter End Date")
                return;
            }

            var Data = {
                PitID: Currxxx,
                StartDate: dtStartDate.GetDate()
                ,EndDate:dtEndDate.GetDate()
            }
            ManageStartCallBack.PerformCallback(JSON.stringify(Data))
            
        }
        function CancelStart() {
             dtStartDate.SetDate(null)
            dtEndDate.SetDate(null)
            frmStartProject.Hide();
        }
    </script>
</asp:Content>
