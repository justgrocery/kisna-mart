import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/main.dart';
import 'package:intl/intl.dart';
// class Category {
//   const Category(this.categoryId, this.categoryName);    
//     final String categoryId;
//     final String categoryName;    
// }

class AddGRNStep1SelectSupplier extends StatefulWidget {
  const AddGRNStep1SelectSupplier({super.key});

  @override
  _AddGRNStep1SelectSupplierState createState() => _AddGRNStep1SelectSupplierState();
}

class _AddGRNStep1SelectSupplierState extends State<AddGRNStep1SelectSupplier> {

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
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('supplierNames')
      .once()
      .then((databaseEvent){
    if(databaseEvent.snapshot.value != null)
    {
      if(kDebugMode) {
        print(databaseEvent.snapshot.value);
      }
      Map<dynamic, dynamic> suppliersMap = databaseEvent.snapshot.value as Map<dynamic, dynamic>;
      print('AddGRNStep1SelectSupplier: suppliersMap Length:' + suppliersMap.length.toString());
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
      if(kDebugMode)
      {
        print(supplierSnapshotList);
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
    // suppliers = [];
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
    // if(retrievingSuppliers) {
    //   return
    //     Scaffold(
    //       appBar:
    //       AppBar(
    //         centerTitle: true,
    //         title: const Text(
    //             'SELECT SUPPLIER',
    //             style: TextStyle(
    //               fontFamily: 'Montserrat',
    //               fontWeight: FontWeight.bold,
    //             )
    //         ),
    //         actions: [
    //           IconButton(
    //             icon:Icon(Icons.add),
    //             onPressed:(){
    //               // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
    //               //     builder:(BuildContext context){
    //               //       return AddProductRequestName();
    //               //     }
    //               // )).then((returnedSupplierName){
    //               //   if(returnedSupplierName != null)
    //               //     {
    //               //       if(kDebugMode){
    //               //           print(returnedSupplierName);
    //               //         }
    //               //       newSupplierName = returnedSupplierName.toString();
    //               //     }
    //               // });
    //             },
    //           )
    //         ],
    //       ),
    //
    //       body:
    //       Container(
    //         color: Colors.white,
    //         child: Dialog(
    //           child: Row(
    //             mainAxisSize: MainAxisSize.min,
    //             children: const [
    //               Expanded(
    //                   flex: 2,
    //                   child: CircularProgressIndicator()
    //               ),
    //               SizedBox(width: 10.0),
    //               Expanded(
    //                   flex: 12,
    //                   child: Text("Retrieving Suppliers.....")
    //               ),
    //             ],
    //           ),
    //         ),
    //       ),
    //     );
    // }
    // else {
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
                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierNameButtonNode = true;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    grnStockInwardId = DateFormat(
                        'ddMMMyyyy-HHmmss')
                        .format(DateTime.now())
                        .toString().toUpperCase();

                    grnSupplierInvoiceId = grnStockInwardId;

                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context)
                            {
                              return const AddGRNStep1();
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
                grnSupplierName = supplierSearchResults[highlightedSupplierListItemIndex];
                print('Add GRN -> Select Supplier -> SelectGRNSupplier -> grnSupplierName :' + grnSupplierName);

                focusGRNSupplierInvoiceIdButtonNode = true;
                focusGRNSupplierInvoiceAmountButtonNode = false;
                focusGRNStockInwardAmountButtonNode = false;
                focusGRNSupplierNameButtonNode = false;
                focusGRNSupplierInvoiceDateButtonNode = false;
                focusGRNStockInwardDateButtonNode = false;
                focusConfirmGRNDetailsButtonNode = false;


                grnStockInwardId = DateFormat(
                    'ddMMMyyyy-HHmmss')
                    .format(DateTime.now())
                    .toString().toUpperCase();

                grnSupplierInvoiceId = grnStockInwardId;

                Navigator.of(context).pop(null);

                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return AddGRNStep1();
                }
                ));
                  return KeyEventResult.handled;
                }

