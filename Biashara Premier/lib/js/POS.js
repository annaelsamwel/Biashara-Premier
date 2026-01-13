
var TotalAmount = 0;
var SelectedOrderLocationID
var SelectedOrderLocationName
var SelectedCustomerNO
var CurrentOrderLocationID
var CurrentOrderLocationName
var CurrentOrderID =0
var CurrentCustomerNO
var v_count =0
$(document).on('click', '#btnShowPop', function (e) {
    PopGroup.Show();
});

$(".posGroupedButons").on('click', function (e) {
    $(".posButon").css('background-color', this.style.backgroundColor);
    $(".posButon").val("");
    var table = $.parseJSON(articleMapps.value);
    var arr = table.filter(x => x.AttrID == this.id.toString().split("_")[1].toString())
  
    var i = 0;
    for (i = 0; i < arr.length; i++) {
        $("#" + arr[i].Tag.toString()).val(arr[i].Description)
    }

    PopGroup.Hide();
});

$(".posButon").on('click', function (e) {
    if (this.value != "") {
        DeleteItem(this.value, 1)
        
    }
});
function VerifyAdding(s, e) {
    if (e.result == "0") {
        alert("The quantity entered exceed available, please add items in the stock.")
        
    } else {
        POSGrid.PerformCallback("Refresh|1")
    }
}
function TCallbackDone(s, e) {
   
}
function DeleteItem(v,d) {

    AddCheckCallBack.PerformCallback("Add|" + v + "|" + d.toString())
        
}


$("#txtArticle").on('keyup', function (event) {
    if (event.keyCode === 13) {
        event.preventDefault();
        var table = $.parseJSON(AllAticles.value);
        var arr = table.find(x => x.Code == txtArticle.value)
        if (arr != null) {
            DeleteItem(arr.Description, 1)
        }
       
    }
});
function ClearOrder() {
    CurrentOrderID = 0
    SelectedOrderLocationID = 0
    SelectedOrderLocationName = ""
    SelectedCustomerNO = 0
    CurrentOrderLocationID = 0
    CurrentOrderLocationName = ""
    CurrentCustomerNO = 0
    v_count = 0;
    $("#DisplayData").html("");
    POSGrid.PerformCallback("Clear|1")
}
$("#btnClear").on('click', function (e) {
    
    ClearOrder();
    
});

$("#btnPay").on('click', function (e) {

    PaymentCallBack.PerformCallback("");
    


});
$("#btnCancelPay").on('click', function (e) {
    $("#txtPayable").val("");
    $("#txtAmount").val("");
    $("#txtChange").val("");
PopPayment.Hide();


});

function OnCallbackComplete(s, e) {
    var n = Number(e.result)
    if (n == -1) {
        alert("Till not Closed, plese close the Till");
        return
    }
    TotalAmount = 0;
    if (n > 0) {
        TotalAmount = n;
        $("#txtPayable").val((n.toLocaleString("en-TZ", { style: "currency", currency: "TSH", minimumFractionDigits: 2 })).replace("TSH",""));
        $("#txtAmount").val(e.result);
        $("#txtChange").val(0);

        PopPayment.Show();
    } else {
        AlertPop.Show();
    }
}

$("#btnAlertClose").on('click', function (e) {
    $("#txtPayable").val("");
    $("#txtAmount").val("");
    $("#txtChange").val("");
    AlertPop.Hide();


});
$("#txtAmount").on("input",function (e) {
    var A = Number($("#txtAmount").val())- TotalAmount  

    $("#txtChange").val((A.toLocaleString("en-TZ", { style: "currency", currency: "TSH", minimumFractionDigits: 2 })).replace("TSH", ""));
});


$("#btnPressOrder").on('click', function (e) {
    if (Number(CurrentOrderLocationID) > 0 && Number(CurrentCustomerNO) > 0) {
        PressOrder()

        return;
    }
    $(".btnLocation").css('background-color', '#586e8c');
    OrderLocationCallBack.PerformCallback("")
   

});
function OrderSettingValueChanged(s, e) {
    //console.dir( OrderSetting.GetValue())
}
$(".btnLocation").on("click", function (e) {

    SelectedOrderLocationID = this.id.split("_")[1]
    SelectedOrderLocationName = this.value
   // OrderManager.Hide();
    POSOrderCustomer.SetHeaderText(this.value)
    CustomerNoCallBack.PerformCallback(SelectedOrderLocationID);
});
$("#btnMakePayment").on("click", function (e) {
   
    if (isNaN($("#txtChange").val().replace(",", "").replace("-","")) == true) {
        alert("Amount entered is not a numeric")
        return;
    }

    var C = $("#txtChange").val().replace(",", "");
  
    

    if (C.toString().indexOf("-") >= 0) {
        C = C.replace("-", "") * -1;
    }
    if (C<0 ) {
        alert("Amount is less than required");
        return;
    }
   
    var P = Number($("#txtPayable").val().replace(",", ""));
    var A = Number($("#txtAmount").val().replace(",", ""));

    MakePaymentCallBack.PerformCallback("Pay|" + P.toString() + "|" + A.toString())
})

