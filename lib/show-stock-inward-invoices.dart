import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-supplier.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-stock-inward-invoice-details.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'main.dart';
import 'package:intl/intl.dart';
  
  // class Category {
//   const Category(this.categoryId, this.categoryName);    
//     final String categoryId;
//     final String categoryName;    
// }

class ShowStockInwardInvoices extends StatefulWidget {
  const ShowStockInwardInvoices({super.key});

  @override
  _ShowStockInwardInvoicesState createState() => _ShowStockInwardInvoicesState();
}

class _ShowStockInwardInvoicesState extends State<ShowStockInwardInvoices> {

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

void retrieveSuppliers()
{
  FirebaseDatabase
      .instance
      .ref('supplierNames')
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
          print(value['name']);
        }
        suppliers.add(value['name']);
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


void retrieveSupplierInvoiceIds()
{

  stockInwardDateFilterReset = true;
  supplierInvoiceDateFilterReset = true;
  supplierNameFilterReset = true;
  stockInwardDate = 'N/A';
  supplierInvoiceDate = 'N/A';
  supplierName = 'N/A';

  stockInwardInvoiceCount = 0;
  stockInwardAmount = 0.0;

  stockInwardInvoiceDetailsSearchResultsList = [];
  stockInwardInvoiceDetailsList = [];
  stockInwardInvoiceDetailsMap = {};
  stockInwardInvoiceDetailsSearchResultsMap = {};

  DatabaseReference ref = FirebaseDatabase.instance.ref(
      'invoiceIds');

// Get the Stream
  Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
  stream.listen((DatabaseEvent databaseEvent) {
    if(databaseEvent != null && databaseEvent.snapshot.value != null)
    {
      Map<dynamic,dynamic> snapshotMap = databaseEvent.snapshot.value as Map;
      print(snapshotMap);
      // print(snapshotMap.length);
      // print(snapshotMap.values);
      // snapshotMap.values.forEach((element) {
      //   print(element);
      // });

      snapshotMap.forEach((key, value) {
        // print(key);
        // print(value);
        if(value['supplierName'] != null &&
            value['stockInwardDate'] != null &&
            value['stockInwardDate'].length == 11 &&
            value['stockInwardGRNId'] != null &&
            value['stockInwardItemQty'] != null &&
            value['supplierInvoiceAmount'] != null &&
            value['stockInwardProductCount'] != null &&
            value['stockInwardAmount'] != null &&
            value['supplierInvoiceDate'] != null &&
            value['microSecondsSinceEpoch'] != null &&
            value['supplierInvoiceId'] != null) {
          // print('Supplier Name from GRN :' + value['supplierName']);
          // print('Stock Inward Date from GRN :' + value['stockInwardDate']);
          // print('Stock Inward Invoice Id from GRN :' + value['stockInwardGRNId']);
          // print('Supplier Invoice Id from GRN :' + value['supplierInvoiceId']);


          stockInwardInvoiceDetailsMap[value['stockInwardGRNId']] = value;
          stockInwardAmount = stockInwardAmount + value['stockInwardAmount'];
          stockInwardInvoiceCount = stockInwardInvoiceCount + 1;

          // if (value['supplierName'] == selectedSupplier && value['stockInwardDate'] == stockInwardDate) {
          //   print(value['supplierName'] + ':' + value['supplierInvoiceId']);
          //   supplierInvoiceIds.add(value['supplierInvoiceId']);
          // }
        }
        // supplierInvoiceIdSnapshotList.add(value['supplierInvoiceId']);

      });

      print('Stock Inward Invoice Details Map Length:');
      print(stockInwardInvoiceDetailsMap.length);

      stockInwardInvoiceDetailsSearchResultsMap = stockInwardInvoiceDetailsMap;
      stockInwardInvoiceDetailsMap.forEach((key, value) {
        String _paymentStatus = 'N/A';
        String _paymentRemarks = 'N/A';
        String _stockInwardRemarks = 'N/A';
        String _paymentMode = 'N/A';
        String _paymentDate = 'N/A';

        if(value['grnPaymentStatus'] != null)
        {
          _paymentStatus = value['grnPaymentStatus'];
        }

        if(value['grnPaymentMode'] != null)
        {
          _paymentMode = value['grnPaymentMode'];
        }
        if(value['grnPaymentRemarks'] != null)
        {
          _paymentRemarks = value['grnPaymentRemarks'];
        }
        if(value['grnStockInwardRemarks'] != null)
        {
          _stockInwardRemarks = value['grnStockInwardRemarks'];
        }
        if(value['grnPaymentDate'] != null)
        {
          _paymentDate = value['grnPaymentDate'];
        }

        dynamic _stockInwardInvoiceDetails = {
          'supplierName' : value['supplierName'],
          'stockInwardDate' : value['stockInwardDate'],
          'stockInwardGRNId' : value['stockInwardGRNId'],
          'stockInwardItemQty': value['stockInwardItemQty'],
          'supplierInvoiceAmount': value['supplierInvoiceAmount'],
          'stockInwardProductCount':value['stockInwardProductCount'],
          'stockInwardAmount': value['stockInwardAmount'],
          'supplierInvoiceDate':value['supplierInvoiceDate'],
          'microSecondsSinceEpoch':value['microSecondsSinceEpoch'],
          'supplierInvoiceId': value['supplierInvoiceId'],
          'grnStockInwardRemarks':_stockInwardRemarks,
          'grnPaymentStatus':_paymentStatus,
          'grnPaymentMode':_paymentMode,
          'grnPaymentDate':_paymentDate,
          'grnPaymentRemarks':_paymentRemarks,
        };
        stockInwardInvoiceDetailsList.add(_stockInwardInvoiceDetails);
        stockInwardInvoiceDetailsSearchResultsList.add(_stockInwardInvoiceDetails);
      });

      stockInwardInvoiceDetailsSearchResultsList.sort((dynamic a, dynamic b){
        return (b['stockInwardDate'].substring(7,11) + monthStringToNum[b['stockInwardDate'].substring(3,6)] + b['stockInwardDate'].substring(0,2)).compareTo(a['stockInwardDate'].substring(7,11) + monthStringToNum[a['stockInwardDate'].substring(3,6)] + a['stockInwardDate'].substring(0,2));
      });

     setState(() {

     });
    }
    // supplierInvoiceIdSearchResults = supplierInvoiceIds;
    // setState(() {
    //
    // });
    // if(kDebugMode)
    // {
    //   print(stockInwardInvoiceDetailsSearchResultsList);
    // }

    retrievingSupplierInvoiceIds = false;
    // FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);

  });
}

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    super.initState();
    stockInwardDateFilterReset = true;
    supplierInvoiceDateFilterReset = true;
    supplierNameFilterReset = true;
    stockInwardDate = 'N/A';
    supplierInvoiceDate = 'N/A';
    supplierName = 'N/A';

