import 'package:ansimart/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-customer-details.dart';
import 'package:ansimart/show-customers-old.dart';
import 'package:ansimart/show-outward-invoices.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:ansimart/update-stock-outward-invoice.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:validators/validators.dart';
// import 'main.dart';





class ShowCustomers extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowCustomers({super.key});

  @override
  _ShowCustomersState createState() => _ShowCustomersState();
}

class _ShowCustomersState extends State<ShowCustomers> {
  _ShowCustomersState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> customerListItemKeys = [];

  late AppBar appBar;
  Color highlightedCustomerListViewItemColor = Colors.green;
  int highlightedCustomerListViewItemIndex = 0;
  bool retrievingCustomers = false;

  final ItemScrollController customerListViewItemScrollController =
      ItemScrollController();
  final ScrollOffsetController customerListViewItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener customerListViewItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode customerListFocusNode = FocusNode();

  FocusNode customerSearchTextInputFocusNode = FocusNode();
  FocusNode customerSearchTextInputFormFieldFocusNode = FocusNode();

  TextEditingController customerSearchTextEditingController = TextEditingController();


  List<dynamic> customerList = [];
  List<dynamic> filteredCustomerList = [];
  Map<String, dynamic> customerMap = {};

  String customerSearchText = '';
  bool newCustomerButtonEnabled = false;

  int totalBillCount = 0;
  int totalBillAmount = 0;
  int pendingBillAmount = 0;
  int pendingBillCount = 0;


