<%@ Page Title="Company" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Company.aspx.cs" Inherits="Biashara_Premier.General.Company" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Company
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="CompanyTable" KeyFieldName="CompanyID" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%">
        <SettingsContextMenu Enabled="True" EnableRowMenu="True">
            <RowMenuItemVisibility CollapseDetailRow="False" CollapseRow="False" DeleteRow="False" EditRow="False" ExpandDetailRow="False" ExpandRow="False" NewRow="False" Refresh="False">
                <GroupSummaryMenu SummaryAverage="False" SummaryCount="False" SummaryMax="False" SummaryMin="False" SummaryNone="False" SummarySum="False" />
                <ExportMenu ExportToCsv="False" Visible="True" />
            </RowMenuItemVisibility>
        </SettingsContextMenu>
        <StylesExport>
            <Cell BackColor="White" Font-Size="8pt">
            </Cell>
            <AlternatingRowCell BackColor="#FEF4AF" Enabled="True">
            </AlternatingRowCell>
        </StylesExport>
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm Modal="True" Width="800px">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <SettingsExport EnableClientSideExportAPI="True" Landscape="True" PaperKind="A4" RightMargin="5" SplitDataCellAcrossPages="True">
            <PageHeader Center="LIST OF COMPANIES">
                <Font Bold="True" Size="Large"></Font>
            </PageHeader>
        </SettingsExport>
        <EditFormLayoutProperties ColCount="2" ColumnCount="2">
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="11">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="CompanyID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="CompanyName" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Address" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Location" FieldName="PhysicalLoacation" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Phone" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Email" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RegularExpression ErrorText="Wrong email format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Web" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="City" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Country" LoadReadOnlyValueFromDataModel="True" VisibleIndex="8">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
             <dx:GridViewDataTextColumn FieldName="TIN" LoadReadOnlyValueFromDataModel="True" VisibleIndex="9">
            </dx:GridViewDataTextColumn>
             <dx:GridViewDataTextColumn FieldName="VRN" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10">
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SaveCompany" SelectMethod="GetCompanies" TypeName="Biashara_Premier.Services.General.CompanyService" UpdateMethod="SaveCompany">
        <InsertParameters>
            <asp:Parameter Name="CompanyID" Type="Int32" />
            <asp:Parameter Name="CompanyName" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="PhysicalLoacation" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Web" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
              <asp:Parameter Name="TIN" Type="String" />
              <asp:Parameter Name="VRN" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="CompanyID" Type="Int32" />
            <asp:Parameter Name="CompanyName" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="PhysicalLoacation" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Web" Type="String" />
            <asp:Parameter Name="City" Type="String" />
            <asp:Parameter Name="Country" Type="String" />
              <asp:Parameter Name="TIN" Type="String" />
              <asp:Parameter Name="VRN" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