              //   print('F6 -> processingCart ->' + processingCart.toString());
              //   print('F6 -> processingCartUpdate ->' + processingCartUpdate.toString());
              //   if(!processingCart && !processingCartUpdate)
              //   {
              //     if (cartProductListFocusNode.hasFocus) {
              //       // print(
              //       //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
              //       //         _scrollablePositionedListFocusNode.hasFocus
              //       //             .toString());
              //       // print('Highlighted Item Index:' +
              //       //     highlightedListViewItemIndex.toString());
              //       CartProduct _cartProduct = cartProducts[cartProducts.length -
              //           1 - highlightedCartProductListViewItemIndex];
              //       // print(_cartProduct);
              //       // print(_cartProduct.productName);
              //       selectedCartProductName = _cartProduct.productName;
              //       selectedCartProductImage = _cartProduct.productImageURL;
              //       selectedCartProductPrice =
              //           double.parse(_cartProduct.productPrice.toString());
              //       selectedCartProductQty =
              //           double.parse(_cartProduct.qtyInCart.toString());
              //
              //       playWarningSound();
              //       Navigator.of(context).push<dynamic>(
              //           MaterialPageRoute(
              //               builder: (BuildContext context) {
              //                 return RequestCartProductQty();
              //               })).then((returnedQty) {
              //         // print('Revised Qty:' + returnedQty.toString());
              //         if (double.parse(returnedQty.toString()) > 0) {
              //           double revisedQty = double.parse(returnedQty.toString());
              //           // print('Updating Product Details with Revised Qty');
              //           cartItemQty =
              //               cartItemQty - _cartProduct.qtyInCart + revisedQty;
              //           cartTotal = cartTotal -
              //               (_cartProduct.productPrice * _cartProduct.qtyInCart) +
              //               (_cartProduct.productPrice * revisedQty);
              //           _cartProduct.qtyInCart = revisedQty;
              //           _cartProduct.timeStamp = int.parse(
              //               DateFormat('yyyyMMddHHmmssSSS').format(
              //                   DateTime.now()));
              //
              //           cartProductMap[_cartProduct.productID
              //               .toString()] = _cartProduct;
              //           playUpdateCartItemSound();
              //         }
              //         else if (double.parse(returnedQty.toString()) == 0) {
              //           cartProductCount = cartProductCount - 1;
              //           cartItemQty = cartItemQty - _cartProduct.qtyInCart;
              //           cartTotal = cartTotal -
              //               (_cartProduct.productPrice * _cartProduct.qtyInCart);
              //           cartProductMap.remove(_cartProduct.productID.toString());
              //           // playRemoveFromCartSound();
              //           playUpdateCartItemSound();
              //         }
              //         cartProducts.clear();
              //         for (int i = 0; i <
              //             cartProductMap.length; i++) {
              //           cartProducts.add(
              //               cartProductMap.values.elementAt(i));
              //         }
              //         cartProducts.sort((dynamic a, dynamic b) {
              //           return a.timeStamp.compareTo(b.timeStamp);
              //         });
              //         // Navigator.of(context).pop();
              //
              //         setState(() {
              //           searchingBarCode = false;
              //           barCodeSearchResultsMap = {};
              //           barCodeSearchResults = [];
              //           productBarCodeInput = '';
              //           productBarCodeTextEditingController
              //               .clear();
              //           FocusScope.of(context).requestFocus(
              //               productBarcodeInputFocusNode);
              //
              //           highlightedCartProductListViewItemIndex = 0;
              //           if (cartProducts.length > 1) {
              //             scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              //           }
              //           // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
              //         });
              //       });
              //     }
              //   }
              //   // print('FocusScope -> Focus ->Enter:Handled');
              //
              //   return KeyEventResult.handled;
              // }
              return KeyEventResult.ignored;
            },
            child:
            Scaffold(
              appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  focusGRNSupplierInvoiceIdButtonNode = false;
                  focusGRNSupplierInvoiceAmountButtonNode = false;
                  focusGRNStockInwardAmountButtonNode = false;
                  focusGRNSupplierNameButtonNode = true;
                  focusGRNSupplierInvoiceDateButtonNode = false;
                  focusGRNStockInwardDateButtonNode = false;
                  focusConfirmGRNDetailsButtonNode = false;

                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context)
                          {
                            return const AddGRNStep1();
                          }));
                },
              ),
            ),
              body:
              Builder(
                builder: (context) {
                  return Column(children: [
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

                                    for (var supplier in suppliers) {
                                      if(kDebugMode) {
                                        print(supplier);
                                      }
                                      if (supplier.toLowerCase().contains(
                                          value.toLowerCase()))
                                        supplierSearchResults.add(supplier);
                                    }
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
                                  grnSupplierName = supplierSearchResults[highlightedSupplierListItemIndex];
                                  print('Add GRN -> Select Supplier -> SelectGRNSupplier -> grnSupplierName :' + grnSupplierName);

                                  focusGRNSupplierInvoiceIdButtonNode = true;
                                  focusGRNSupplierInvoiceAmountButtonNode = false;
                                  focusGRNStockInwardAmountButtonNode = false;
                                  focusGRNStockInwardProductCountButtonNode = false;
                                  focusGRNStockInwardItemQtyButtonNode = false;
                                  focusGRNSupplierNameButtonNode = false;
                                  focusGRNSupplierInvoiceDateButtonNode = false;
                                  focusGRNStockInwardDateButtonNode = false;
                                  focusConfirmGRNDetailsButtonNode = false;

                                  grnStockInwardId = DateFormat(
                                      'ddMMMyyyy-HHmmss')
                                      .format(DateTime.now())
                                      .toString().toUpperCase();

                                  grnSupplierInvoiceId = grnStockInwardId;

                                  Navigator.of(context).pop(null);
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                            return AddGRNStep1();
                                          }));

                                  // highlightedCartProductListViewItemIndex = index;
                                  // FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                  // CartProduct _cartProduct = cartProducts[cartProducts.length -
                                  //     1 - highlightedCartProductListViewItemIndex];
                                  // // print(_cartProduct);
                                  // // print(_cartProduct.productName);
                                  // selectedCartProductName = _cartProduct.productName;
                                  // selectedCartProductImage = _cartProduct.productImageURL;
                                  // selectedCartProductPrice =
                                  //     double.parse(_cartProduct.productPrice.toString());
                                  // selectedCartProductQty =
                                  //     double.parse(_cartProduct.qtyInCart.toString());
                                  //
                                  // playWarningSound();
                                  // Navigator.of(context).push<dynamic>(
                                  //     MaterialPageRoute(
                                  //         builder: (BuildContext context) {
                                  //           return RequestCartProductQty();
                                  //         })).then((returnedQty) {
                                  //   // print('Revised Qty:' + returnedQty.toString());
                                  //   if (double.parse(returnedQty.toString()) > 0) {
                                  //     double revisedQty = double.parse(returnedQty.toString());
                                  //     // print('Updating Product Details with Revised Qty');
                                  //     cartItemQty =
                                  //         cartItemQty - _cartProduct.qtyInCart + revisedQty;
                                  //     cartTotal = cartTotal -
                                  //         (_cartProduct.productPrice * _cartProduct.qtyInCart) +
                                  //         (_cartProduct.productPrice * revisedQty);
                                  //     _cartProduct.qtyInCart = revisedQty;
                                  //     _cartProduct.timeStamp = int.parse(
                                  //         DateFormat('yyyyMMddHHmmssSSS').format(
                                  //             DateTime.now()));
                                  //
                                  //     cartProductMap[_cartProduct.productID
                                  //         .toString()] = _cartProduct;
                                  //     playUpdateCartItemSound();
                                  //   }
                                  //   else if (double.parse(returnedQty.toString()) == 0) {
                                  //     cartProductCount = cartProductCount - 1;
                                  //     cartItemQty = cartItemQty - _cartProduct.qtyInCart;
                                  //     cartTotal = cartTotal -
                                  //         (_cartProduct.productPrice * _cartProduct.qtyInCart);
                                  //     cartProductMap.remove(_cartProduct.productID.toString());
                                  //     // playRemoveFromCartSound();
                                  //     playUpdateCartItemSound();
                                  //   }
                                  //   cartProducts.clear();
                                  //   for (int i = 0; i <
                                  //       cartProductMap.length; i++) {
                                  //     cartProducts.add(
                                  //         cartProductMap.values.elementAt(i));
                                  //   }
                                  //   cartProducts.sort((dynamic a, dynamic b) {
                                  //     return a.timeStamp.compareTo(b.timeStamp);
                                  //   });
                                  //   // Navigator.of(context).pop();
                                  //
                                  //   setState(() {
                                  //     searchingBarCode = false;
                                  //     barCodeSearchResultsMap = {};
                                  //     barCodeSearchResults = [];
                                  //     productBarCodeInput = '';
                                  //     productBarCodeTextEditingController
                                  //         .clear();
                                  //     FocusScope.of(context).requestFocus(
                                  //         productBarcodeInputFocusNode);
                                  //
                                  //     highlightedCartProductListViewItemIndex = 0;
                                  //     if (cartProducts.length > 1) {
                                  //       scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                  //     }
                                  //     // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                  //   });
                                  // });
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
                  ]);
                },
              ),
            ),
          ));
      // return
      //   Scaffold(appBar:
      //   AppBar(
      //     title: const Text(
      //         'SUPPLIERS',
      //         style: TextStyle(
      //           fontFamily: 'Montserrat',
      //           fontWeight: FontWeight.bold,
      //         )
      //     ),
      //     actions: [
      //       IconButton(
      //         icon:const Icon(Icons.add),
      //         onPressed:(){
      //           // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
      //           //     builder:(BuildContext context){
      //           //       return const AddProductRequestName();
      //           //     }
      //           // )).then((returnedSupplierName){
      //           //   if(returnedSupplierName != null)
      //           //   {
      //           //     if(kDebugMode){
      //           //       print(returnedSupplierName);
      //           //     }
      //           //     newSupplierName = returnedSupplierName.toString();
      //           //     suppliers.add(newSupplierName);
      //           //     supplierSnapshotList.add({
      //           //       'name': newSupplierName
      //           //     }
      //           //     );
      //           //     supplierSearchResults = suppliers;
      //           //     if(kDebugMode)
      //           //       {
      //           //         print(supplierSearchResults);
      //           //         print(supplierSnapshotList);
      //           //         print(suppliers);
      //           //       }
      //           //     FirebaseDatabase
      //           //         .instance
      //           //         .ref('stores/KIRANAWALA_STORE_11/suppliers').set(supplierSnapshotList);
      //           //     setState(() {
      //           //
      //           //     });
      //           //   }
      //           // });
      //         },
      //       )
      //     ],
      //   ),
      //       body: Column(
      //           children: <Widget>[
      //
      //             Expanded(
      //               flex: 2,
      //               child: TextField(
      //                 autofocus: false,
      //                 decoration: const InputDecoration(
      //                     hintText: 'Search Supplier...',
      //                     hintStyle: TextStyle(
      //                         fontFamily: 'Montserrat',
      //                         fontWeight: FontWeight.bold,
      //                         color: Colors.black
      //                     )
      //                 ),
      //                 onChanged: (value) {
      //                   if (kDebugMode) {
      //                     print(value);
      //                   }
      //                   if (value.isNotEmpty) {
      //                     supplierSearchResults = [];
      //                     for (var supplier in suppliers) {
      //                       if (supplier.toLowerCase().contains(
      //                           value.trim().toLowerCase())) {
      //                         supplierSearchResults.add(supplier);
      //                       }
      //                     }
      //                   }
      //                   else
      //                     {
      //                       supplierSearchResults = [];
      //                     }
      //                   setState(() {
      //
      //                   });
      //                 },
      //               ),
      //             ),
      //             Expanded(
      //               flex: 20,
      //               child: ListView.builder(
      //                 itemCount: supplierSearchResults.length,
      //                 itemBuilder: (BuildContext context, int index) {
      //                   return Padding(
      //                     padding: const EdgeInsets.all(2.0),
      //                     child: ElevatedButton(
      //                       // color:Colors.blue,
      //                       child: Text(
      //                         supplierSearchResults[index],
      //                         style: const TextStyle(
      //                             color: Colors.blueGrey,
      //                             fontWeight: FontWeight.bold,
      //                             fontFamily: 'Montserrat',
      //                         ),
      //                       ),
      //                       onPressed: () {
      //                         // selectedCategoryName =
      //                         // categorySearchResults[index];
      //                         Navigator.of(context).pop(supplierSearchResults[index]);
      //                       },
      //                     ),
      //                   );
      //                 },
      //               ),
      //             )
      //           ]
      //         //  DropdownButton(
      //         //     hint: Text('Select Brand'), // Not necessary for Option 1
      //         //     value: selectedBrand,
      //         //     onChanged: (newValue) {
      //         //       setState(() {
      //         //         selectedBrand = newValue;
      //         //       });
      //         //     },
      //         //     underline: Container(
      //         //             height: 2,
      //         //             color: Colors.deepPurpleAccent,
      //         //           ),
      //         //     items: brands.map((Brand brand) {
      //         //       return DropdownMenuItem(
      //         //         child: new Text(brand.brandName),
      //         //         value: brand,
      //         //       );
      //         //     }).toList(),
      //         //   ),
      //       )
      //   );
    // }
    }
  }