  getCustomers()
  {

    customerList = [];
    customerMap = {};
    retrievingCustomers = true;
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('customerDetails')
        .get()
        .then((databaseSnapshot) {
      if (databaseSnapshot.value != null)
      {
        Map<dynamic, dynamic> customerMap = databaseSnapshot.value as Map;

        print('No. Of Customers:' + customerMap.length.toString());

        customerList = [];
        customerList = List.from(customerMap.values);

        highlightedCustomerListViewItemIndex = 0;
        filteredCustomerList = customerList;

        setState(() {
          retrievingCustomerInvoices = false;
          print('ShowCustomerInvoices:customerList:');
          print(customerList);
        });
      }
      else {
        print('Something is wrong. No Customers!!');
        retrievingCustomers = false;
      }
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    customerSearchTextEditingController.text = customerSearchText;

    print('ShowCustomerInvoices:initState()');
    getCustomers();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(customerSearchTextInputFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToCustomerListItem(int index) async {
    customerListViewItemScrollController.scrollTo(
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


  getInvoicesForCustomer(String customerMobileNumber)
  {
    print('ShowCustomers -> getInvoicesForCustomers');
    FirebaseDatabase
        .instance
        // .ref('/stores/KIRANAWALA_STORE_11/stockOutwardInvoicesByCustomer')
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByCustomer')
        .child(customerMobileNumber)
        .once()
        .then((DatabaseEvent databaseEvent){
          if(databaseEvent != null && databaseEvent.snapshot.value != null)
            {
              print(databaseEvent.snapshot.value);
              selectedCustomerOutwardInvoiceMap = databaseEvent.snapshot.value as Map<String, dynamic>;
              print('Customer Invoice Map:(See Below)');
              print(selectedCustomerOutwardInvoiceMap);
              print(selectedCustomerDetails);
              print('No. Of Invoices:' + selectedCustomerOutwardInvoiceMap.length.toString());

              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                return ShowOutwardInvoices();
              }));
            }
    });


  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    customerListItemKeys = List.generate(
        customerList.length, (index) => GlobalKey());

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
            if (customerListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  customerListFocusNode.hasFocus.toString());
              if (filteredCustomerList.length > 0) {
                highlightedCustomerListViewItemIndex =
                    highlightedCustomerListViewItemIndex + 1;
                if (highlightedCustomerListViewItemIndex ==
                    filteredCustomerList.length) {
                  highlightedCustomerListViewItemIndex = 0;
                }
                // cartProductsListViewFocusNode.requestFocus();
                setState(() {
                  scrollToCustomerListItem(
                      highlightedCustomerListViewItemIndex);
                });
              }
            } else {
              if (customerList.length > 0) {
                FocusScope.of(context).requestFocus(customerListFocusNode);

                setState(() {
                  highlightedCustomerListViewItemIndex = 0;
                  scrollToCustomerListItem(
                      highlightedCustomerListViewItemIndex);
                });
              }
            }
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if (customerListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  customerListFocusNode.hasFocus.toString());
              if (filteredCustomerList.length > 0) {
                highlightedCustomerListViewItemIndex =
                    highlightedCustomerListViewItemIndex - 1;
                if (highlightedCustomerListViewItemIndex < 0) {
                  highlightedCustomerListViewItemIndex =
                      filteredCustomerList.length - 1;
                }
                setState(() {
                  scrollToCustomerListItem(
                      highlightedCustomerListViewItemIndex);
                });
              }
            } else {
              if (filteredCustomerList.length > 0) {
                // billedProductListFocusNode.unfocus();
                FocusScope.of(context).requestFocus(customerListFocusNode);

                highlightedCustomerListViewItemIndex =
                    filteredCustomerList.length - 1;
                setState(() {
                  scrollToCustomerListItem(
                      highlightedCustomerListViewItemIndex);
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
                customerListFocusNode.hasFocus.toString());
            if(customerListFocusNode.hasFocus)
              {
                filteredCustomerList = customerList;
                FocusScope.of(context).requestFocus(customerSearchTextInputFocusNode);
                setState(() {

                });
              }
            else
              {
                if(customerSearchTextEditingController.text.isNotEmpty)
                  {
                    customerSearchTextEditingController.text = '';
                    customerSearchText = '';
                    filteredCustomerList = customerList;
                    FocusScope.of(context).requestFocus(customerSearchTextInputFocusNode);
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
            print(highlightedCustomerListViewItemIndex);

            print('Selected Customer Details:(See Below)');
            print(filteredCustomerList[highlightedCustomerListViewItemIndex]);
            selectedCustomerDetails = filteredCustomerList[highlightedCustomerListViewItemIndex] as Map<String, dynamic>;
            print(selectedCustomerDetails);
            getInvoicesForCustomer(filteredCustomerList[highlightedCustomerListViewItemIndex]['customerMobileNumber']);
            print('FocusScope -> Focus ->Enter:Handled');

            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Scaffold(
          appBar: appBar ,
          body: Column(children: [
            RawKeyboardListener(
              onKey:(key){
              },
              focusNode: customerSearchTextInputFormFieldFocusNode,
              child: TextFormField(
                  focusNode: customerSearchTextInputFocusNode,
                  controller: customerSearchTextEditingController,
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
                  onChanged: (value){
                    newCustomerButtonEnabled = false;
                    print(customerMap);
                    print(value.toString());
                    customerSearchText = value.toString();
                        if (value != null && value.toString().length > 3) {
                          customerSearchText = value.toString();
                          print(customerSearchText);
                          filteredCustomerList = [];
                          customerList.forEach((customer) {
                            // print(customer);
                            if (customer['customerMobileNumber']
                                .toString().toLowerCase()
                                .contains(customerSearchText.toString().toLowerCase()) || customer['customerName']
                                .toString().toLowerCase()
                                .contains(customerSearchText.toString().toLowerCase()))  {
                              // print(customer);
                              filteredCustomerList.add(customer);
                            }
                          });
                          print(filteredCustomerList);

                          if(filteredCustomerList.isEmpty)
                          {
                            newCustomerButtonEnabled = true;
                          }

                          setState(() {
                          });
                        }
                        else
                          {
                            if(customerSearchText.length == 10)
                              {
                                newCustomerButtonEnabled = true;
                              }
                            else {
                              filteredCustomerList = customerList;
                              setState(() {});
                            }
                          }

                  },
                  onFieldSubmitted: (value) {
                    setState(() {
                      newCustomerButtonEnabled = false;
                    });
                    if (value != null && value
                        .toString()
                        .length > 0) {
                      customerSearchText = value.toString();
                      filteredCustomerList = [];
                      customerList.forEach((customer) {
                        if(customer['customerMobileNumber'].toString().toLowerCase() == customerSearchText.toLowerCase() || customer['customerMobileNumber']
                            .toString()
                            .contains(customerSearchText.toString().toLowerCase()) || customer['customerName']
                            .toString()
                            .contains(customerSearchText.toString().toLowerCase()))
                          {
                            filteredCustomerList.add(value);
                          }
                      });
                      if(filteredCustomerList.isEmpty)
                        {
                          newCustomerButtonEnabled = true;
                        }
                      setState(() {

                      });
                    }
                    else {
                      // print(
                      //     'Entered Barcode is either null,empty or invalid. Please check');
                        if(customerListFocusNode.hasFocus)
                        {
                          // print('Product List Node has Focus');
                        }
                        else
                          {

                          }
                    }
                  }
              ),
            ),
            if(newCustomerButtonEnabled)
              SizedBox(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                height: appBar.preferredSize.height * 1,
                child: FittedBox(
                    fit: BoxFit.contain,
                    child: TextButton(
                        child: Text('ADD NEW CUSTOMER',
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 48.0,
                            backgroundColor: Colors.blueGrey,
                          ),),
                        onPressed: () {
                          print('Adding New Customer');
                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                            return RequestCustomerDetails();
                          }));
                        }
                    )

                  // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //   return RequestDate();
                  // })).then((value){
                  //   print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
                  //   stockOutwardInvoiceStartDateShortFormat = value;
                  //   stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
                  //   getStockOutwardInvoicesForDate();
                  // })
                  // style: ButtonStyle(
                  //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
                  // ),
                ),
              ),
            if(!newCustomerButtonEnabled)
            SizedBox(
              height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 1)),
              child: RawKeyboardListener(
                focusNode: customerListFocusNode,
                onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController:
                        customerListViewItemScrollController,
                    itemPositionsListener:
                        customerListViewItemPositionsListener,
                    scrollOffsetController:
                        customerListViewItemScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: filteredCustomerList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onDoubleTap: () {
                            print('clicked item $index');
                            highlightedCustomerListViewItemIndex = index;
                            print('Selected Customer Details:(See Below)');
                            print(filteredCustomerList[index]);
                            selectedCustomerDetails = filteredCustomerList[index] as Map<String, dynamic>;
                            print(selectedCustomerDetails);
                            getInvoicesForCustomer(filteredCustomerList[index]['customerMobileNumber']);
                          },
                          child: Container(
                            key: customerListItemKeys[index],
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                // color: (highlightedListViewItemIndex == index)
                                //     ? listViewItemHighlightedColor
                                //     : Colors.grey,
                                color: (customerListFocusNode.hasFocus &&
                                        highlightedCustomerListViewItemIndex ==
                                            index)
                                    ? Colors.blue
                                    : Colors.white,
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: appBar.preferredSize.height * 2,
                                  child: Row(
                                    children: <Widget>[
                                      Expanded(
                                        flex: 8,
                                        child:
                                        Column(children: <Widget>[
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text(
                                                filteredCustomerList[
                                                        index]['customerName'].toString()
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
                                                filteredCustomerList[
                                                index]['customerMobileNumber'].toString()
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
                                                filteredCustomerList[
                                                index]['customerAddress'].toString()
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
                                          if(filteredCustomerList[
                                          index]['walletBalance'] != null)
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text('Wallet Balance:' +  '\u20B9' +
                                                filteredCustomerList[
                                                index]['walletBalance'].toString()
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
                                          if(filteredCustomerList[
                                          index]['walletBalance'] == null)
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text('WALLET BALANCE:' + '\u20B9' + '0.00' + '/-',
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
    );
  }
}