function PaymentCompleted(s,e) {


    $("#txtPayable").val("");
    $("#txtAmount").val("");
    $("#txtChange").val("");
    PopPayment.Hide();
    console.dir(e.result)
    ClearOrder();
    if (e.result != "") {
        var settings = {
            "async": true,
            "crossDomain": true,
            "url": "http://localhost:2891/orderprinting",
            "method": "POST",
            "content-type": "application/json; charset=utf-8",
            "cache-control": "no-cache",
            "processData": false,
            "data": e.result
        }

        $.ajax(settings).done(function (response) {

        });
    }
}
function OrderLocationCallBackEnd(s, e) {
    var table = $.parseJSON(e.result);
    table.forEach(function (item) {
        $("#L_" + item.RefNo.toString()).css('background-color', "#519c11");
    });
    OrderSetting.SetValue(1);
    OrderManager.Show();
}
function CustomerNoCallBackEnd(s, e) {
    $(".OrderCustomerNo").css('background-color', "#a0b6d9");
    $('.OrderCustomerNo').attr('disabled', false);
    $('.OrderCustomerNo').attr('title', "");
    //
    var table = $.parseJSON(e.result.toString().split("|")[0]);
    var u = e.result.toString().split("|")[1];
     v_count = Number(e.result.toString().split("|")[2]);
    table.forEach(function (item) {
        if (item.UserID.toString() == u.toString()) {
            $("#N_" + item.CustomerNo.toString()).css('background-color', "#71c20e");
            $("#N_" + item.CustomerNo.toString()).attr('title', item.OrderID);
            if (v_count > 0) {
                $("#N_" + item.CustomerNo.toString()).attr('disabled', true);
            }
        } else {
            $("#N_" + item.CustomerNo.toString()).css('background-color', "#e2e6df");
            $("#N_" + item.CustomerNo.toString()).attr('disabled', true);

        }
    });
    POSOrderCustomer.Show()
}

$(".OrderCustomerNo").on("click", function (e) {

   
    SelectedCustomerNO = this.value
    
    if (this.title != "") {
        if (CurrentOrderID == 0) {
            CurrentOrderID = this.title
            POSGrid.PerformCallback("Load|" + this.title.toString() + "|" + SelectedCustomerNO.toString());
        }
        
        
    } else {
        
    }
    if (v_count > 0) {
        CurrentOrderLocationID = SelectedOrderLocationID;
        CurrentOrderLocationName = SelectedOrderLocationName;
        CurrentCustomerNO = SelectedCustomerNO;
        OrderManager.Hide();
        POSOrderCustomer.Hide();
        PressOrder()
        return;
    }
    CurrentOrderLocationID = SelectedOrderLocationID;
    CurrentOrderLocationName = SelectedOrderLocationName;
    CurrentCustomerNO = SelectedCustomerNO;
    $("#DisplayData").html("<strong>ORDER LOCATION: " + CurrentOrderLocationName + ", CUSTOMER NO:" + CurrentCustomerNO + "</strong>"  );
    OrderManager.Hide();
    POSOrderCustomer.Hide();
});
function PressOrder() {
    PressOrderCallBack.PerformCallback(CurrentOrderID.toString() + "|" + CurrentOrderLocationID.toString() + "|" + CurrentCustomerNO.toString())
}
function PressOrderCallBackCompleted(s, e) {
    ClearOrder();
    if (e.result != "") {
        var settings = {
            "async": true,
            "crossDomain": true,
            "url": "http://localhost:2891/orderprinting",
            "method": "POST",
            "content-type": "application/json; charset=utf-8",
            "cache-control": "no-cache",
            "processData": false,
            "data": e.result
        }

        $.ajax(settings).done(function (response) {
          
        });
    }
}