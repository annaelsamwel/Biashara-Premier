<%@ Page Title="Articles" Language="C#" MasterPageFile="~/General/GeneralSettings.master" AutoEventWireup="true" CodeBehind="Article.aspx.cs" Inherits="Biashara_Premier.General.Article" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="GeneralTitle" runat="server">
    /Articles
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="GeneralContent" runat="server">
    <dx:aspxgridview runat="server" AutoGenerateColumns="False" KeyFieldName="ID" ID="ArticleList" DataSourceID="ObjectDataSource1" EnableTheming="True" Theme="MaterialCompact" Width="100%" OnCellEditorInitialize="ArticleList_CellEditorInitialize">
        <SettingsContextMenu EnableRowMenu="True">
            <RowMenuItemVisibility CollapseDetailRow="False" CollapseRow="False" DeleteRow="False" EditRow="False" ExpandDetailRow="False" ExpandRow="False" NewRow="False">
                <ExportMenu ExportToCsv="False" Visible="True" />
            </RowMenuItemVisibility>
        </SettingsContextMenu>
        <StylesExport>
            <Cell Font-Size="8pt">
            </Cell>
        </StylesExport>
        <SettingsPager PageSize="30">
        </SettingsPager>
        <SettingsEditing Mode="PopupEditForm">
        </SettingsEditing>
        <SettingsDataSecurity AllowDelete="False" />
        <SettingsPopup>
            <EditForm HorizontalAlign="Center" VerticalAlign="TopSides" Width="900px" Modal="True">
            </EditForm>
        </SettingsPopup>
        <SettingsSearchPanel Visible="True" />
        <SettingsExport EnableClientSideExportAPI="True" ExcelExportMode="WYSIWYG" LeftMargin="5" PaperKind="A4" RightMargin="5" SplitDataCellAcrossPages="True">
            <PageHeader Center="LIST OF ARTICLES">
                <Font Bold="True" Size="12pt"></Font>
            </PageHeader>
        </SettingsExport>
        <EditFormLayoutProperties ColCount="3" ColumnCount="3">
            <Items>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Code">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="2" ColumnName="Description" ColumnSpan="2">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Categorry">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Article Group">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="BOM ">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="UOM ">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Cost">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Price">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Currency ">
                </dx:GridViewColumnLayoutItem>
                  <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Addig Stock">
                </dx:GridViewColumnLayoutItem>
                  <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Issueing Stock">
                </dx:GridViewColumnLayoutItem>
                 <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Min Quantity">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Disabled">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Check Stock">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Sale AC">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Cost AC">
                </dx:GridViewColumnLayoutItem>
                <dx:GridViewColumnLayoutItem ColSpan="1" ColumnName="Stock AC">
                </dx:GridViewColumnLayoutItem>
                <dx:EditModeCommandLayoutItem ColSpan="3" ColumnSpan="3" HorizontalAlign="Right">
                </dx:EditModeCommandLayoutItem>
            </Items>
        </EditFormLayoutProperties>
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" VisibleIndex="14">
            </dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn FieldName="ID" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="0">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Code" LoadReadOnlyValueFromDataModel="True"  VisibleIndex="1">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Category" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="2">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Description" LoadReadOnlyValueFromDataModel="True" VisibleIndex="4">
                <PropertiesTextEdit>
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Cost" LoadReadOnlyValueFromDataModel="True" VisibleIndex="5">
                <PropertiesTextEdit DisplayFormatString="N2">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Price" LoadReadOnlyValueFromDataModel="True" VisibleIndex="6">
                <PropertiesTextEdit DisplayFormatString="N2">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="SalePrice" LoadReadOnlyValueFromDataModel="True" VisibleIndex="7">
                <PropertiesTextEdit DisplayFormatString="N2">
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="UOM" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="8" Caption="U">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="BOM" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="9" Caption="B">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Tax" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="10">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Group" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="11">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="TaxCategory" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="12">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="ArticleGroup" LoadReadOnlyValueFromDataModel="True" VisibleIndex="13">
                <PropertiesComboBox DataSourceID="ArticleGropuDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CurrencyID" LoadReadOnlyValueFromDataModel="True" Visible="False" Caption="Currency " VisibleIndex="15">
                 <PropertiesComboBox DataSourceID="CurrencyDataSource" TextField="Currency" ValueField="CurrencyID">
                     <ValidationSettings>
                         <RequiredField IsRequired="True" />
                     </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="Currency" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="16" Caption="CR">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataCheckColumn FieldName="Disabled" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="17">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataComboBoxColumn FieldName="UOMID" LoadReadOnlyValueFromDataModel="True" Visible="False" Caption="UOM " VisibleIndex="18">
                <PropertiesComboBox DataSourceID="UOMDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="BOMID" LoadReadOnlyValueFromDataModel="True" Visible="False" Caption="BOM " VisibleIndex="19">
                <PropertiesComboBox DataSourceID="BOMDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataCheckColumn FieldName="CheckStock" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="20">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataComboBoxColumn FieldName="AddigStock" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="21">
                 <PropertiesComboBox DataSourceID="AstockeDataSource" TextField="AttrDescription" ValueField="attrId">
                     <ValidationSettings>
                         <RequiredField IsRequired="True" />
                     </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="IssueingStock" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="22">
                 <PropertiesComboBox DataSourceID="IstockeDataSource" TextField="AttrDescription" ValueField="attrId">
                     <ValidationSettings>
                         <RequiredField IsRequired="True" />
                     </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="MinQuantity" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="23">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="SaleAccount" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="24">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="CostAccount" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="25">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="StockAccount" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="26">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="SaleAC" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="27">
                 <PropertiesComboBox DataSourceID="SaleACDataSource" TextField="AccountName" ValueField="AccountNo">
                     <ValidationSettings>
                         <RequiredField IsRequired="True" />
                     </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CostAC" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="28">
                <PropertiesComboBox DataSourceID="CostACDataSource" TextField="AccountName" ValueField="AccountNo">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="StockAC" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="29">
                <PropertiesComboBox DataSourceID="StockACDataSource" TextField="AccountName" ValueField="AccountNo">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataCheckColumn FieldName="HasEmpty" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="30">
            </dx:GridViewDataCheckColumn>
            <dx:GridViewDataTextColumn FieldName="SubCategory" LoadReadOnlyValueFromDataModel="True" Visible="False" VisibleIndex="31">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn Caption="Categorry" FieldName="CategoryID" LoadReadOnlyValueFromDataModel="True" VisibleIndex="3">
                <PropertiesComboBox DataSourceID="CategoryDataSource" TextField="AttrDescription" ValueField="attrId">
                    <ValidationSettings>
                        <RequiredField IsRequired="True" />
                    </ValidationSettings>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
        <Toolbars>
            <dx:GridViewToolbar>
                <Items>
                    <dx:GridViewToolbarItem Text="Preview" NavigateUrl="javascript:PreviewArticle()">
                        <Image IconID="print_preview_16x16">
                        </Image>
                    </dx:GridViewToolbarItem>
                    <dx:GridViewToolbarItem Text="Price List" NavigateUrl="javascript:PreviewPrice()" >
                        <Image IconID="chart_chartsshowlegend_16x16">
                        </Image>
                    </dx:GridViewToolbarItem>
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
    </dx:aspxgridview>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetArticles" UpdateMethod="saveArticle" InsertMethod="saveArticle" TypeName="Biashara_Premier.Services.ArticleService">
        <InsertParameters>
            <asp:Parameter Name="ID" Type="Int32" />
            <asp:Parameter Name="Code" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Cost" Type="Double" />
            <asp:Parameter Name="Price" Type="Double" />
            <asp:Parameter Name="TaxCategory" Type="Int32" />
            <asp:Parameter Name="ArticleGroup" Type="Int32" />
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Disabled" Type="Boolean" />
            <asp:Parameter Name="UOMID" Type="Int32" />
            <asp:Parameter Name="CategoryID" Type="Int32" />
            <asp:Parameter Name="BOMID" Type="Int32" />
            <asp:Parameter Name="CheckStock" Type="Boolean" />
            <asp:Parameter Name="AddigStock" Type="Int32" />
            <asp:Parameter Name="IssueingStock" Type="Int32" />
            <asp:Parameter Name="MinQuantity" Type="Double" />
            <asp:Parameter Name="SaleAC" Type="String" />
            <asp:Parameter Name="CostAC" Type="String" />
            <asp:Parameter Name="StockAC" Type="String" />
        </InsertParameters>

        <UpdateParameters>
            <asp:Parameter Name="ID" Type="Int32" />
            <asp:Parameter Name="Code" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Cost" Type="Double" />
            <asp:Parameter Name="Price" Type="Double" />
            <asp:Parameter Name="TaxCategory" Type="Int32" />
            <asp:Parameter Name="ArticleGroup" Type="Int32" />
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Disabled" Type="Boolean" />
            <asp:Parameter Name="UOMID" Type="Int32" />
            <asp:Parameter Name="CategoryID" Type="Int32" />
            <asp:Parameter Name="BOMID" Type="Int32" />
            <asp:Parameter Name="CheckStock" Type="Boolean" />
            <asp:Parameter Name="AddigStock" Type="Int32" />
            <asp:Parameter Name="IssueingStock" Type="Int32" />
            <asp:Parameter Name="MinQuantity" Type="Double" />
            <asp:Parameter Name="SaleAC" Type="String" />
            <asp:Parameter Name="CostAC" Type="String" />
            <asp:Parameter Name="StockAC" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="CategoryDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="108" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="ArticleGropuDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="102" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="UOMDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="106" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
     <asp:ObjectDataSource ID="BOMDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="107" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
     <asp:ObjectDataSource ID="AstockeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="105" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="IstockeDataSource" runat="server" SelectMethod="GetAttributes" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="105" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="CurrencyDataSource" runat="server" SelectMethod="GetCurrency" TypeName="Biashara_Premier.Services.GeneralSettings">
        
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="CostACDataSource" runat="server" SelectMethod="GetAcountByHeader" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="17" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="SaleACDataSource" runat="server" SelectMethod="GetAcountByHeader" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="15" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>
    <asp:ObjectDataSource ID="StockACDataSource" runat="server" SelectMethod="GetAcountByHeader" TypeName="Biashara_Premier.Services.GeneralSettings">
        <SelectParameters>
            <asp:Parameter DefaultValue="3" Name="ID" Type="Int32" />
        </SelectParameters>
    </asp:ObjectDataSource>

    <asp:ObjectDataSource ID="ObjectDataSource2" runat="server" InsertMethod="saveArticle" SelectMethod="GetArticles" TypeName="Biashara_Premier.Services.ArticleService" UpdateMethod="saveArticle">
        <InsertParameters>
            <asp:Parameter Name="ID" Type="Int32" />
            <asp:Parameter Name="Code" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Cost" Type="Single" />
            <asp:Parameter Name="Price" Type="Single" />
            <asp:Parameter Name="TaxCategory" Type="Int32" />
            <asp:Parameter Name="ArticleGroup" Type="Int32" />
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Disabled" Type="Boolean" />
            <asp:Parameter Name="UOMID" Type="Int32" />
            <asp:Parameter Name="CategoryID" Type="Int32" />
            <asp:Parameter Name="BOMID" Type="Int32" />
            <asp:Parameter Name="CheckStock" Type="Boolean" />
            <asp:Parameter Name="AddigStock" Type="Int32" />
            <asp:Parameter Name="IssueingStock" Type="Int32" />
            <asp:Parameter Name="MinQuantity" Type="Single" />
            <asp:Parameter Name="SaleAC" Type="String" />
            <asp:Parameter Name="CostAC" Type="String" />
            <asp:Parameter Name="StockAC" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="ID" Type="Int32" />
            <asp:Parameter Name="Code" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="Cost" Type="Single" />
            <asp:Parameter Name="Price" Type="Single" />
            <asp:Parameter Name="TaxCategory" Type="Int32" />
            <asp:Parameter Name="ArticleGroup" Type="Int32" />
            <asp:Parameter Name="CurrencyID" Type="Int32" />
            <asp:Parameter Name="Disabled" Type="Boolean" />
            <asp:Parameter Name="UOMID" Type="Int32" />
            <asp:Parameter Name="CategoryID" Type="Int32" />
            <asp:Parameter Name="BOMID" Type="Int32" />
            <asp:Parameter Name="CheckStock" Type="Boolean" />
            <asp:Parameter Name="AddigStock" Type="Int32" />
            <asp:Parameter Name="IssueingStock" Type="Int32" />
            <asp:Parameter Name="MinQuantity" Type="Single" />
            <asp:Parameter Name="SaleAC" Type="String" />
            <asp:Parameter Name="CostAC" Type="String" />
            <asp:Parameter Name="StockAC" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>


    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" ClientInstanceName="CallPreviewArticle"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Article List"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" OnLoad="ReportViewer1_Load" OnReportError="ReportViewer1_ReportError" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\General\rptArticleList.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
                    </div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" ClientInstanceName="CallPreviewPrice"  PopupHorizontalAlign="WindowCenter" Modal="True" HeaderText="Price List"
        PopupVerticalAlign="WindowCenter" Width="750" Theme="MaterialCompact" BackColor="White" AllowDragging="True" CloseAction="CloseButton" ShowMaximizeButton="True"   >
        <ContentCollection>
           
            <dx:PopupControlContentControl runat="server">
                 <div style="width:100%; height:500px; overflow:auto">
                <rsweb:ReportViewer ID="ReportViewer2" runat="server" OnLoad="ReportViewer2_Load" OnReportError="ReportViewer1_ReportError" BackColor="" ClientIDMode="AutoID" HighlightBackgroundColor="" InternalBorderColor="204, 204, 204" InternalBorderStyle="Solid" InternalBorderWidth="1px" LinkActiveColor="" LinkActiveHoverColor="" LinkDisabledColor="" PrimaryButtonBackgroundColor="" PrimaryButtonForegroundColor="" PrimaryButtonHoverBackgroundColor="" PrimaryButtonHoverForegroundColor="" SecondaryButtonBackgroundColor="" SecondaryButtonForegroundColor="" SecondaryButtonHoverBackgroundColor="" SecondaryButtonHoverForegroundColor="" SplitterBackColor="" ToolbarDividerColor="" ToolbarForegroundColor="" ToolbarForegroundDisabledColor="" ToolbarHoverBackgroundColor="" ToolbarHoverForegroundColor="" ToolBarItemBorderColor="" ToolBarItemBorderStyle="Solid" ToolBarItemBorderWidth="1px" ToolBarItemHoverBackColor="" ToolBarItemPressedBorderColor="51, 102, 153" ToolBarItemPressedBorderStyle="Solid" ToolBarItemPressedBorderWidth="1px" ToolBarItemPressedHoverBackColor="153, 187, 226" Height="600px" Width="100%">
         <LocalReport ReportPath="Report\ReportsTemplate\General\PriceList.rdlc">
         </LocalReport>
        </rsweb:ReportViewer>
                    </div>

            </dx:PopupControlContentControl></ContentCollection></dx:ASPxPopupControl>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ScriptPlace" runat="server">
    <script>
         function PreviewArticle() {
            var s = "<%: ReportViewer1.ClientID%>"

            __doPostBack(s,"2021");

            CallPreviewArticle.Show();
        }

        function PreviewPrice() {
            var s = "<%: ReportViewer2.ClientID%>"

            __doPostBack(s,"2021");

            CallPreviewPrice.Show();
        }
    </script>
</asp:Content>