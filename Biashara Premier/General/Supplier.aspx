<%@ Page Title="Supplier" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Supplier.aspx.cs" Inherits="Biashara_Premier.General.Supplier" %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>Supplier</h5>
    <hr />
     <dx:ASPxGridView ID="SupplierTable" runat="server" AutoGenerateColumns="False" KeyFieldName="Account_id" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCellEditorInitialize="CustomerTable_CellEditorInitialize">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
         <SettingsPopup>
             <EditForm HorizontalAlign="WindowCenter" Modal="True" VerticalAlign="Above">
             </EditForm>
         </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="13">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn Caption="Account No" FieldName="Account_id" LoadReadOnlyValueFromDataModel="True" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="PaymentTerm" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="AmountLimit" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="blocked" LoadReadOnlyValueFromDataModel="True" VisibleIndex="12">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataCheckColumn FieldName="Iscustomer" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="4">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="OpenBalance" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="5">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="Route" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="FreelanceClass" LoadReadOnlyValueFromDataModel="True" VisibleIndex="10">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn Caption="Member" FieldName="isMember" LoadReadOnlyValueFromDataModel="True" VisibleIndex="11">
            </dx:GridViewDataCheckColumn>
               <dx:GridViewDataComboBoxColumn FieldName="PriceList" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                   <PropertiesComboBox DataSourceID="PriceCategoryDataSource" TextField="AttrDescription" ValueField="attrId">
                   </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="Company" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
                <PropertiesComboBox DataSourceID="CompanyDataSource" TextField="CompanyName" ValueField="CompanyID">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn Caption="Person" FieldName="PeopleID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="8">
                <PropertiesComboBox DataSourceID="PeopleDataSource" TextField="Surname" ValueField="PeopleID">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>

    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="saveCustomerSupliier" SelectMethod="GetCustomerSupliers" TypeName="Biashara_Premier.Services.General.CustomerSuplierService" UpdateMethod="saveCustomerSupliier">
        <InsertParameters>
            <asp:Parameter Name="Account_id" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="PaymentTerm" Type="Int32" />
            <asp:Parameter Name="AmountLimit" Type="Single" />
            <asp:Parameter Name="blocked" Type="Boolean" />
            <asp:Parameter Name="Iscustomer" Type="Boolean" DefaultValue="false" />
            <asp:Parameter Name="PriceList" Type="Int32" />
            <asp:Parameter Name="Company" Type="Int32" />
            <asp:Parameter Name="FreelanceClass" Type="Int32" />
            <asp:Parameter Name="isMember" Type="Int32" />
            <asp:Parameter Name="PeopleID" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:Parameter DefaultValue="0" Name="isCustomer" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="Account_id" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="PaymentTerm" Type="Int32" />
            <asp:Parameter Name="AmountLimit" Type="Single" />
            <asp:Parameter Name="blocked" Type="Boolean" />
            <asp:Parameter Name="Iscustomer" Type="Boolean" DefaultValue="false" />
            <asp:Parameter Name="PriceList" Type="Int32" />
            <asp:Parameter Name="Company" Type="Int32" />
            <asp:Parameter Name="FreelanceClass" Type="Int32" />
            <asp:Parameter Name="isMember" Type="Int32" />
            <asp:Parameter Name="PeopleID" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="PriceCategoryDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="111" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="CompanyDataSource" runat="server" SelectMethod="GetCompanies" TypeName="Biashara_Premier.Services.General.CompanyService"></asp:ObjectDataSource>
    <asp:ObjectDataSource ID="PeopleDataSource" runat="server" SelectMethod="GetPeople" TypeName="Biashara_Premier.Services.General.PeopleService"></asp:ObjectDataSource>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">
</asp:Content>
