import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/show-customer-invoice-summary.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/main.dart';

class ShowWalletUploadHistory extends StatefulWidget {
  const ShowWalletUploadHistory({super.key});

  @override
  _ShowWalletUploadHistoryState createState() => _ShowWalletUploadHistoryState();
}

class _ShowWalletUploadHistoryState extends State<ShowWalletUploadHistory> {
  _ShowWalletUploadHistoryState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> walletHistoryListItemKeys = [];

  late AppBar appBar;
  Color highlightedWalletHistoryListViewItemColor = Colors.green;
  int highlightedWalletHistoryListViewItemIndex = 0;
  bool retrievingWalletHistory = false;

  final ItemScrollController walletHistoryListViewItemScrollController =
      ItemScrollController();
  final ScrollOffsetController walletHistoryListViewItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener walletHistoryListViewItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode walletHistoryListFocusNode = FocusNode();

  FocusNode walletHistorySearchTextInputFocusNode = FocusNode();
  FocusNode walletHistorySearchTextInputFormFieldFocusNode = FocusNode();

  TextEditingController walletHistorySearchTextEditingController = TextEditingController();


  List<dynamic> walletHistoryList = [];
  List<dynamic> filteredWalletHistoryList = [];
  Map<String, dynamic> walletHistoryMap = {};

  String walletHistorySearchText = '';
  bool newWalletHistoryButtonEnabled = false;

  int totalBillCount = 0;
  int totalBillAmount = 0;
  int pendingBillAmount = 0;
  int pendingBillCount = 0;


