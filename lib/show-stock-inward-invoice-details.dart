import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-supplier.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/inward-invoice-update-options.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'main.dart';
import 'package:intl/intl.dart';
  
  // class Category {
//   const Category(this.categoryId, this.categoryName);    
//     final String categoryId;
//     final String categoryName;    
// }

class ShowStockInwardInvoiceDetails extends StatefulWidget {
  const ShowStockInwardInvoiceDetails({super.key});

  @override
  _ShowStockInwardInvoiceDetailsState createState() => _ShowStockInwardInvoiceDetailsState();
}

class _ShowStockInwardInvoiceDetailsState extends State<ShowStockInwardInvoiceDetails> {

FocusNode supplierSearchTextFormFieldFocusNode = FocusNode();
FocusNode supplierSearchTextInputFocusNode = FocusNode();
TextEditingController supplierSearchTextEditingController = TextEditingController();


GlobalKey _stockInwardDateContainerKey = GlobalKey();
GlobalKey _clearStockInwardDateContainerKey = GlobalKey();
GlobalKey _supplierInvoiceDateContainerKey = GlobalKey();
GlobalKey _clearSupplierInvoiceDateContainerKey = GlobalKey();
GlobalKey _supplierContainerKey = GlobalKey();
GlobalKey _clearSupplierContainerKey = GlobalKey();
GlobalKey _stockInwardConfirmSearchCriteriaContainerKey = GlobalKey();

FocusNode stockInwardDateButtonFocusNode = new FocusNode();
FocusNode clearStockInwardDateButtonFocusNode = new FocusNode();
FocusNode supplierInvoiceDateButtonFocusNode = new FocusNode();
FocusNode clearSupplierInvoiceDateButtonFocusNode = new FocusNode();

FocusNode supplierButtonFocusNode = new FocusNode();
FocusNode clearSupplierButtonFocusNode = new FocusNode();

FocusNode supplierInvoiceIdButtonFocusNode = new FocusNode();
FocusNode stockInwardQtyFocusNode = new FocusNode();
FocusNode confirmSearchDetailsFocusNode = new FocusNode();
FocusNode requestLandingPriceButtonFocusNode = new FocusNode();

String supplierSearchTextInput = '';
FocusNode supplierListFocusNode = FocusNode();

bool stockInwardDateFilterReset = true;
bool supplierInvoiceDateFilterReset = true;
bool supplierNameFilterReset = true;

String supplierInvoiceDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
String stockInwardDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();

final ItemScrollController supplierListItemScrollController = ItemScrollController();
final ScrollOffsetController supplierListScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener supplierListItemPositionsListener = ItemPositionsListener.create();
int highlightedSupplierListItemIndex = 0;

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    super.initState();


    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);
    });
  }

Future<void> _onEventKey(RawKeyEvent event) async {
  return;
}

Future scrollToSupplierListViewItem(int index) async {
  supplierListItemScrollController.scrollTo(
      index: index, duration: Duration(seconds: 1));
  // productBarcodeInputFocusNode.requestFocus();
}

  @override
  Widget build(BuildContext context) {
    AppBar appBar =  AppBar(
      automaticallyImplyLeading: false,
      leading:IconButton(
        icon: const Icon(Icons.keyboard_backspace_rounded),
        onPressed: () {
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
            MaterialPageRoute(builder: (BuildContext context){
              return ShowStockInwardInvoices();
            })
          );
        },
      ),
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
          'INVOICE DETAILS',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );

      return FocusScope(
          autofocus: true,
          child: Focus(
            autofocus: true,
            canRequestFocus: true,
            onKey: (data, event) {
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                // print('FocusScope:Arrow Keyf Down Pressed.');

                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                print('FocusScope -> Focus ->Escape:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                  return KeyEventResult.handled;
                }
              return KeyEventResult.ignored;
            },
            child:
            Scaffold(
              appBar: appBar,
              body:
              ElevatedButton(
                onPressed: (){
                  print('Showing Invoice Update Options');
                  Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return InwardInvoiceUpdateOptions();
                    })
                  );
                },
                child: Column(children: [
                  Row(children: [
                    Expanded(
                      child: Text('stockInwardGRNId' ),
                    ),
                    Expanded(
                      child: Text(selectedStockInwardInvoiceDetails['stockInwardGRNId']),
                    ),
                  ],),
                  Row(children: [
                    Expanded(
                      child: Text('supplier' ),
                    ),
                    Expanded(
                      child: Text(selectedStockInwardInvoiceDetails['supplierName']),
                    ),
                  ],),
                  Row(children: [
                    Expanded(
                      child: Text('supplierInvoiceId' ),
                    ),
                    Expanded(
                      child: Text(selectedStockInwardInvoiceDetails['supplierInvoiceId']),
                    ),
                  ],),
                  Row(children: [
                    Expanded(
                      child: Text('supplierInvoiceAmount' ),
                    ),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['supplierInvoiceAmount'].toString()),),
                  ],),
                  Row(children: [
                    Expanded(child: Text('stockInwardAmount' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['stockInwardAmount'].toString()),
                    ),
                  ],),
                  Row(children: [
                    Expanded(child: Text('supplierInvoiceDate' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['supplierInvoiceDate']),),
                  ],),
                  Row(children: [
                    Expanded(child: Text('stockInwardDate' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['stockInwardDate']),),
                  ],),
                  Row(children: [
                    Expanded(child: Text('stockInwardProductCount' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['stockInwardProductCount'].toString()),),
                  ],),
                  Row(children: [
                    Expanded(child: Text('stockInwardItemQty' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['stockInwardItemQty'].toString()),),
                  ],),
                  Row(children: [
                    Expanded(child: Text('stockInwardRemarks' )),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['grnStockInwardRemarks'])),
                  ],),
                  Row(children: [
                    Expanded(child: Text('paymentMode' ),),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['grnPaymentMode'])),
                  ],),
                  Row(children: [
                    Expanded(child: Text('paymentRemarks' )),
                    Expanded(child: Text(selectedStockInwardInvoiceDetails['grnPaymentRemarks'])),
                  ],),
                  Row(children: [
                  Expanded(child: Text('paymentStatus' )),
                  Expanded(child: Text(selectedStockInwardInvoiceDetails['grnPaymentStatus'])),
                  ]),
                ]),
              ),
            ),
          ));
    }
  }