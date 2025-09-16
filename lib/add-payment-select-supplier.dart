import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'add-payment.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-supplier.dart';
import 'package:ansimart/main.dart';
import 'package:intl/intl.dart';
// class Category {
//   const Category(this.categoryId, this.categoryName);    
//     final String categoryId;
//     final String categoryName;    
// }

class AddPaymentSelectSupplier extends StatefulWidget {
  const
  AddPaymentSelectSupplier({super.key});

  @override
  _AddPaymentSelectSupplierState createState() => _AddPaymentSelectSupplierState();
}

class _AddPaymentSelectSupplierState extends State<AddPaymentSelectSupplier> {

FocusNode supplierSearchTextFormFieldFocusNode = FocusNode();
FocusNode supplierSearchTextInputFocusNode = FocusNode();
TextEditingController supplierSearchTextEditingController = TextEditingController();

String supplierSearchTextInput = '';
FocusNode supplierListFocusNode = FocusNode();

final ItemScrollController supplierListItemScrollController = ItemScrollController();
final ScrollOffsetController supplierListScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener supplierListItemPositionsListener = ItemPositionsListener.create();
int highlightedSupplierListItemIndex = 0;


void subscribeToSupplierList()
{

  DatabaseReference ref = FirebaseDatabase.instance.ref('invoiceIds');

// Get the Stream
  Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
  stream.listen((DatabaseEvent databaseEvent) {
    if(databaseEvent != null && databaseEvent.snapshot.value != null)
    {
      Map<dynamic,dynamic> snapshotMap = databaseEvent.snapshot.value as Map;
      // print(snapshotMap);
      // print(snapshotMap.length);
      // print(snapshotMap.values);
      // snapshotMap.values.forEach((element) {
      //   print(element);
      // });
      supplierInvoiceIds = [];

      snapshotMap.forEach((key, value) {
        if(value['supplierName'] != null && value['stockInwardDate'] != null) {
          // print('Supplier Name from GRN :' + value['supplierName']);
          // print('Selected Supplier:' + selectedSupplier);
          // print('Stock Inward Date from GRN :' + value['stockInwardDate']);
          // print('Selected Stock Inward Date:' + stockInwardDate.toString());
          if (value['supplierName'] == selectedSupplier && value['stockInwardDate'] == stockInwardDate) {
            // print(value['supplierName'] + ':' + value['supplierInvoiceId']);
            supplierInvoiceIds.add(value['supplierInvoiceId']);
          }
        }
        // supplierInvoiceIdSnapshotList.add(value['supplierInvoiceId']);

      });
      // for (var element in snapshotMap) {
      //   supplierInvoiceIdSnapshotList.add(element);
      //   supplierInvoiceIds.add(element['name']);
      // }
    }
    supplierInvoiceIdSearchResults = supplierInvoiceIds;
    // setState(() {
    //
    // });
    // if(kDebugMode)
    // {
    //   print(supplierInvoiceIdSearchResults);
    // }

    retrievingSupplierInvoiceIds = false;
    // FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);

  });
}

void retrieveSuppliers()
{
  FirebaseDatabase
      .instance
       .ref('stores/KIRANAWALA_STORE_11/supplierNames')
      .once()
      .then((databaseEvent){
    if(databaseEvent.snapshot.value != null)
    {
      if(kDebugMode) {
        print(databaseEvent.snapshot.value);
      }
      Map<dynamic, dynamic> suppliersMap = databaseEvent.snapshot.value as Map<dynamic, dynamic>;
      if(kDebugMode) {
        print(suppliersMap);
      }
      suppliers = [];
      suppliersMap.forEach((key, value) {
        if(kDebugMode) {
          print(value);
          print(value['supplierName']);
        }
        suppliers.add(value['supplierName']);
      });
      supplierSearchResults = suppliers;
      supplierSearchResults.sort((String a, String b) {
        return a.compareTo(b);
      });
      if(kDebugMode)
      {
        print(supplierSearchResults);
      }
      FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);
      setState(() {
        retrievingSuppliers = false;
        // FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);
      });

      //
      // for (var element in supplierSnapshotList) {
      //   supplierSnapshotList.add(element);
      //   // FirebaseDatabase
      //   //     .instance
      //   //     .ref()
      //   //     .child('supplierNames')
      //   //     .push()
      //   //     .set({
      //   //   'name':element['name'],
      //   //   'supplierId': DateFormat('yyyyMMddHHmmss').format(DateTime.now()).toString().toUpperCase()
      //   // });
      // }
    }

  });
}

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    super.initState();
    // getProductCategories();
    suppliers = [];
    // supplierSnapshotList = [];
    // retrievingSuppliers = true;
    retrieveSuppliers();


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
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
          'SUPPLIERS',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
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
                if (supplierListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (supplierSearchResults.length > 0) {
                    highlightedSupplierListItemIndex =
                        highlightedSupplierListItemIndex + 1;
                    if (highlightedSupplierListItemIndex == supplierSearchResults.length) {
                      highlightedSupplierListItemIndex = 0;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToSupplierListViewItem(highlightedSupplierListItemIndex);
                    });
                  }
                }
                else {
                  // _scrollablePositionedListFocusNode.requestFocus();
                  if (supplierSearchResults.length > 0) {
                    FocusScope.of(context).requestFocus(
                        supplierListFocusNode);

                    setState(() {
                      highlightedSupplierListItemIndex = 0;
                      scrollToSupplierListViewItem(highlightedSupplierListItemIndex);
                    });
                  }
                }
                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                // print('FocusScope:Arrow Keyf Down Pressed.');
                if (supplierListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (supplierSearchResults.length > 0) {
                    highlightedSupplierListItemIndex =
                        supplierSearchResults.length;
                    if (highlightedSupplierListItemIndex == supplierSearchResults.length) {
                      highlightedSupplierListItemIndex = supplierSearchResults.length;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToSupplierListViewItem(highlightedSupplierListItemIndex);
                    });
                  }
                }
                else {
                  // _scrollablePositionedListFocusNode.requestFocus();
                  if (supplierSearchResults.length > 0) {
                    FocusScope.of(context).requestFocus(
                        supplierListFocusNode);

                    setState(() {
                      highlightedSupplierListItemIndex = 0;
                      scrollToSupplierListViewItem(highlightedSupplierListItemIndex);
                    });
                  }
                }
                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                print('FocusScope -> Focus ->Escape:Handled');

                if (supplierSearchTextInputFocusNode.hasFocus) {
                  if(supplierSearchTextEditingController.text.length == 0 )
                  {
                    focusGRNStockInwardAmountButtonNode = true;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    grnStockInwardId = DateFormat(
                        'ddMMMyyyy-HHmmss')
                        .format(DateTime.now())
                        .toString().toUpperCase();

                    grnSupplierInvoiceId = grnStockInwardId;

                    paymentReceiver = 'N/A';
                    paymentMode = 'CASH';
                    paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
                    amountPaid = 0.0;

                    Navigator.pop(context);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context)
                            {
                              return const AddPayment();
                            }));
                  }
                  else
                  {
                    supplierSearchTextInput = '';
                    supplierSearchTextEditingController.clear();
                  }
                }

                if (supplierListFocusNode.hasFocus) {
                  supplierSearchTextInput = '';
                  supplierSearchTextEditingController.text = '';

                  FocusScope.of(context).requestFocus(
                      supplierSearchTextInputFocusNode);

                  if (suppliers.length > 0) {
                    highlightedSupplierListItemIndex = 0;

                    setState(() {
                      scrollToSupplierListViewItem(highlightedSupplierListItemIndex);
                    });
                  }
                }
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                paymentReceiver = supplierSearchResults[highlightedSupplierListItemIndex];
                print('Add GRN -> Select Supplier -> SelectGRNSupplier -> grnSupplierName :' + paymentReceiver);

                focusGRNStockInwardAmountButtonNode = true;
                focusGRNSupplierNameButtonNode = false;
                focusGRNStockInwardDateButtonNode = false;
                focusConfirmGRNDetailsButtonNode = false;

                grnStockInwardId = DateFormat(
                    'ddMMMyyyy-HHmmss')
                    .format(DateTime.now())
                    .toString().toUpperCase();

                grnSupplierInvoiceId = grnStockInwardId;
                Navigator.pop(context);
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return AddPayment();
                }
                ));
                  return KeyEventResult.handled;
                }

              return KeyEventResult.ignored;
            },
            child:
            Scaffold(
              appBar: AppBar(
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  icon:Icon(Icons.add_box_sharp),
                  onPressed:(){
                    print('Add New Supplier');
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                        builder: (BuildContext context){
                          return AddSupplier();
                        }
                      )
                    );
                  },
                  )
              ],
              leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  focusGRNStockInwardAmountButtonNode = false;
                  focusGRNSupplierNameButtonNode = true;
                  focusGRNStockInwardDateButtonNode = false;
                  focusConfirmGRNDetailsButtonNode = false;

                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context)
                          {
                            return const AddPayment();
                          }));
                },
              ),
            ),
              body:

              Builder(
                builder: (context) {
                  return SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                      SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height,
                          child: RawKeyboardListener(
                              onKey: (key) {
                              },
                              focusNode: supplierSearchTextFormFieldFocusNode,
                              child: TextFormField(
                                  focusNode: supplierSearchTextInputFocusNode,
                                  controller: supplierSearchTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.text,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24.0,
                                    color: Colors.black,
                                  ),
                                  autofocus: true,
                                  textAlign: TextAlign.center,
                                  cursorColor: Colors.black,
                                  cursorWidth: 8.0,
                                  decoration: InputDecoration(
                                      hintStyle: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize: 30.0,
                                          fontWeight: FontWeight.bold)),
                                  onChanged: (value) {
                                    if (kDebugMode) {
                                      print(value);
                                    }
                                    if (value.isNotEmpty) {
                                      supplierSearchResults = [];
                                      print(supplierSearchResults.length.toString());

                                      for (var supplier in suppliers) {
                                        // if(kDebugMode) {
                                        //   print(supplier);
                                        // }
                                        if (supplier.toLowerCase().contains(
                                            value.toLowerCase())) {
                                          supplierSearchResults.add(supplier);
                                        }
                                      }
                                      supplierSearchResults.sort((String a, String b) {
                                        return a.compareTo(b);
                                      });
                                      print(supplierSearchResults.toString());
                                    }
                                    else
                                      {
                                        supplierSearchResults = suppliers;
                                      }
                                    setState(() {

                                    });
                                  },
                                  onFieldSubmitted: (value) {
                                    if (value != null && value
                                        .toString()
                                        .length > 0) {
                                      supplierSearchTextInput = value.toString();
                                      supplierSearchTextEditingController.text = '';
                                      // getProductDetailsFromCache();
                                    }
                                    else {
                                      // print(
                                      //     'Entered Barcode is either null,empty or invalid. Please check');
                                      {
                                        if(supplierListFocusNode.hasFocus)
                                        {
                                          // print('Product List Node has Focus');
                                        }
                                        else
                                        {
                                          // requestNumberMessage = 'PRICE';
                                          // playWarningSound();
                                          // Navigator.of(context).push<dynamic>(
                                          //     MaterialPageRoute(
                                          //         builder: (BuildContext context) {
                                          //           return RequestNumber();
                                          //         })).then((inputPrice) {
                                          //   print('Returned Price:' + inputPrice.toString());
                                          //   if(inputPrice != null)
                                          //   {
                                          //     if (double.parse(inputPrice.toString()) > 0) {
                                          //       String timeStamp = DateFormat(
                                          //           'yyyymmddHHmmssSSS').format(
                                          //           DateTime.now().add(const Duration(days: 0)));
                                          //       double noBarCodePOSProductPrice = double.parse(
                                          //           inputPrice.toString());
                                          //       String noBarCodePOSProductCode = timeStamp;
                                          //       String noBarCodePOSProductBarCode = timeStamp;
                                          //       String noBarCodePOSProductName = timeStamp;
                                          //       String noBarCodePOSProductCategory = 'NOCATEGORY';
                                          //       String noBarCodePOSProductBrand = 'NOBRAND';
                                          //       String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                                          //
                                          //       CartProduct cartProduct;
                                          //       {
                                          //         cartProductCount = cartProductCount + 1;
                                          //         cartItemQty = cartItemQty + 1;
                                          //         cartProduct = CartProduct(
                                          //             noBarCodePOSProductName,
                                          //             noBarCodePOSProductCode,
                                          //             noBarCodePOSProductBarCode,
                                          //             noBarCodePOSProductPrice,
                                          //             noBarCodePOSProductProductImageURL,
                                          //             1,
                                          //             int.parse(
                                          //                 DateFormat('yyyyMMddHHmmssSSS').format(
                                          //                     DateTime.now())),
                                          //             noBarCodePOSProductCategory,
                                          //             noBarCodePOSProductBrand
                                          //         );
                                          //         cartTotal =
                                          //             cartTotal + cartProduct.productPrice * 1;
                                          //         cartProductMap[noBarCodePOSProductCode] =
                                          //             cartProduct;
                                          //       }
                                          //       cartProducts.clear();
                                          //       for (int i = 0; i < cartProductMap.length; i++) {
                                          //         cartProducts.add(
                                          //             cartProductMap.values.elementAt(i));
                                          //       }
                                          //       cartProducts.sort((dynamic a, dynamic b) {
                                          //         return a.timeStamp.compareTo(b.timeStamp);
                                          //       });
                                          //       // Navigator.of(context).pop();
                                          //       playUpdateCartItemSound();
                                          //       setState(() {
                                          //         searchingBarCode = false;
                                          //         barCodeSearchResultsMap = {};
                                          //         barCodeSearchResults = [];
                                          //         productBarCodeInput = '';
                                          //         productBarCodeTextEditingController.clear();
                                          //         FocusScope.of(context).requestFocus(
                                          //             productBarcodeInputFocusNode);
                                          //
                                          //         if (cartProducts.length > 1) {
                                          //           highlightedCartProductListViewItemIndex = 0;
                                          //           scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                          //         }
                                          //
                                          //       });
                                          //     }
                                          //     else{
                                          //       // playRemoveFromCartSound();
                                          //       playUpdateCartItemSound();
                                          //       FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                                          //       if (cartProducts.length > 1) {
                                          //         highlightedCartProductListViewItemIndex = 0;
                                          //         scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                          //       }
                                          //     }
                                          //   }
                                          //   else
                                          //   {
                                          //     playUpdateCartItemSound();
                                          //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                                          //     if (cartProducts.length > 1) {
                                          //       highlightedCartProductListViewItemIndex = 0;
                                          //       scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                          //     }
                                          //   }
                                          // });
                                        }
                                      }
                                    }
                                  }
                              ))),
                      SizedBox(
                        height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3)),
                        child: RawKeyboardListener
                          (
                          focusNode: supplierListFocusNode,
                          onKey: _onEventKey,
                          child: ScrollablePositionedList.builder(
                              itemScrollController: supplierListItemScrollController,
                              itemPositionsListener: supplierListItemPositionsListener,
                              scrollOffsetController: supplierListScrollOffsetController,
                              reverse: false,
                              initialScrollIndex: 0,
                              scrollDirection: Axis.vertical,
                              itemCount: supplierSearchResults.length,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  focusColor: Colors.blue,
                                  hoverColor: Colors.blue,
                                  onTap: (){
                                    print('clicked item $index');
                                    highlightedSupplierListItemIndex = index;
                                    FocusScope.of(context).requestFocus(supplierListFocusNode);
                                    setState(() {

                                    });
                                  },
                                  onDoubleTap: (){
                                    print('clicked item $index');
                                    highlightedSupplierListItemIndex = index;
                                    paymentReceiver = supplierSearchResults[highlightedSupplierListItemIndex];
                                    print('Add GRN -> Select Supplier -> SelectGRNSupplier -> paymentReceiver :' + paymentReceiver);

                                    focusGRNStockInwardAmountButtonNode = true;
                                    focusGRNSupplierNameButtonNode = false;
                                    focusGRNStockInwardDateButtonNode = false;
                                    focusConfirmGRNDetailsButtonNode = false;

                                    grnStockInwardId = DateFormat(
                                        'ddMMMyyyy-HHmmss')
                                        .format(DateTime.now())
                                        .toString().toUpperCase();

                                    grnSupplierInvoiceId = grnStockInwardId;
                                    paymentId = DateFormat(
                                        'ddMMMyyyy-HHmmss')
                                        .format(DateTime.now())
                                        .toString().toUpperCase();

                                    Navigator.of(context).pop(null);
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute(
                                            builder: (BuildContext context) {
                                              return AddPayment();
                                            }));
                                  },
                                  child:
                                  SizedBox(
                                    height:appBar.preferredSize.height,
                                    child: Container(
                                      margin: const EdgeInsets.all(2.0),
                                      decoration: BoxDecoration(
                                          color: (highlightedSupplierListItemIndex == index && supplierListFocusNode.hasFocus)
                                              ? Colors.lightGreen:((highlightedSupplierListItemIndex == index && supplierListFocusNode.hasFocus)?Colors.blue:Colors.white),
                                          // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                          borderRadius:
                                          const BorderRadius.all(Radius.circular(5.0)),
                                          border: Border.all(color: Colors.blueGrey)),
                                      child: SizedBox(
                                        height: appBar.preferredSize.height,
                                        child: Row(
                                          children: <Widget>[
                                            Expanded(
                                              flex: 8,
                                              child: Column(children: <Widget>[
                                                Expanded(
                                                  flex: 2,
                                                  child: Center(
                                                    child: Text(
                                                  supplierSearchResults[index]
                                                          .toUpperCase(),
                                                      maxLines: 3,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),
                                                ),
                                              ]),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                        ),
                      ),
                    ]),
                  );
                },
              ),
            ),
          ));
    }
  }