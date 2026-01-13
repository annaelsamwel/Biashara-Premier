<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="GeneralDefaults.ascx.cs" Inherits="Biashara_Premier.UserControls.General.GeneralDefaults"  %>
<%@ Register Assembly="DevExpress.Web.v19.1, Version=19.1.13.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" Width="100%" ClientInstanceName="GeneralDefaultCallBackB" OnCallback="ASPxCallbackPanel1_Callback" Theme="MaterialCompact">
    <ClientSideEvents EndCallback="function(s, e) {
	LoadingPanel.Hide();
}" />
    <PanelCollection>
        <dx:PanelContent>
<div class="row">
    <asp:HiddenField ID="HidenImageData" runat="server" ClientIDMode="Static" />
    <div class="col-sm-5">
        <div class="form-group">
            <label>Logo</label>
            <dx:ASPxBinaryImage CssClass="form-control" Width="100%" ID="ASPxBinaryImage1" ClientInstanceName="imgLogo" runat="server" Height="200px" Theme="MaterialCompact"></dx:ASPxBinaryImage>       
            
        </div>
        <div class="form-group">
            
<dx:ASPxUploadControl ID="ASPxUploadControl1"   runat="server" UploadMode="Advanced" Width="100%" AutoStartUpload="True" ShowProgressPanel="True" Theme="MaterialCompact" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete">
                <ValidationSettings DisableHttpHandlerValidation="True" MaxFileSize="4194304" AllowedFileExtensions=".jpg,.jpeg,.gif,.png">
                </ValidationSettings>
                <ClientSideEvents FilesUploadComplete="function(s, e) {
                   }" FileUploadComplete="function(s, e) {
                   var img = imgLogo.GetMainElement();
                    img.src = 'data:image/png;base64,' + e.callbackData;
                    $('#HidenImageData').val(e.callbackData);
                    
	 
}" />
                <AdvancedModeSettings EnableDragAndDrop="True">
                </AdvancedModeSettings>
            </dx:ASPxUploadControl>
        </div>
        <div class="form-group">
            <label>Company Name</label>
            <dx:ASPxComboBox ID="cmbCompanyName" runat="server" CssClass="W-100" Theme="MaterialCompact" DataSourceID="ObjectDataSource1" EnableTheming="True" TextField="CompanyName" ValueField="CompanyID" OnDataBound="cmbCompanyName_DataBound"></dx:ASPxComboBox>

            <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetCompanies" TypeName="Biashara_Premier.Services.General.CompanyService"></asp:ObjectDataSource>

        </div>
        <div class="form-group">
            <label>Reporting Base Date</label>
            <dx:ASPxDateEdit ID="dtReporting" runat="server" CssClass="w-100" Theme="MaterialCompact" EditFormat="Custom" EditFormatString="dd MMMM yyyy"></dx:ASPxDateEdit>

        </div>
         <div class="form-group">
            <label>Financial Year</label>
            <dx:ASPxDateEdit ID="dtFinancialYear" runat="server" CssClass="w-100" Theme="MaterialCompact" EditFormat="Custom" EditFormatString="dd MMMM"></dx:ASPxDateEdit>

        </div>
        <br />
        <dx:ASPxButton ID="ASPxButton1" AutoPostBack="false" runat="server" Text="Save" Theme="MaterialCompact">
            <ClientSideEvents Click="function(s, e) {
	GeneralDefaultCallBackB.PerformCallback('');
                LoadingPanel.Show();
}" />

        </dx:ASPxButton>
    </div>
</div>
        </dx:PanelContent>
    </PanelCollection>
</dx:ASPxCallbackPanel>
<dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel"
        Modal="True">
 </dx:ASPxLoadingPanel>



   