  getWalletHistory()
  {
    walletHistoryList = [];
    walletHistoryMap = {};
    retrievingWalletHistory = true;
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('customerDetails')
        .child(selectedCustomerDetails['customerMobileNumber'])
        .child('walletUploadHistory')
        .get()
        .then((databaseSnapshot) {
      if (databaseSnapshot.value != null)
      {
        Map<dynamic, dynamic> walletHistoryMap = databaseSnapshot.value as Map;

        print('No. Of Uploads:' + walletHistoryMap.length.toString());

        walletHistoryList = [];
        walletHistoryList = List.from(walletHistoryMap.values);

        highlightedWalletHistoryListViewItemIndex = 0;
        walletHistoryList.forEach((walletHistoryEntry){
          if(walletHistoryEntry['milliSecondsSinceEpoch'] != null){
            filteredWalletHistoryList.add(walletHistoryEntry);
          }
        });
        // filteredWalletHistoryList = walletHistoryList;

        print(filteredWalletHistoryList);
        filteredWalletHistoryList.sort((dynamic a, dynamic b) {
          if(b['milliSecondsSinceEpoch'] != null && a['milliSecondsSinceEpoch'] != null) {
            return (a['milliSecondsSinceEpoch']
                .compareTo(
                b['milliSecondsSinceEpoch']));
          }
          else
            return 0;
        });

        setState(() {
          retrievingWalletHistory = false;
          print('ShowCustomerInvoices:walletHistoryList:');
          print(filteredWalletHistoryList);
        });
      }
      else {
        print('Something is wrong. No History!!');
        retrievingWalletHistory = false;
      }
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    walletHistorySearchTextEditingController.text = walletHistorySearchText;

    print('ShowWalletUploadHistory:initState()');
    print('ShowWalletUploadHistory:initState:Customer Mobile Number' + selectedCustomerDetails['customerMobileNumber']);
    getWalletHistory();

    // WidgetsBinding.instance?.addPostFrameCallback((_) {
    //   // do something
    //   print("Build Completed");
    //   FocusScope.of(context).requestFocus(walletHistorySearchTextInputFocusNode);
    // });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToWalletHistoryListItem(int index) async {
    walletHistoryListViewItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  final itemkey = GlobalKey();

  Future<void> _onEventKey(RawKeyEvent event) async {
    // print(event);
    // print('scrollablePositionedList:' + event.logicalKey.keyLabel);
    // print('scrollablePositionedList:' + _scrollablePositionedListFocusNode.hasFocus.toString());
    // print('scrollablePositionedList: ScrollablePositionedList has Focus');
    //
    // if (event.runtimeType.toString() == 'RawKeyDownEvent') {
    //   if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
    //     print('Arrow Left Key Pressed:');
    //     return;
    //   }
    // }
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    walletHistoryListItemKeys = List.generate(
        walletHistoryList.length, (index) => GlobalKey());

    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        onPressed: () {
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            return StockOutwardDashboard();
          }));
        },
      ),
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Colors.red)),
        child: Text(
          'KIRANAWALA',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
          ),
        ),
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FocusScope(
      autofocus: true,
      child: Focus(
        autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
          print(data);
          print(event);
          if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
            print('FocusScope -> Focus ->F1:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
            print('FocusScope -> Focus ->F2:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
            print('FocusScope -> Focus ->F3:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
            print('FocusScope -> Focus ->F4:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
            print('FocusScope -> Focus ->F5:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
            print('FocusScope -> Focus ->F6:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
            print('FocusScope -> Focus ->F7:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
            print('FocusScope -> Focus ->F8:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
            print('FocusScope -> Focus ->F9:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
            print('FocusScope -> Focus ->F10:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
            print('FocusScope -> Focus ->F11:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
            print('FocusScope -> Focus ->F12:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
            print('FocusScope:Arrow Key Down Pressed.');
            if (walletHistoryListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  walletHistoryListFocusNode.hasFocus.toString());
              if (filteredWalletHistoryList.length > 0) {
                highlightedWalletHistoryListViewItemIndex =
                    highlightedWalletHistoryListViewItemIndex + 1;
                if (highlightedWalletHistoryListViewItemIndex ==
                    filteredWalletHistoryList.length) {
                  highlightedWalletHistoryListViewItemIndex = 0;
                }
                // cartProductsListViewFocusNode.requestFocus();
                setState(() {
                  scrollToWalletHistoryListItem(
                      highlightedWalletHistoryListViewItemIndex);
                });
              }
            } else {
              if (walletHistoryList.length > 0) {
                FocusScope.of(context).requestFocus(walletHistoryListFocusNode);

                setState(() {
                  highlightedWalletHistoryListViewItemIndex = 0;
                  scrollToWalletHistoryListItem(
                      highlightedWalletHistoryListViewItemIndex);
                });
              }
            }
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if (walletHistoryListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  walletHistoryListFocusNode.hasFocus.toString());
              if (filteredWalletHistoryList.length > 0) {
                highlightedWalletHistoryListViewItemIndex =
                    highlightedWalletHistoryListViewItemIndex - 1;
                if (highlightedWalletHistoryListViewItemIndex < 0) {
                  highlightedWalletHistoryListViewItemIndex =
                      filteredWalletHistoryList.length - 1;
                }
                setState(() {
                  scrollToWalletHistoryListItem(
                      highlightedWalletHistoryListViewItemIndex);
                });
              }
            } else {
              if (filteredWalletHistoryList.length > 0) {
                // billedProductListFocusNode.unfocus();
                FocusScope.of(context).requestFocus(walletHistoryListFocusNode);

                highlightedWalletHistoryListViewItemIndex =
                    filteredWalletHistoryList.length - 1;
                setState(() {
                  scrollToWalletHistoryListItem(
                      highlightedWalletHistoryListViewItemIndex);
                });
              }
            }

            print('FocusScope -> Focus ->arrowUp:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
            print('FocusScope -> Focus ->Tab:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
            print('FocusScope -> Focus ->Escape:Handled');
            print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                walletHistoryListFocusNode.hasFocus.toString());
            if(walletHistoryListFocusNode.hasFocus)
              {
                filteredWalletHistoryList = walletHistoryList;
                FocusScope.of(context).requestFocus(walletHistorySearchTextInputFocusNode);
                setState(() {

                });
              }
            else
              {
                if(walletHistorySearchTextEditingController.text.isNotEmpty)
                  {
                    walletHistorySearchTextEditingController.text = '';
                    walletHistorySearchText = '';
                    filteredWalletHistoryList = walletHistoryList;
                    FocusScope.of(context).requestFocus(walletHistorySearchTextInputFocusNode);
                    setState(() {

                    });
                  }
                else
                  {
                    Navigator.of(context).pop();
                  }
              }
            // Navigator.of(context).pop();
            // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            //   return POSHomePage();
            // }));
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
              event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Captured');
            print(highlightedWalletHistoryListViewItemIndex);

            // print('Selected Customer Details:(See Below)');
            // print(filteredWalletHistoryList[highlightedWalletHistoryListViewItemIndex]);
            // selectedWalletHistoryItemDetails = filteredWalletHistoryList[highlightedWalletHistoryListViewItemIndex] as Map<String, dynamic>;
            // print(selectedWalletHistoryItemDetails);
            // getInvoicesForCustomer(filteredWalletHistoryList[highlightedWalletHistoryListViewItemIndex]['customerMobileNumber']);
            print('FocusScope -> Focus ->Enter:Handled');

            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: WillPopScope(
          onWillPop: () async {
            Navigator.of(context).pop(null);
            Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context){
                return ShowCustomerInvoiceSummary();
              })
            );
            return true;
          },
          child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Text('WALLET UPLOAD HISTORY'),
              centerTitle: true,
              leading: IconButton(
                icon:Icon(Icons.keyboard_backspace_rounded),
                onPressed: (){
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context){
                        return ShowCustomerInvoiceSummary();
                      })
                  );
                },
              ),
            ),
            body: Column(children: [
              // RawKeyboardListener(
              //   onKey:(key){
              //   },
              //   focusNode: walletHistorySearchTextInputFormFieldFocusNode,
              //   child: TextFormField(
              //       focusNode: walletHistorySearchTextInputFocusNode,
              //       controller: walletHistorySearchTextEditingController,
              //       textCapitalization: TextCapitalization.characters,
              //       keyboardType: TextInputType.text,
              //       style: TextStyle(
              //         fontFamily: 'Montserrat',
              //         fontWeight: FontWeight.bold,
              //         fontSize: 24.0,
              //         color: Colors.black,
              //       ),
              //       autofocus: true,
              //       textAlign: TextAlign.center,
              //       cursorColor: Colors.black,
              //       cursorWidth: 8.0,
              //       decoration: InputDecoration(
              //           hintStyle: TextStyle(
              //               fontFamily: 'Montserrat',
              //               fontSize: 30.0,
              //               fontWeight: FontWeight.bold)),
              //       onChanged: (value){
              //         // newCustomerButtonEnabled = false;
              //         print(walletHistoryMap);
              //         print(value.toString());
              //         walletHistorySearchText = value.toString();
              //             if (value != null && value.toString().length > 3) {
              //               walletHistorySearchText = value.toString();
              //               print(walletHistorySearchText);
              //               filteredWalletHistoryList = [];
              //               walletHistoryList.forEach((customer) {
              //                 // print(customer);
              //                 if (customer['customerMobileNumber']
              //                     .toString().toLowerCase()
              //                     .contains(walletHistorySearchText.toString().toLowerCase()) || customer['customerName']
              //                     .toString().toLowerCase()
              //                     .contains(walletHistorySearchText.toString().toLowerCase()))  {
              //                   // print(customer);
              //                   filteredWalletHistoryList.add(customer);
              //                 }
              //               });
              //               print(filteredWalletHistoryList);
              //
              //               if(filteredWalletHistoryList.isEmpty)
              //               {
              //                 // newCustomerButtonEnabled = true;
              //               }
              //
              //               setState(() {
              //               });
              //             }
              //             else
              //               {
              //                 if(walletHistorySearchText.length == 10)
              //                   {
              //                     // newCustomerButtonEnabled = true;
              //                   }
              //                 else {
              //                   filteredWalletHistoryList = walletHistoryList;
              //                   setState(() {});
              //                 }
              //               }
              //
              //       },
              //       onFieldSubmitted: (value) {
              //         setState(() {
              //           // newCustomerButtonEnabled = false;
              //         });
              //         if (value != null && value
              //             .toString()
              //             .length > 0) {
              //           walletHistorySearchText = value.toString();
              //           filteredWalletHistoryList = [];
              //           walletHistoryList.forEach((customer) {
              //             if(customer['customerMobileNumber'].toString().toLowerCase() == walletHistorySearchText.toLowerCase() || customer['customerMobileNumber']
              //                 .toString()
              //                 .contains(walletHistorySearchText.toString().toLowerCase()) || customer['customerName']
              //                 .toString()
              //                 .contains(walletHistorySearchText.toString().toLowerCase()))
              //               {
              //                 filteredWalletHistoryList.add(value);
              //               }
              //           });
              //           if(filteredWalletHistoryList.isEmpty)
              //             {
              //               // newCustomerButtonEnabled = true;
              //             }
              //           setState(() {
              //
              //           });
              //         }
              //         else {
              //           // print(
              //           //     'Entered Barcode is either null,empty or invalid. Please check');
              //             if(walletHistoryListFocusNode.hasFocus)
              //             {
              //               // print('Product List Node has Focus');
              //             }
              //             else
              //               {
              //
              //               }
              //         }
              //       }
              //   ),
              // ),
              // if(newCustomerButtonEnabled)
              //   SizedBox(
              //     width: MediaQuery
              //         .of(context)
              //         .size
              //         .width,
              //     height: appBar.preferredSize.height * 1,
              //     child: FittedBox(
              //         fit: BoxFit.contain,
              //         child: TextButton(
              //             child: Text('ADD NEW CUSTOMER',
              //               style: const TextStyle(
              //                 fontFamily: 'Montserrat',
              //                 color: Colors.black,
              //                 fontWeight: FontWeight.bold,
              //                 fontSize: 48.0,
              //                 backgroundColor: Colors.blueGrey,
              //               ),),
              //             onPressed: () {
              //               print('Adding New Customer');
              //               Navigator.of(context).pop(null);
              //               Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
              //                 return RequestCustomerDetails();
              //               }));
              //             }
              //         )
              //
              //       // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
              //       //   return RequestDate();
              //       // })).then((value){
              //       //   print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
              //       //   stockOutwardInvoiceStartDateShortFormat = value;
              //       //   stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
              //       //   getStockOutwardInvoicesForDate();
              //       // })
              //       // style: ButtonStyle(
              //       //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
              //       // ),
              //     ),
              //   ),
              // if(!newCustomerButtonEnabled)
              SizedBox(
                height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 2)),
                child: RawKeyboardListener(
                  focusNode: walletHistoryListFocusNode,
                  onKey: _onEventKey,
                  child: ScrollablePositionedList.builder(
                      itemScrollController:
                      walletHistoryListViewItemScrollController,
                      itemPositionsListener:
                      walletHistoryListViewItemPositionsListener,
                      scrollOffsetController:
                      walletHistoryListViewItemScrollOffsetController,
                      reverse: false,
                      initialScrollIndex: 0,
                      scrollDirection: Axis.vertical,
                      itemCount: filteredWalletHistoryList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                            focusColor: Colors.blue,
                            hoverColor: Colors.blue,
                            onDoubleTap: () {
                              // print('clicked item $index');
                              // highlightedWalletHistoryListViewItemIndex = index;
                              // print('Selected Customer Details:(See Below)');
                              // print(filteredWalletHistoryList[index]);
                              // selectedCustomerDetails = filteredWalletHistoryList[index] as Map<String, dynamic>;
                              // print(selectedCustomerDetails);
                              // getInvoicesForCustomer(filteredWalletHistoryList[index]['customerMobileNumber']);
                            },
                            child:
                            Container(
                              key: walletHistoryListItemKeys[index],
                              margin: const EdgeInsets.all(2.0),
                              decoration: BoxDecoration(
                                  // color: (highlightedListViewItemIndex == index)
                                  //     ? listViewItemHighlightedColor
                                  //     : Colors.grey,
                                  color: (walletHistoryListFocusNode.hasFocus &&
                                          highlightedWalletHistoryListViewItemIndex ==
                                              index)
                                      ? Colors.blue
                                      : Colors.white,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5.0)),
                                  border: Border.all(color: Colors.blueGrey)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: appBar.preferredSize.height,
                                    child: Row(
                                      children: <Widget>[
                                        Expanded(
                                          flex: 8,
                                          child:
                                          Row(children: <Widget>[
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                  filteredWalletHistoryList[filteredWalletHistoryList.length -
                                                          index - 1]['paymentDate'].toString()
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
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                '\u20B9' + filteredWalletHistoryList[filteredWalletHistoryList.length -
                                                  index - 1]['amountPaid'].toString()
                                                      .toUpperCase() + '/-',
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
                                ],
                              ),
                            ));
                      }),
                ),
              ),
              // ListView.builder(
              //     itemCount: cartProducts.length,
              //     itemBuilder: (BuildContext context, int index)
            ]),
          ),
        ),
      ),
    );
  }
}