    stockInwardInvoiceDetailsSearchResultsList = [];
    stockInwardInvoiceDetailsList = [];
    stockInwardInvoiceDetailsMap = {};
    stockInwardInvoiceDetailsSearchResultsMap = {};

    retrieveSupplierInvoiceIds();
    // retrieveSuppliers();
    // getProductCategories();
    // suppliers = [];
    // supplierSnapshotList = [];
    // retrievingSuppliers = true;
    // retrieveSuppliers();


    // WidgetsBinding.instance?.addPostFrameCallback((_) {
    //   // do something
    //   // print("Build Completed");
    //   FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);
    // });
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
          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            builder:(BuildContext context){
              return HomePageListViewSearch();
            }
          ));
        },
      ),


      actions:[
        IconButton(
          icon: const Icon(Icons.add_home_work_outlined),
          onPressed: () {
            stockInwardDateFilterReset = true;
            supplierInvoiceDateFilterReset = true;
            supplierNameFilterReset = true;
            stockInwardDate = 'N/A';
            supplierInvoiceDate = 'N/A';
            supplierName = 'N/A';
            // ADD NEW SUPPLIER
          },
        ),
        IconButton(
        icon: const Icon(Icons.refresh_outlined),
        onPressed: () {
          stockInwardDateFilterReset = true;
          supplierInvoiceDateFilterReset = true;
          supplierNameFilterReset = true;
          stockInwardDate = 'N/A';
          supplierInvoiceDate = 'N/A';
          supplierName = 'N/A';
          retrieveSupplierInvoiceIds();
        },
        )
      ],
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
        stockInwardInvoiceCount.toString() + '@' + stockInwardAmount.toStringAsFixed(0),
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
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
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                print('FocusScope -> Focus ->Escape:Handled');

                if (supplierSearchTextInputFocusNode.hasFocus) {
                  // if(supplierSearchTextEditingController.text.length == 0 )
                  // {
                  //   Navigator.of(context).pop(null);
                  // }
                  // else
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
                    selectedSupplierToShowStockInwards = supplierSearchResults[highlightedSupplierListItemIndex];
                    Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                      return StockInwardForSupplier();
                    }));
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
              drawer: Drawer(
                child: ListView(
                  // Important: Remove any padding from the ListView.
                  padding: EdgeInsets.zero,
                  children: [
                    // const DrawerHeader(
                    //   decoration: BoxDecoration(
                    //     color: Colors.blue,
                    //   ),
                    //   child: Text('Drawer Header'),
                    // ),

                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ADD NEW GRN'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ShowStockInwardInvoices();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ADD NEW SUPPLIER'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ShowStockInwardInvoices();
                                }
                            )
                        );
                      },
                    ),
                    // ListTile(
                    //   leading: const Icon(
                    //     Icons.train,
                    //   ),
                    //   title: const Text('PRODUCT STOCK INWARD HISTORY'),
                    //   onTap: () {
                    //     // Navigator.pop(context);
                    //     // Navigator.of(context).push<dynamic>(
                    //     //     MaterialPageRoute<dynamic>(
                    //     //         builder:(BuildContext context){
                    //     //           return const ProductStockInwardHistory();
                    //     //         }
                    //     //     )
                    //     // );
                    //   },
                    // ),
                  ],
                ),
              ),
              appBar: AppBar(
                automaticallyImplyLeading: false,
                leading:IconButton(
                  icon: const Icon(Icons.keyboard_backspace_rounded),
                  onPressed: () {
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                        builder:(BuildContext context){
                          return HomePageListViewSearch();
                        }
                    ));
                  },
                ),


                actions:[
                  IconButton(
                    icon: const Icon(Icons.add_home_work_outlined),
                    onPressed: () {
                      stockInwardDateFilterReset = true;
                      supplierInvoiceDateFilterReset = true;
                      supplierNameFilterReset = true;
                      stockInwardDate = 'N/A';
                      supplierInvoiceDate = 'N/A';
                      supplierName = 'N/A';
                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return AddGRNStep1();
                          }
                        )
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_road_sharp),
                    onPressed: () {
                      stockInwardDateFilterReset = true;
                      supplierInvoiceDateFilterReset = true;
                      supplierNameFilterReset = true;
                      stockInwardDate = 'N/A';
                      supplierInvoiceDate = 'N/A';
                      supplierName = 'N/A';
                      retrieveSupplierInvoiceIds();
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh_outlined),
                    onPressed: () {
                      stockInwardDateFilterReset = true;
                      supplierInvoiceDateFilterReset = true;
                      supplierNameFilterReset = true;
                      stockInwardDate = 'N/A';
                      supplierInvoiceDate = 'N/A';
                      supplierName = 'N/A';
                      retrieveSupplierInvoiceIds();
                    },
                  )
                ],
                centerTitle: true,
                title: Container(
                  margin: const EdgeInsets.all(2.0),
                  child: Text(
                    stockInwardInvoiceCount.toString() + '@\u20B9' + stockInwardAmount.toStringAsFixed(0) + '/-',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0
                    ),
                  ),
                ),
              ),
              body: Column(children: [
                  //   SizedBox(
                  //     height:appBar.preferredSize.height,
                  //     width: MediaQuery.of(context).size.width,
                  //
                  //     child:
                  //     Row(
                  //     children: [
                  //       Expanded(
                  //           flex:4,
                  //           child:Text('INWARD DATE')
                  //       ),
                  //       Expanded(
                  //         flex:8,
                  //         child:
                  //       RawKeyboardListener(
                  //         focusNode:stockInwardDateButtonFocusNode,
                  //         onKey: null,
                  //         child: Padding(
                  //           padding: const EdgeInsets.all(8.0),
                  //           child: Container(
                  //             key:_stockInwardDateContainerKey,
                  //             decoration: BoxDecoration(
                  //               shape: BoxShape.rectangle,
                  //               color: (stockInwardDateButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //               border: Border.all(color:(stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  //             ),
                  //             child: ElevatedButton(
                  //                 style: ButtonStyle(
                  //                     shape: MaterialStateProperty.all(
                  //                       RoundedRectangleBorder(
                  //                         // Change your radius here
                  //                         borderRadius: BorderRadius.circular(0),
                  //                       ),),
                  //                     backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //                 ),
                  //                 onPressed: () {
                  //                   stockInwardDateFilterReset = false;
                  //                   // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                  //                   Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //                     return RequestDateObject();
                  //                   })).then((dateObject){
                  //                     print('SingleProductStockInward->RequestDate (Stock Inward Date) ->Returned Date Object:');
                  //                     print(dateObject);
                  //                     stockInwardDate = dateObject['day'].toString() + '-' + monthNumtoString[dateObject['month']].toString() + '-' + dateObject['year'].toString();
                  //                     print('SingleProductStockInward->RequestDate->stockInwardDate:' + stockInwardDate.toString());
                  //
                  //                     stockInwardInvoiceDetailsSearchResultsList = [];
                  //                     stockInwardInvoiceDetailsSearchResultsMap = {};
                  //                     stockInwardInvoiceDetailsList.forEach((element) {
                  //                       if(supplierInvoiceDateFilterReset && supplierNameFilterReset)
                  //                       {
                  //                         if(stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate)
                  //                         {
                  //                           print('Adding to Search Results');
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                         }
                  //                       }
                  //                       else if(supplierInvoiceDateFilterReset && !supplierNameFilterReset)
                  //                       {
                  //                         if(
                  //                             stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate &&
                  //                             supplierName != 'N/A' && element['supplierName'] == supplierName)
                  //                         {
                  //                           print('Adding to Search Results');
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                         }
                  //                       }
                  //                       else if(!supplierInvoiceDateFilterReset && !supplierNameFilterReset)
                  //                       {
                  //                         if(
                  //                         supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                             supplierName != 'N/A' && element['supplierName'] == supplierName &&
                  //                             stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate
                  //                         )
                  //                         {
                  //                           print('Adding to Search Results');
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                         }
                  //                       }
                  //                       else if(!supplierInvoiceDateFilterReset && supplierNameFilterReset)
                  //                       {
                  //                         if(
                  //                         supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                             stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate)
                  //                         {
                  //                           print('Adding to Search Results');
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                         }
                  //                       }
                  //                     });
                  //
                  //                     setState(() {
                  //
                  //                     });
                  //                   });
                  //                   //     showDatePickerDialog(
                  //                   //     context: context,
                  //                   //     minDate: DateTime(2024, 06, 01),
                  //                   //     maxDate: DateTime.now(),
                  //                   //     ).then((value){
                  //                   //     print(value);
                  //                   //     DateTime? selectedDate = value;
                  //                   //     print(selectedDate.toString());
                  //                   //
                  //                   //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                  //                   //     print('SingleProductStockInward -> stockInwardDate ->');
                  //                   //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                  //                   //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                  //                   //     if (kDebugMode) {
                  //                   //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                  //                   //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                  //                   //     }
                  //                   //     setState(() {});
                  //                   // });
                  //                 },
                  //                 child: Text(stockInwardDate.toString(),
                  //                     textAlign: TextAlign.left,
                  //                     style: const TextStyle(
                  //                         color:Colors.white,
                  //                         fontWeight: FontWeight.bold))),
                  //           ),
                  //         ),
                  //       ),
                  //       ),
                  //       Expanded(
                  //         flex:2,
                  //       child:
                  //       RawKeyboardListener(
                  //         focusNode:clearStockInwardDateButtonFocusNode,
                  //         onKey: null,
                  //         child: Padding(
                  //           padding: const EdgeInsets.all(8.0),
                  //           child: Container(
                  //             key:_clearStockInwardDateContainerKey,
                  //             decoration: BoxDecoration(
                  //               shape: BoxShape.rectangle,
                  //               color: (stockInwardDateButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //               border: Border.all(color:(stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  //             ),
                  //             child: ElevatedButton(
                  //                 style: ButtonStyle(
                  //                 backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue),
                  //                   shape: MaterialStateProperty.all(
                  //                     RoundedRectangleBorder(
                  //                       // Change your radius here
                  //                       borderRadius: BorderRadius.circular(0),
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 // style: ButtonStyle(
                  //                 //     backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //                 // ),
                  //                 onPressed: () {
                  //                   print('Stock Inward Date is being removed from Search Filters List');
                  //                   stockInwardDateFilterReset = true;
                  //                   stockInwardDate = 'N/A';
                  //
                  //                   stockInwardInvoiceDetailsSearchResultsMap = stockInwardInvoiceDetailsMap;
                  //                   stockInwardInvoiceDetailsMap.forEach((key, value) {
                  //                     stockInwardInvoiceDetailsSearchResultsList.add(value);
                  //                   });
                  //
                  //                   setState(() {
                  //
                  //                   });
                  //                   // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                  //                   // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //                   //   return RequestDateObject();
                  //                   // })).then((dateObject){
                  //                   //   print('SingleProductStockInward->RequestDate (Stock Inward Date) ->Returned Date Object:');
                  //                   //   print(dateObject);
                  //                   //   stockInwardDate = dateObject['day'].toString() + '-' + months[dateObject['month']].toString() + '-' + dateObject['year'].toString();
                  //                   //   print('SingleProductStockInward->RequestDate->stockInwardDate:' + stockInwardDate.toString());
                  //                   //   setState(() {
                  //                   //
                  //                   //   });
                  //                   // });
                  //                   //     showDatePickerDialog(
                  //                   //     context: context,
                  //                   //     minDate: DateTime(2024, 06, 01),
                  //                   //     maxDate: DateTime.now(),
                  //                   //     ).then((value){
                  //                   //     print(value);
                  //                   //     DateTime? selectedDate = value;
                  //                   //     print(selectedDate.toString());
                  //                   //
                  //                   //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                  //                   //     print('SingleProductStockInward -> stockInwardDate ->');
                  //                   //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                  //                   //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                  //                   //     if (kDebugMode) {
                  //                   //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                  //                   //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                  //                   //     }
                  //                   //     setState(() {});
                  //                   // });
                  //                 },
                  //                 child:
                  //                 Icon(Icons.clear)
                  //
                  //                 // Text('CLEAR',
                  //                 //     textAlign: TextAlign.left,
                  //                 //     style: const TextStyle(
                  //                 //         color:Colors.white,
                  //                 //         fontWeight: FontWeight.bold)
                  //                 // )
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       )
                  //     ],
                  //     )    ,
                  //
                  //   ),
                  //   SizedBox(
                  //     width: MediaQuery.of(context).size.width,
                  //     height:appBar.preferredSize.height,
                  //       child:Row(
                  // children: [
                  //   Expanded(
                  //       flex:4,
                  //       child:Text('INVOICE DATE')
                  //   ),
                  //      Expanded(
                  //        flex:8,
                  //        child: RawKeyboardListener(
                  //     focusNode:supplierInvoiceDateButtonFocusNode,
                  //     onKey: null,
                  //     child: Padding(
                  //         padding: const EdgeInsets.all(8.0),
                  //         child: Container(
                  //           key:_supplierInvoiceDateContainerKey,
                  //           decoration: BoxDecoration(
                  //             shape: BoxShape.rectangle,
                  //             color: (supplierInvoiceDateButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //             border: Border.all(color:(supplierInvoiceDateButtonFocusNode.hasFocus)?Colors.green:Colors.blue),
                  //           ),
                  //           child: ElevatedButton(
                  //
                  //               style: ButtonStyle(
                  //                   shape: MaterialStateProperty.all(
                  //                       RoundedRectangleBorder(
                  //                         // Change your radius here
                  //                         borderRadius: BorderRadius.circular(0),
                  //                       ),),
                  //                   backgroundColor: (supplierInvoiceDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //               ),
                  //               onPressed: () {
                  //                 // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                  //                 supplierInvoiceDateFilterReset = false;
                  //                 Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //                   return RequestDateObject();
                  //                 })).then((dateObject){
                  //                   print('SingleProductStockInward->RequestDate (Supplier Invoice Date)->Returned Date Object:');
                  //                   print(dateObject);
                  //                   supplierInvoiceDate = dateObject['day'].toString() + '-' + monthNumtoString[dateObject['month']].toString() + '-' + dateObject['year'].toString();
                  //                   print('SingleProductStockInward->RequestDate->supplierInvoiceDate:' + supplierInvoiceDate.toString());
                  //
                  //                   stockInwardInvoiceDetailsSearchResultsList = [];
                  //                   stockInwardInvoiceDetailsSearchResultsMap = {};
                  //                   stockInwardInvoiceDetailsList.forEach((element) {
                  //                   if(stockInwardDateFilterReset && supplierNameFilterReset)
                  //                     {
                  //                         if(element['supplierInvoiceDate'] == supplierInvoiceDate)
                  //                         {
                  //                           print('Adding to Search Results');
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                         }
                  //                     }
                  //                   else if(stockInwardDateFilterReset && !supplierNameFilterReset)
                  //                     {
                  //                       if(
                  //
                  //                         element['supplierInvoiceDate'] == supplierInvoiceDate && supplierName != '' && element['supplierName'] == supplierName)
                  //                       {
                  //                         print('Adding to Search Results');
                  //                         stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                       }
                  //                     }
                  //                   else if(!stockInwardDateFilterReset && !supplierNameFilterReset)
                  //                     {
                  //                       if(
                  //                          supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                              supplierName != 'N/A' && element['supplierName'] == supplierName &&
                  //                          stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate
                  //                       )
                  //                       {
                  //                         print('Adding to Search Results');
                  //                         stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                       }
                  //                     }
                  //                   else if(!stockInwardDateFilterReset && supplierNameFilterReset)
                  //                     {
                  //                       if(
                  //                         supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                           stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate)
                  //                           {
                  //                             print('Adding to Search Results');
                  //                             stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                           }
                  //                     }
                  //                   });
                  //
                  //
                  //                   setState(() {
                  //
                  //                   });
                  //                 });
                  //                 //     showDatePickerDialog(
                  //                 //     context: context,
                  //                 //     minDate: DateTime(2024, 06, 01),
                  //                 //     maxDate: DateTime.now(),
                  //                 //     ).then((value){
                  //                 //     print(value);
                  //                 //     DateTime? selectedDate = value;
                  //                 //     print(selectedDate.toString());
                  //                 //
                  //                 //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                  //                 //     print('SingleProductStockInward -> stockInwardDate ->');
                  //                 //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                  //                 //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                  //                 //     if (kDebugMode) {
                  //                 //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                  //                 //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                  //                 //     }
                  //                 //     setState(() {});
                  //                 // });
                  //               },
                  //               child: Text(supplierInvoiceDate.toString(),
                  //                   textAlign: TextAlign.left,
                  //                   style: const TextStyle(
                  //                       color:Colors.white,
                  //                       fontWeight: FontWeight.bold))),
                  //         ),
                  //     ),
                  //   ),
                  //      ),
                  //   Expanded(
                  //     flex:2,
                  //     child:
                  //     RawKeyboardListener(
                  //       focusNode:clearSupplierInvoiceDateButtonFocusNode,
                  //       onKey: null,
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(8.0),
                  //         child: Container(
                  //           key:_clearSupplierInvoiceDateContainerKey,
                  //           decoration: BoxDecoration(
                  //             shape: BoxShape.rectangle,
                  //             color: (clearSupplierInvoiceDateButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //             border: Border.all(color:(clearSupplierInvoiceDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  //           ),
                  //           child: ElevatedButton(
                  //               style: ButtonStyle(
                  //                 backgroundColor: (clearSupplierInvoiceDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue),
                  //                 shape: MaterialStateProperty.all(
                  //                   RoundedRectangleBorder(
                  //                     // Change your radius here
                  //                     borderRadius: BorderRadius.circular(0),
                  //                   ),
                  //                 ),
                  //               ),
                  //               // style: ButtonStyle(
                  //               //     backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //               // ),
                  //               onPressed: () {
                  //                 print('Supplier Invoice Date is being removed from Search Filters List');
                  //                 supplierInvoiceDateFilterReset = true;
                  //                 supplierInvoiceDate = 'N/A';
                  //
                  //                 stockInwardInvoiceDetailsSearchResultsMap = stockInwardInvoiceDetailsMap;
                  //                 stockInwardInvoiceDetailsMap.forEach((key, value) {
                  //                   stockInwardInvoiceDetailsSearchResultsList.add(value);
                  //                 });
                  //                 setState(() {
                  //
                  //                 });
                  //
                  //                 // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                  //                 // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //                 //   return RequestDateObject();
                  //                 // })).then((dateObject){
                  //                 //   print('SingleProductStockInward->RequestDate (Stock Inward Date) ->Returned Date Object:');
                  //                 //   print(dateObject);
                  //                 //   stockInwardDate = dateObject['day'].toString() + '-' + months[dateObject['month']].toString() + '-' + dateObject['year'].toString();
                  //                 //   print('SingleProductStockInward->RequestDate->stockInwardDate:' + stockInwardDate.toString());
                  //                 //   setState(() {
                  //                 //
                  //                 //   });
                  //                 // });
                  //                 //     showDatePickerDialog(
                  //                 //     context: context,
                  //                 //     minDate: DateTime(2024, 06, 01),
                  //                 //     maxDate: DateTime.now(),
                  //                 //     ).then((value){
                  //                 //     print(value);
                  //                 //     DateTime? selectedDate = value;
                  //                 //     print(selectedDate.toString());
                  //                 //
                  //                 //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                  //                 //     print('SingleProductStockInward -> stockInwardDate ->');
                  //                 //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                  //                 //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                  //                 //     if (kDebugMode) {
                  //                 //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                  //                 //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                  //                 //     }
                  //                 //     setState(() {});
                  //                 // });
                  //               },
                  //               child:
                  //               Icon(Icons.clear)
                  //
                  //             // Text('CLEAR',
                  //             //     textAlign: TextAlign.left,
                  //             //     style: const TextStyle(
                  //             //         color:Colors.white,
                  //             //         fontWeight: FontWeight.bold)
                  //             // )
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   )
                  // ],
                  // )
                  //
                  //   ),
                  //   SizedBox(
                  //     width: MediaQuery.of(context).size.width,
                  //     height:appBar.preferredSize.height,
                  //       child:
                  //         Row(
                  //   children:[
                  //     Expanded(
                  //         flex:4,
                  //     child:Text('SUPPLIER')
                  //   ),
                  //           Expanded(
                  //             flex:8,
                  //             child:RawKeyboardListener(
                  //               focusNode:supplierButtonFocusNode,
                  //               onKey: null,
                  //               child: Padding(
                  //                 padding: const EdgeInsets.all(8.0),
                  //                 child: Container(
                  //                   decoration: BoxDecoration(
                  //                     shape: BoxShape.rectangle,
                  //                     color: (supplierButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //                     border: Border.all(color:(supplierButtonFocusNode.hasFocus)?Colors.green:Colors.blue),
                  //                   ),
                  //                   key:_supplierContainerKey,
                  //                   child: ElevatedButton(
                  //                               style: ButtonStyle(
                  //                                   shape: MaterialStateProperty.all(
                  //                                     RoundedRectangleBorder(
                  //                                       // Change your radius here
                  //                                       borderRadius: BorderRadius.circular(0),
                  //                                     ),
                  //                                   ),
                  //                                   backgroundColor: (supplierButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //
                  //                               ),
                  //                               onPressed: () {
                  //                                 supplierNameFilterReset = false;
                  //                                 Navigator.of(context).push<dynamic>(
                  //                                     MaterialPageRoute<dynamic>(
                  //                                         builder: (BuildContext context) {
                  //                                           return const SelectSupplier();
                  //                                         })).then((dynamic returnedSupplier) {
                  //                                   if (returnedSupplier != null) {
                  //                                     supplierName =
                  //                                         returnedSupplier.toString();
                  //                                     if (kDebugMode) {
                  //                                       print(
                  //                                           'Selected Supplier:$supplierName');
                  //                                     }
                  //
                  //                                     stockInwardInvoiceDetailsSearchResultsList = [];
                  //                                     stockInwardInvoiceDetailsSearchResultsMap = {};
                  //                                     stockInwardInvoiceDetailsList.forEach((element) {
                  //                                       if(stockInwardDateFilterReset && supplierInvoiceDateFilterReset)
                  //                                       {
                  //                                         if(supplierName != '' && element['supplierName'] == supplierName)
                  //                                         {
                  //                                           print('Adding to Search Results');
                  //                                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                                         }
                  //                                       }
                  //                                       else if(stockInwardDateFilterReset && !supplierInvoiceDateFilterReset)
                  //                                       {
                  //                                         if(
                  //                                             supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                                             supplierName != '' && element['supplierName'] == supplierName)
                  //                                         {
                  //                                           print('Adding to Search Results');
                  //                                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                                         }
                  //                                       }
                  //                                       else if(!stockInwardDateFilterReset && !supplierInvoiceDateFilterReset)
                  //                                       {
                  //                                         if(
                  //                                         supplierInvoiceDate != 'N/A' && element['supplierInvoiceDate'] == supplierInvoiceDate &&
                  //                                             supplierName != 'N/A' && element['supplierName'] == supplierName &&
                  //                                             stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate
                  //                                         )
                  //                                         {
                  //                                           print('Adding to Search Results');
                  //                                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                                         }
                  //                                       }
                  //                                       else if(!stockInwardDateFilterReset && supplierInvoiceDateFilterReset)
                  //                                       {
                  //                                         if(
                  //                                         stockInwardDate != 'N/A' && element['stockInwardDate'] == stockInwardDate &&
                  //                                             supplierName != 'N/A' && element['supplierName'] == supplierName)
                  //                                         {
                  //                                           print('Adding to Search Results');
                  //                                           stockInwardInvoiceDetailsSearchResultsList.add(element);
                  //                                         }
                  //                                       }
                  //                                     });
                  //
                  //                                     setState(() {});
                  //                                   }
                  //                                   // FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                  //                                 });
                  //                               },
                  //                               child: Text(supplierName.toString(),
                  //                                   textAlign: TextAlign.left,
                  //                                   style: const TextStyle(
                  //                                       color:Colors.white,
                  //                                       fontWeight: FontWeight.bold))))))),
                  //
                  //
                  //           Expanded(
                  //             flex:2,
                  //             child:
                  //             RawKeyboardListener(
                  //               focusNode:clearSupplierButtonFocusNode,
                  //               onKey: null,
                  //               child: Padding(
                  //                 padding: const EdgeInsets.all(8.0),
                  //                 child: Container(
                  //                   key:_clearSupplierContainerKey,
                  //                   decoration: BoxDecoration(
                  //                     shape: BoxShape.rectangle,
                  //                     color: (clearSupplierButtonFocusNode.hasFocus)?Colors.green:Colors.blue,
                  //                     border: Border.all(color:(clearSupplierButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  //                   ),
                  //                   child: ElevatedButton(
                  //                       style: ButtonStyle(
                  //                         backgroundColor: (clearSupplierButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue),
                  //                         shape: MaterialStateProperty.all(
                  //                           RoundedRectangleBorder(
                  //                             // Change your radius here
                  //                             borderRadius: BorderRadius.circular(0),
                  //                           ),
                  //                         ),
                  //                       ),
                  //                       // style: ButtonStyle(
                  //                       //     backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                  //                       // ),
                  //                       onPressed: () {
                  //                         print('Supplier is being removed from Search Filters List');
                  //                         supplierNameFilterReset = true;
                  //                         supplierName = 'N/A';
                  //
                  //                         stockInwardInvoiceDetailsSearchResultsMap = stockInwardInvoiceDetailsMap;
                  //                         stockInwardInvoiceDetailsMap.forEach((key, value) {
                  //                           stockInwardInvoiceDetailsSearchResultsList.add(value);
                  //                         });
                  //
                  //                         setState(() {
                  //
                  //                         });
                  //                         // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                  //                         // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //                         //   return RequestDateObject();
                  //                         // })).then((dateObject){
                  //                         //   print('SingleProductStockInward->RequestDate (Stock Inward Date) ->Returned Date Object:');
                  //                         //   print(dateObject);
                  //                         //   stockInwardDate = dateObject['day'].toString() + '-' + months[dateObject['month']].toString() + '-' + dateObject['year'].toString();
                  //                         //   print('SingleProductStockInward->RequestDate->stockInwardDate:' + stockInwardDate.toString());
                  //                         //   setState(() {
                  //                         //
                  //                         //   });
                  //                         // });8902579002442
                  //
                  //                         //     showDatePickerDialog(
                  //                         //     context: context,
                  //                         //     minDate: DateTime(2024, 06, 01),
                  //                         //     maxDate: DateTime.now(),
                  //                         //     ).then((value){
                  //                         //     print(value);
                  //                         //     DateTime? selectedDate = value;
                  //                         //     print(selectedDate.toString());
                  //                         //
                  //                         //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                  //                         //     print('SingleProductStockInward -> stockInwardDate ->');
                  //                         //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                  //                         //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                  //                         //     if (kDebugMode) {
                  //                         //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                  //                         //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                  //                         //     }
                  //                         //     setState(() {});
                  //                         // });
                  //                       },
                  //                       child:
                  //                       Icon(Icons.clear)
                  //
                  //                     // Text('CLEAR',
                  //                     //     textAlign: TextAlign.left,
                  //                     //     style: const TextStyle(
                  //                     //         color:Colors.white,
                  //                     //         fontWeight: FontWeight.bold)
                  //                     // )
                  //                   ),
                  //                 ),
                  //               ),
                  //             ),
                  //           )
                  //         ],
                  //         )
                  //
                  //
                  //   ),
                    // Padding(
                    //   padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    //   child:
                    //   RawKeyboardListener(
                    //     focusNode:supplierButtonFocusNode,
                    //     onKey: null,
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(8.0),
                    //       child: Container(
                    //         decoration: BoxDecoration(
                    //           shape: BoxShape.rectangle,
                    //           color: const Color(0xFFFFFFFF),
                    //           border: Border.all(color: Colors.blueGrey),
                    //         ),
                    //         key:_stockInwardSupplierContainerKey,
                    //         child: Row(
                    //           children: [
                    //             Expanded(
                    //                 child: ElevatedButton(
                    //                     style: ButtonStyle(
                    //                         backgroundColor: (supplierButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.green):MaterialStatePropertyAll(Colors.blue)
                    //                     ),
                    //                     onPressed: () {
                    //                       Navigator.of(context).push<dynamic>(
                    //                           MaterialPageRoute<dynamic>(
                    //                               builder: (BuildContext context) {
                    //                                 return const SelectSupplier();
                    //                               })).then((dynamic returnedSupplier) {
                    //                         if (returnedSupplier != null) {
                    //                           selectedSupplier =
                    //                               returnedSupplier.toString();
                    //                           if (kDebugMode) {
                    //                             print(
                    //                                 'Selected Supplier:$selectedSupplier');
                    //                           }
                    //                           setState(() {});
                    //                         }
                    //                         // FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                    //                       });
                    //                     },
                    //                     child: Text(selectedSupplier.toString(),
                    //                         textAlign: TextAlign.left,
                    //                         style: const TextStyle(
                    //                             color:Colors.white,
                    //                             fontWeight: FontWeight.bold))))
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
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
                                  // fontSize: 24.0,
                                  color: Colors.black,
                                ),
                                autofocus: true,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.black,
                                cursorWidth: 8.0,
                                decoration: InputDecoration(
                                    hintStyle: TextStyle(
                                        fontFamily: 'Montserrat',
                                        // fontSize: 30.0,
                                        fontWeight: FontWeight.bold)),
                                onChanged: (value) {
                                  if (value.isNotEmpty && value != null && value
                                      .toString()
                                      .length > 0) {
                                    stockInwardInvoiceDetailsSearchResultsList =
                                    [];
                                    stockInwardInvoiceCount = 0;
                                    stockInwardAmount = 0.0;

                                    for (var stockInwardInvoiceDetails in stockInwardInvoiceDetailsList) {
                                      if (stockInwardInvoiceDetails['supplierName']
                                          .toLowerCase()
                                          .contains(value.toLowerCase()) ||
                                          stockInwardInvoiceDetails['supplierInvoiceId']
                                              .toLowerCase()
                                              .contains(value.toLowerCase()) ||
                                          stockInwardInvoiceDetails['stockInwardDate']
                                              .toLowerCase()
                                              .contains(value.toLowerCase())) {
                                        stockInwardInvoiceDetailsSearchResultsList
                                            .add(stockInwardInvoiceDetails);
                                        stockInwardInvoiceCount = stockInwardInvoiceCount + 1;
                                        stockInwardAmount = stockInwardAmount + stockInwardInvoiceDetails['stockInwardAmount'];
                                      }
                                    };
                                    stockInwardInvoiceDetailsSearchResultsList.sort((dynamic a, dynamic b){
                                      return (b['stockInwardDate'].substring(7,11) + monthStringToNum[b['stockInwardDate'].substring(3,6)] + b['stockInwardDate'].substring(0,2)).compareTo(a['stockInwardDate'].substring(7,11) + monthStringToNum[a['stockInwardDate'].substring(3,6)] + a['stockInwardDate'].substring(0,2));
                                    });
                                    setState(() {

                                    });
                                  }
                                  else
                                  {
                                    stockInwardInvoiceDetailsSearchResultsMap = stockInwardInvoiceDetailsMap;
                                    stockInwardInvoiceDetailsSearchResultsList = [];
                                    stockInwardInvoiceDetailsMap.forEach((key, value) {
                                      stockInwardInvoiceDetailsSearchResultsList.add(value);
                                    });

                                    stockInwardInvoiceDetailsSearchResultsList.sort((dynamic a, dynamic b){
                                      return (b['stockInwardDate'].substring(7,11) + monthStringToNum[b['stockInwardDate'].substring(3,6)] + b['stockInwardDate'].substring(0,2)).compareTo(a['stockInwardDate'].substring(7,11) + monthStringToNum[a['stockInwardDate'].substring(3,6)] + a['stockInwardDate'].substring(0,2));
                                    });

                                    setState(() {

                                    });
                                  }

                                },
                                onFieldSubmitted: (value) {

                                  if (value.isNotEmpty && value != null && value
                                      .toString()
                                      .length > 0) {
                                  supplierSearchResults = [];
                                  stockInwardInvoiceDetailsSearchResultsList =
                                  [];

                                  for (var stockInwardInvoiceDetails in stockInwardInvoiceDetailsList) {
                                  if (kDebugMode) {
                                  print(stockInwardInvoiceDetails);
                                  }
                                  if (stockInwardInvoiceDetails['supplierName']
                                      .toLowerCase()
                                      .contains(value.toLowerCase()) ||
                                  stockInwardInvoiceDetails['supplierInvoiceId']
                                      .toLowerCase()
                                      .contains(value.toLowerCase()) ||
                                  stockInwardInvoiceDetails['supplierInvoiceDate']
                                      .toLowerCase()
                                      .contains(value.toLowerCase())) {
                                  stockInwardInvoiceDetailsSearchResultsList
                                      .add(stockInwardInvoiceDetails);
                                  }
                                  };
                                  stockInwardInvoiceDetailsSearchResultsList.sort((dynamic a, dynamic b){
                                    return (b['stockInwardDate'].substring(7,11) + monthStringToNum[b['stockInwardDate'].substring(3,6)] + b['stockInwardDate'].substring(0,2)).compareTo(a['stockInwardDate'].substring(7,11) + monthStringToNum[a['stockInwardDate'].substring(3,6)] + a['stockInwardDate'].substring(0,2));
                                  });
                                  setState(() {

                                  });
                                  }
                                  else
                                  {
                                  stockInwardInvoiceDetailsSearchResultsList = stockInwardInvoiceDetailsList;
                                  stockInwardInvoiceDetailsSearchResultsList.sort((dynamic a, dynamic b){
                                    return (b['stockInwardDate'].substring(7,11) + monthStringToNum[b['stockInwardDate'].substring(3,6)] + b['stockInwardDate'].substring(0,2)).compareTo(a['stockInwardDate'].substring(7,11) + monthStringToNum[a['stockInwardDate'].substring(3,6)] + a['stockInwardDate'].substring(0,2));
                                  });
                                  setState(() {
                                  });
                                  }
                                }
                            ))),
                    SizedBox(
                      height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 5)),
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
                            itemCount: stockInwardInvoiceDetailsSearchResultsList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: (){
                                  print('clicked item $index');
                                  highlightedSupplierListItemIndex = index;
                                  print(stockInwardInvoiceDetailsSearchResultsList[index]);
                                  FocusScope.of(context).requestFocus(supplierListFocusNode);
                                  setState(() {

                                  });
                                },
                                onDoubleTap: (){
                                  print('clicked item $index');
                                  selectedStockInwardInvoiceDetails = stockInwardInvoiceDetailsSearchResultsList[index];
                                  print(selectedStockInwardInvoiceDetails);
                                  highlightedSupplierListItemIndex = index;
                                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                    return ShowStockInwardInvoiceDetails();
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
                                Container(
                                  height:appBar.preferredSize.height / 2,
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                      color: (highlightedSupplierListItemIndex == index && supplierListFocusNode.hasFocus)
                                          ? Colors.lightGreen:((highlightedSupplierListItemIndex == index && supplierListFocusNode.hasFocus)?Colors.blue:Colors.white),
                                      // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                      borderRadius:
                                      const BorderRadius.all(Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: Row(
                                    children: <Widget>[
                                      Expanded(
                                        flex:8,
                                        child: Center(
                                          child: Text(
                                            stockInwardInvoiceDetailsSearchResultsList[index]['supplierName'].toString().toUpperCase(),
                                            maxLines: 3,
                                            style: const TextStyle(
                                                overflow: TextOverflow.clip,
                                                color: Colors.black,
                                                fontSize: 8.0,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Montserrat"),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex:3,
                                        child: Center(
                                          child: Text(
                                            stockInwardInvoiceDetailsSearchResultsList[index]['stockInwardDate'].toString().toUpperCase(),
                                            maxLines: 3,
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 8.0,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Montserrat"),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex:2,
                                        child: Center(
                                          child: Text(
                                            '\u20B9' + stockInwardInvoiceDetailsSearchResultsList[index]['supplierInvoiceAmount'].toString().toUpperCase() + '/-',
                                            maxLines: 3,
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 8.0,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Montserrat"),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                      ),
                    ),
                  ])
              ),
            ),
          );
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