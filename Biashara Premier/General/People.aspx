<%@ Page Title="People" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="People.aspx.cs" Inherits="Biashara_Premier.General.People" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /People
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" KeyFieldName="PeopleID" Theme="MaterialCompact" Width="100%">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsPopup>
            <EditForm Modal="True" Width="800px">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <EditFormLayoutProperties ColCount="2" ColumnCount="2">
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="11">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="PeopleID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Surname" LoadReadOnlyValueFromDataModel="True" VisibleIndex="1">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="OtherNames" LoadReadOnlyValueFromDataModel="True" VisibleIndex="2">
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
            <dx:GridViewDataTextColumn FieldName="Address" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Email" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RegularExpression ErrorText="Wrong Email Format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="CompanyName" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="isFieldSale" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="CommisionClass" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="10">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="Company" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                <PropertiesComboBox DataSourceID="ObjectDataSource2" TextField="CompanyName" ValueField="CompanyID">
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="Gender" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                <PropertiesComboBox DataSourceID="ObjectDataSource3" TextField="Gender" ValueField="Gender">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" InsertMethod="SavePeople" SelectMethod="GetPeople" TypeName="Biashara_Premier.Services.General.PeopleService" UpdateMethod="SavePeople">
        <InsertParameters>
            <asp:Parameter Name="PeopleID" Type="Int32" />
            <asp:Parameter Name="Surname" Type="String" />
            <asp:Parameter Name="OtherNames" Type="String" />
            <asp:Parameter Name="Company" Type="Int32" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Gender" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="isFieldSale" Type="Boolean" />
            <asp:Parameter Name="CommisionClass" Type="Int32" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="PeopleID" Type="Int32" />
            <asp:Parameter Name="Surname" Type="String" />
            <asp:Parameter Name="OtherNames" Type="String" />
            <asp:Parameter Name="Company" Type="Int32" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Gender" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="isFieldSale" Type="Boolean" />
            <asp:Parameter Name="CommisionClass" Type="Int32" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetCompanies" TypeName="Biashara_Premier.Services.General.CompanyService"></asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ObjectDataSource3" runat="server" SelectMethod="GetGenders" TypeName="Biashara_Premier.Services.GeneralSettings"></asp:ObjectDataSource>
</asp:Content>
