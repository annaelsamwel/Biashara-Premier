<%@ Page Title="POS Settings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="POSSettings.aspx.cs" Inherits="Biashara_Premier.General.POSSettings" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h5>POS Settings</h5>
   <hr />
    <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" ActiveTabIndex="0" EnableTabScrolling="True" EnableTheming="True" TabPosition="Left" Theme="MaterialCompact" Width="100%">
         <TabPages>
             <dx:TabPage Text="Button Mapping">
                 <TabImage IconID="businessobjects_bo_unknown_svg_32x32">
                 </TabImage>
                 <ContentCollection>
<dx:ContentControl runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" KeyFieldName="attrId" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="400px">
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <Settings ShowColumnHeaders="False" />
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" Modal="True" VerticalAlign="WindowCenter">
            </EditForm>
        </SettingsPopup>
        <EditFormLayoutProperties>
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Description">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="1">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowInCustomizationForm="True" VisibleIndex="6">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="MapID" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="MapType" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="3">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Caption="Button" FieldName="AttrDescription" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="0">
                <PropertiesTextEdit>
                    <Style Font-Bold="True">
                    </Style>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="AttrCode" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="5">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataColorEditColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" VisibleIndex="4">
            </dx:GridViewDataColorEditColumn>
            <dx:GridViewDataTextColumn FieldName="attrId" LoadReadOnlyValueFromDataModel="True" ShowInCustomizationForm="True" Visible="False" VisibleIndex="1">
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetButtonMapping" TypeName="Biashara_Premier.Services.Sales.POSService" UpdateMethod="SaveButtonMappping">
        <UpdateParameters>
            <asp:Parameter Name="attrId" Type="Int32" />
            <asp:Parameter Name="Description" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="103" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
</dx:ContentControl>
</ContentCollection>
             </dx:TabPage>
             <dx:TabPage Text="Business Printer Location">
                 <TabImage IconID="print_print_svg_32x32">
                 </TabImage>
                 <ContentCollection>
                     <dx:ContentControl runat="server">
                     </dx:ContentControl>
                 </ContentCollection>
             </dx:TabPage>
         </TabPages>
         <TabStyle HorizontalAlign="Left">
         </TabStyle>
    </dx:ASPxPageControl>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ScriptPlace" runat="server">
</asp:Content>
