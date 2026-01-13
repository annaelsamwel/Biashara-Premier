function rdoChanged(s, e) {
    if (rdoManager.GetValue() == 1) {
        $("#lbltnxType").html("Cutomer Order")
    }
    else {
        $("#lbltnxType").html("Stock Adjustment Account")
    }

    cmbDescription.PerformCallback(rdoManager.GetValue());
}
function ArticleSelected(s, e) {

    CostCallBack.PerformCallback(cmbArticle.GetValue());
}
function AddItem() {
    if (cmbArticle.GetValue() == null) {
        alert("Please Select Article")
        return;
    }
    if (txtQuantity.GetValue() == null) {
        alert("Please Enter Quantity")
        return;
    }

    if (txtQuantity.GetValue() <= 0) {
        alert("Please Enter Quantity")
        return;
    }

    AddRemove(cmbArticle.GetValue(), txtQuantity.GetValue())
}
function Modify(id, quantity, Cost, ExpiryDate, BatchNumber) {

    var data = {
        ID: id
        , Quantity: quantity
        , Cost: Cost
        , ExpiryDate: ExpiryDate
        , BatchNumber: BatchNumber
    }

    AddCallback.PerformCallback(JSON.stringify(data))
}
function AddRemove(id, quantity) {
    var data = {
        ID: id
        , Quantity: quantity
        , Cost: txtCost.GetValue()
        , ExpiryDate: dtExpiry.GetDate()
        , BatchNumber: txtBatchMo.GetValue()
    }

    AddCallback.PerformCallback(JSON.stringify(data))
    txtQuantity.SetValue('');
    txtBatchMo.SetValue('');
    dtExpiry.SetDate(null);
    txtCost.SetValue(null);
    cmbArticle.SetValue(null);
}
function Process() {

    if (cmbDescription.GetValue() == null) {
        alert("Select " + $("#lbltnxType").html());
        return;
    }
    if (dtDate.GetDate() == null) {
        alert("Select Date");
        return;
    }
    if (confirm("Are you sure you want to process?") == false) return;
    var data = {
        Mode: rdoManager.GetValue()
        , Account: cmbDescription.GetValue()
        , Date: dtDate.GetDate()
    }
    ProcessCallBack.PerformCallback(JSON.stringify(data))
}
function ProcessCompleted(s, e) {
    if (e.result == "OK") {
        MainArticleGrid.PerformCallback('');
        cmbDescription.SetValue(null);
        dtDate.SetDate(null);
        txtQuantity.SetValue('');
        txtBatchMo.SetValue('');
        dtExpiry.SetDate(null);
        txtCost.SetValue(null);
        cmbArticle.SetValue(null);
    } else {
        alert(e.result)
    }
}