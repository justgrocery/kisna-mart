import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/show-billed-products-2.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:intl/intl.dart';

import 'stock-outward-between-dates.dart';


List<Map<String,dynamic>> stockOutwardAggregatesByDateList = [];


class ShowStockOutwardBetweenDatesInvoices extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowStockOutwardBetweenDatesInvoices({super.key});

  @override
  _ShowStockOutwardBetweenDatesInvoicesState createState() =>
      _ShowStockOutwardBetweenDatesInvoicesState();
}

class _ShowStockOutwardBetweenDatesInvoicesState extends State<ShowStockOutwardBetweenDatesInvoices> {
  _ShowStockOutwardBetweenDatesInvoicesState() : super();

  final GlobalKey<ScaffoldState> showStockOutwardBetweenDatesScaffoldKey = GlobalKey();
  List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;
  final ItemScrollController stockOutwardInvoicesBetweenDatesListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesListItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesListItemPositionsListener =
      ItemPositionsListener.create();


  final ItemScrollController stockOutwardInvoicesBetweenDatesProductListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesProductListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesProductListItemPositionsListener =
  ItemPositionsListener.create();


  FocusNode stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListFocusNode = FocusNode();
  final ItemScrollController stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardInvoicesBetweenDatesListFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesProductListFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode = FocusNode();


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
    });
  }

 @override
  void dispose() {
    super.dispose();
  }


  Future<void> _onEventKey(RawKeyEvent event) async {

    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  Future scrollToStockOutwardInvoicesBetweenDatesListItem(int index) async {
    stockOutwardInvoicesBetweenDatesListItemScrollController.scrollTo(
        index: index, duration: Duration(milliseconds: 500));
  }

  Future jumpToStockOutwardInvoicesBetweenDatesListItem(int index) async {
    stockOutwardInvoicesBetweenDatesListItemScrollController.jumpTo(
        index: index,alignment: 0);
  }


  Future scrollToStockOutwardInvoicesBetweenDatesProductListItem(int index) async {
    stockOutwardInvoicesBetweenDatesProductListItemScrollController.scrollTo(
        index: index, duration: Duration(milliseconds: 500));
  }

  Future jumpToStockOutwardInvoicesBetweenDatesProductListItem(int index) async {
    stockOutwardInvoicesBetweenDatesProductListItemScrollController.jumpTo(
        index: index,alignment: 0);
  }


  @override
   Widget build(BuildContext context) {

    AppBar appBar = AppBar(
      centerTitle: true,

      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text('STOCK OUTWARD HISTORY',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24.0,
          ),
        ),
      ),
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    if(!retrievingStockOutwardDataBetweenDates)
    return FocusScope(
        autofocus: true,
        child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
            // print(data);
            // print(event);
            if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
              print('FocusScope -> Focus ->F1:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
              print('FocusScope -> Focus ->F2:Handled');
              print('Showing Bills...');
              // showingProducts = true;
              // setState(() {
              //
              // });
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

              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
                {
                  print('Search Text Input Focus Node Has Focus');
                  if(showingInvoicedProducts)
                    {
                      if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;

                        FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                        scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                            stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                        setState(() {

                        });
                      }
                    }
                }

              if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
                {
                  print('Product List Focus Node has Focus');
                  if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex +
                            1;
                    if (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex ==
                        stockOutwardInvoicesBetweenDatesSearchTextResultProductList
                            .length) {
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                      0;
                    }

                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                    print('Highlighted Index:'  + stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex.toString());

                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                    setState(() {

                    });
                  }
                }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');

              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
              {
                print('Search Text Input Focus Node Has Focus');
                if(showingInvoicedProducts)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length - 1;
                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                          stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                    setState(() {});
                  }
              }

              else if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
              {
                print('Product List Focus Node has Focus');
                if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                  stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex -
                          1;
                  if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex < 0)
                    {
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length - 1;
                    }

                  print('Highlighted Index:'  + stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex.toString());

                  scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                  setState(() {
                  });
                }
              }
              else if (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus.toString());
                if (stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0) {
                  stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex - 1;
                  if (stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex < 0) {
                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesSearchTextResultList.length - 1;
                  }
                  setState(() {
                    scrollToStockOutwardInvoicesBetweenDatesListItem(
                        stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                if (stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus) {
                  if (stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0) {
                    FocusScope.of(context)
                        .requestFocus(stockOutwardInvoicesBetweenDatesListFocusNode);

                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesSearchTextResultList.length - 1;
                    setState(() {
                      scrollToStockOutwardInvoicesBetweenDatesListItem(
                          stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    });
                  }
                }
              }
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab -> Captured');
              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
                {
                  print('stockOutwardSearchTextInputFocusNode.hasFocus' + stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus.toString());
                  FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode);
                }

              if(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus)
              {
                print('stockOutwardStartDateButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus)
              {
                print('salePositionEndDateButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus)
              {
                print('stockOutwardRefreshButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                setState(() {
                });
              }

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');

              if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
                {
                  if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex > 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);
                    setState(() {});
                  }
                  else if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex == 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);
                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                    setState(() {});
                  }
                }
              if (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus) {
                if(stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex > 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesListItem(stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    setState(() {});
                  }
                else
                  {

                    stockOutwardInvoicesBetweenDatesSearchTextResultList = stockOutwardInvoicesBetweenDatesInvoiceList;
                    stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
                    stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesSearchTextResultList.length;
                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

                    FocusScope.of(context)
                        .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                    setState(() {});
                  }
                // scrollToStockOutwardListItem(0);

              }
              if (stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus) {

                  stockOutwardInvoicesBetweenDatesSearchTextInput = '';
                  stockOutwardInvoicesBetweenDatesSearchTextEditingController.clear();

                  stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;

                  stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                  stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

                  FocusScope.of(context)
                      .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                  setState(() {});
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter -> Captured');
              if(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus){
                print('End Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return RequestDate();
                  })
                ).then((value) {
                  print('Returned End Date:' + value.toString());
                  stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                  stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.parse(dateString);
                  print('End Date -> Short Format' + stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD);
                  print('End Date -> Long Format' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus){
                print('Start Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return RequestDate();
                    })
                ).then((value) {
                  print('Returned Start Date:' + value.toString());
                  stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(value.toString())).toUpperCase();
                  stockOutwardInvoicesBetweenDatesStartDateAsDateTime = DateTime.parse(value.toString());
                  print('Start Date -> Short Format' + stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD);
                  print('Start Date -> Long Format' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus){
                print('Refresh Button has Focus');
                }
              if(stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus)
                {
                  if(stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0)
                    {
                      selectedStockOutwardInvoice2 = stockOutwardInvoicesBetweenDatesSearchTextResultList[stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex];
                      // print(selectedStockOutwardInvoice2);
                      Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return ShowBilledProducts();
                          }
                      ));
                    }
                }
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: WillPopScope(
            onWillPop: () async {
              Navigator.of(context).pop(null);
              return Future.value(true);
            },
            child: Scaffold(
              key: showStockOutwardBetweenDatesScaffoldKey,
              // drawer: Drawer(
              //
              //   child: ListView(
              //     // Important: Remove any padding from the ListView.
              //     padding: EdgeInsets.zero,
              //     children: [
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('STOCK OUTWARD BETWEEN DATES'),
              //         onTap: () {
              //           Navigator.of(context).pop();
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder: (BuildContext context) {
              //                     return ShowStockOutwardBetweenDates();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('INVENTORY CLEANER'),
              //         onTap: () {
              //             Navigator.of(context).pop();
              //             Navigator.of(context).push<dynamic>(
              //                 MaterialPageRoute<dynamic>(
              //                     builder: (BuildContext context) {
              //                       return InventoryCleaner();
              //                     }
              //                 )
              //             );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('SUPPLIER INVOICES'),
              //         onTap: () {
              //
              //           Navigator.of(context).pop();
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return SelectSupplierAndShowStockInwards();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('ADD PAYMENT'),
              //         onTap: () {
              //           String paymentId = DateFormat(
              //               'ddMMMyyyy-HHmmss')
              //               .format(DateTime.now())
              //               .toString().toUpperCase();
              //           paymentReceiver = 'N/A';
              //           paymentMode = 'CASH';
              //           paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
              //           amountPaid = 0.0;
              //
              //           // Navigator.pop(context);
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return const AddPayment();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('SHOW PAYMENTS'),
              //         onTap: () {
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return const ShowDailyPayments();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('KIRANAWALA-POS'),
              //         onTap: () {
              //           HomePageMode = false;
              //           InventoryManagerMode = false;
              //           PointOfSaleMode = true;
              //           Navigator.pop(context);
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return  PointOfSale2();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('ADD SUPPLIER INVOICE ID'),
              //         onTap: () {
              //
              //           focusGRNSupplierInvoiceIdButtonNode = false;
              //           focusGRNSupplierInvoiceAmountButtonNode = false;
              //           focusGRNStockInwardAmountButtonNode = false;
              //           focusGRNStockInwardProductCountButtonNode = false;
              //           focusGRNStockInwardItemQtyButtonNode = false;
              //           focusGRNSupplierNameButtonNode = true;
              //           focusGRNSupplierInvoiceDateButtonNode = false;
              //           focusGRNStockInwardDateButtonNode = false;
              //           focusConfirmGRNDetailsButtonNode = false;
              //
              //
              //           grnSupplierInvoiceAmount = 0.0;
              //           grnStockInwardAmount = 0.0;
              //           grnStockInwardProductCount = 0;
              //           grnStockInwardItemQty = 0.0;
              //           grnSupplierName = 'N/A';
              //           grnSupplierInvoiceId = 'N/A';
              //           grnSupplierInvoiceDate = 'N/A';
              //           grnStockInwardDate = 'N/A';
              //
              //           Navigator.pop(context);
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return const AddGRNStep1();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('INWARD INVOICES'),
              //         onTap: () {
              //           Navigator.pop(context);
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return const StockInwardForDateStandAlone();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       ListTile(
              //         leading: const Icon(
              //           Icons.train,
              //         ),
              //         title: const Text('SHOW SUPPLIER INVOICES'),
              //         onTap: () {
              //           Navigator.pop(context);
              //           Navigator.of(context).push<dynamic>(
              //               MaterialPageRoute<dynamic>(
              //                   builder:(BuildContext context){
              //                     return ShowStockInwardInvoices();
              //                   }
              //               )
              //           );
              //         },
              //       ),
              //       // ListTile(
              //       //   leading: const Icon(
              //       //     Icons.train,
              //       //   ),
              //       //   title: const Text('PRODUCT STOCK INWARD HISTORY'),
              //       //   onTap: () {
              //       //     // Navigator.pop(context);
              //       //     // Navigator.of(context).push<dynamic>(
              //       //     //     MaterialPageRoute<dynamic>(
              //       //     //         builder:(BuildContext context){
              //       //     //           return const ProductStockInwardHistory();
              //       //     //         }
              //       //     //     )
              //       //     // );
              //       //   },
              //       // ),
              //     ],
              //   ),
              // ),
              appBar: AppBar(
                  automaticallyImplyLeading: false,
                  centerTitle: true,
                  title: const Text('STOCK OUTWARD SUMMARY',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        color:Colors.black,
                        fontSize: 12.0
                    ),
                  ),

                  leading: IconButton(
                      icon:Icon(Icons.keyboard_backspace),
                      onPressed:(){
                        Navigator.of(context).pop(null);
                      }
                  )
          ),
              // appBar: appBar,
              body:
              Column(
                  children: [
                // SizedBox(
                //   height: appBar.preferredSize.height * 1,
                //   width: MediaQuery.of(context).size.width,
                //   child: Container(
                //       decoration: BoxDecoration(
                //           shape: BoxShape.rectangle,
                //           borderRadius: BorderRadius.circular(4.0),
                //           border: Border.all(color: Colors.black),
                //           color: Colors.grey),
                //       child: Row(children: [
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width ,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode,
                //                   onPressed: (){
                //                     print('INVOICES Button Pressed');
                //                     showingStockOutwardValueByDate = false;
                //                     showingInvoices = true;
                //                     showingInvoicedProducts = false;
                //                     setState(() {
                //
                //                     });
                //                   } ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('INVOICES'),
                //                 )
                //             ),
                //           ),
                //         ),
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode,
                //                   onPressed: (){
                //                     print('PRODUCTS Button Pressed');
                //                     showingStockOutwardValueByDate = false;
                //                     showingInvoices = false;
                //                     showingInvoicedProducts = true;
                //                     setState(() {
                //
                //                     });
                //                   }      ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('PRODUCTS'),
                //                 )
                //             ),
                //           ),
                //         ),
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode,
                //                   onPressed: (){
                //                     print('DATES Button Pressed');
                //                     // getStockOutwardInvoicesBetweenSelectedDates();
                //                     showingStockOutwardValueByDate = true;
                //                     showingInvoices = false;
                //                     showingInvoicedProducts = false;
                //                     setState(() {
                //
                //                     });
                //                   }      ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('DATES'),
                //                 )
                //             ),
                //           ),
                //         ),
                //       ])),
                // ),
                // SizedBox(
                //   height: appBar.preferredSize.height * 1,
                //   width: MediaQuery.of(context).size.width,
                //   child: Container(
                //       decoration: BoxDecoration(
                //           shape: BoxShape.rectangle,
                //           borderRadius: BorderRadius.circular(4.0),
                //           border: Border.all(color: Colors.black),
                //           color: Colors.grey),
                //       child: Row(children: [
                //         Expanded(
                //           child:  Column(
                //             children: [
                //               Expanded(
                //                 flex:2,
                //                 child:
                //                 Center(
                //                   child: Container(
                //                     width: MediaQuery.of(context).size.width,
                //                     decoration: BoxDecoration(
                //                       color:Colors.white,
                //                     borderRadius:
                //                       const BorderRadius.all(Radius.circular(0.0)),
                //                       border: Border.all(color: Colors.blueGrey)),
                //
                //                     child: SizedBox(
                //                       width: MediaQuery.of(context).size.width,
                //                       child: FittedBox(
                //                         fit:BoxFit.contain,
                //                         child: Text('START DATE',
                //                           style: const TextStyle(
                //                             fontFamily: 'Montserrat',
                //                             color: Colors.black,
                //                             fontWeight: FontWeight.bold,
                //                             fontSize: 8.0,
                //                             backgroundColor: Colors.white,
                //                           ),
                //                         ),
                //                       ),
                //                     ),
                //                   ),
                //                 ),
                //               ),
                //               Expanded(
                //                 flex:6,
                //                 child:
                //                 Container(
                //                   width: MediaQuery.of(context).size.width,
                //                   decoration: BoxDecoration(
                //                     color:Colors.white,
                //                     borderRadius:
                //                     const BorderRadius.all(Radius.circular(0.0)),
                //                     border: Border.all(color: Colors.blueGrey)),
                //                   child: RawKeyboardListener(
                //                       onKey:(key){
                //
                //                       },
                //                       focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode,
                //                       child: TextButton(
                //                         focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode,
                //                         onPressed: (){
                //                           print('Start Date Button Pressed');
                //                           Navigator.of(context).push<dynamic>(
                //                               MaterialPageRoute(builder: (BuildContext context){
                //                                 return RequestDate();
                //                               })
                //                           ).then((value) {
                //                             print('Returned Start Date:' + value.toString());
                //                             stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD = value.toString();
                //                             String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                //                             stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                //                             stockOutwardInvoicesBetweenDatesStartDateAsDateTime = DateTime.parse(dateString);
                //                             print('Start Date -> Short Format' + stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD);
                //                             print('Start Date -> Long Format' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
                //                           });
                //                         } ,
                //                         style: ButtonStyle(
                //                             backgroundColor:(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                             shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                         ),
                //                         child: Text(stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY),
                //                       )
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //         Expanded(
                //           child:  Column(
                //             children: [
                //               Expanded(
                //                 flex:2,
                //                 child:
                //                 Container(
                //                   width: MediaQuery.of(context).size.width,
                //                   decoration:BoxDecoration(
                //                     color:Colors.white,
                //                       borderRadius:
                //                       const BorderRadius.all(Radius.circular(0.0)),
                //                       border: Border.all(color: Colors.blueGrey)
                //                   ),
                //                   child: Center(
                //                     child:
                //                     FittedBox(
                //                       fit: BoxFit
                //                           .contain,
                //                       child:Text('END DATE',
                //                       style: const TextStyle(
                //                                   fontFamily: 'Montserrat',
                //                                   color: Colors.black,
                //                                   fontWeight: FontWeight.bold,
                //                                   fontSize: 8.0,
                //                                   backgroundColor: Colors.white,
                //                                 ),
                //                                 ),),
                //                   ),
                //                 ),
                //               ),
                //               Expanded(
                //                 flex:6,
                //                 child:
                //                 Container(
                //                   width:MediaQuery.of(context).size.width,
                //                   decoration:BoxDecoration(
                //                     color:Colors.white,
                //                   ),
                //                   child: RawKeyboardListener(
                //                       onKey:(key){
                //                       },
                //                       focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode,
                //                       child: TextButton(
                //                         focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode,
                //                         onPressed: (){
                //                           print('End Date Button Pressed');
                //                           Navigator.of(context).push<dynamic>(
                //                               MaterialPageRoute(builder: (BuildContext context){
                //                                 return RequestDate();
                //                               })
                //                           ).then((value) {
                //                             print('Returned End Date:' + value.toString());
                //                             stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD = value.toString();
                //                             String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                //                             stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                //                             stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.parse(dateString);
                //                             print('End Date -> Short Format' + stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD);
                //                             print('End Date -> Long Format' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);
                //                           });
                //                         }      ,
                //                         style: ButtonStyle(
                //                           backgroundColor:(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                           shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                         ),
                //                         child: Text(stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY),
                //                       )
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode,
                //                   onPressed: (){
                //                     print('Refresh Button Pressed');
                //                     getStockOutwardInvoicesBetweenSelectedDates();
                //                   }      ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('REFRESH'),
                //                 )
                //             ),
                //           ),
                //         ),
                //       ])),
                // ),
                // SizedBox(
                //   width: MediaQuery.of(context).size.width,
                //   height: appBar.preferredSize.height * 1,
                //   child: FittedBox(
                //     fit: BoxFit.contain,
                //     child: InkWell(
                //       onTap: (){
                //         if(kDebugMode)
                //           {
                //             print('Double Tap On Aggregates');
                //             // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                //             //   return ShowStockOutwardSaleBetweenDates();
                //             // }));
                //           }
                //         showingInvoicedProducts = true;
                //         showingInvoices = false;
                //         showingStockOutwardValueByDate = false;
                //         FocusScope.of(context)
                //             .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                //         setState(() {});
                //       },
                //       child: Text(
                //         stockOutwardInvoicesBetweenDatesSearchTextResultCount.toStringAsFixed(0) +
                //             ' / ' +
                //             stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount.toStringAsFixed(0) +
                //             ' @ ' +
                //             '\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue.toStringAsFixed(0)}/-',
                //         style: const TextStyle(
                //           fontFamily: 'Montserrat',
                //           color: Colors.red,
                //           fontWeight: FontWeight.bold,
                //           fontSize: 48.0,
                //           backgroundColor: Colors.white,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                // SizedBox(
                //     width: MediaQuery.of(context).size.width,
                //     height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
                //     child: Column(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       crossAxisAlignment: CrossAxisAlignment.center,
                //       children: [
                //         Row(
                //           children: [
                //             Expanded(
                //               flex:8,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                 if(kDebugMode)
                //                 {
                //                   print('Double Tap On Aggregates');
                //                 }
                //                 showingInvoicedProducts = false;
                //                 showingStockOutwardValueByDate = false;
                //                 showingInvoices = true;
                //                 setState(() {
                //
                //                 });
                //               },
                //               child: Text(
                //                 'No. Of Products:',
                //                 style: const TextStyle(
                //                   fontFamily: 'Montserrat',
                //                   color: Colors.black,
                //                   fontWeight: FontWeight.bold,
                //                   fontSize: 12.0,
                //                   // backgroundColor: Colors.white,
                //                 ),
                //               ),
                //             ),
                //             ),
                //             Expanded(
                //               flex:4,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   stockOutwardInvoicesBetweenDatesSearchTextResultProductCount.toStringAsFixed(0),
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             )
                //           ],
                //         ),
                //         Row(
                //           children: [
                //             Expanded(
                //               flex:8,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   'No. Of Units:',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             Expanded(
                //               flex:4,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   stockOutwardInvoicesBetweenDatesSearchTextResultProductQty.toStringAsFixed(0),
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             )
                //           ],
                //         ),
                //         Row(
                //           children: [
                //             Expanded(
                //               flex:8,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   'Stock Outward Value:',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             Expanded(
                //               flex:4,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   '\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue.toStringAsFixed(0)}/-',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             )
                //           ],
                //         ),
                //         Row(
                //           children: [
                //             Expanded(
                //               flex:8,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                 shape: RoundedRectangleBorder(
                //                 borderRadius: BorderRadius.zero,
                //                 ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Showing Invoices...');
                //                   }
                //                   Navigator.of(context).push<dynamic>(
                //                     MaterialPageRoute<dynamic>(
                //                       builder:(BuildContext context){
                //                         return ShowStockOutwardBetweenDatesInvoicedProducts();
                //                       }
                //                     )
                //                   );
                //                 },
                //                 child: Text(
                //                   'No. Of Walkins/Invoices:',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             Expanded(
                //               flex:4,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   stockOutwardInvoicesBetweenDatesSearchTextResultList.length.toStringAsFixed(0),
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             )
                //           ],
                //         ),
                //         Row(
                //           children: [
                //             Expanded(
                //               flex:8,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   'Avg. Cart Value:',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             Expanded(
                //               flex:4,
                //               child: ElevatedButton(
                //                 style: ElevatedButton.styleFrom(
                //                   shape: RoundedRectangleBorder(
                //                     borderRadius: BorderRadius.zero,
                //                   ),
                //                 ),
                //                 onPressed:(){
                //                   if(kDebugMode)
                //                   {
                //                     print('Double Tap On Aggregates');
                //                   }
                //                   showingInvoicedProducts = false;
                //                   showingStockOutwardValueByDate = false;
                //                   showingInvoices = true;
                //                   setState(() {
                //
                //                   });
                //                 },
                //                 child: Text(
                //                   '\u20B9' + (stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue / stockOutwardInvoicesBetweenDatesSearchTextResultList.length).toStringAsFixed(0) + '/-',
                //                   style: const TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     color: Colors.black,
                //                     fontWeight: FontWeight.bold,
                //                     fontSize: 12.0,
                //                     // backgroundColor: Colors.white,
                //                   ),
                //                 ),
                //               ),
                //             )
                //           ],
                //         ),
                //       ],
                //     ),
                //   ),
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: appBar.preferredSize.height,
                    child: RawKeyboardListener(
                        onKey: (key) {
                        },
                        focusNode: stockOutwardInvoicesBetweenDatesSearchTextFormFieldFocusNode,
                        child: TextFormField(
                            focusNode: stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode,
                            controller: stockOutwardInvoicesBetweenDatesSearchTextEditingController,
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
                              if (value != null && value.toString().length > 3) {
                                // print(value);

                                stockOutwardInvoicesBetweenDatesSearchTextInput = value.toString();
                                print('stockOutwardSearchTextInput:' +
                                    stockOutwardInvoicesBetweenDatesSearchTextInput);
                                if(showingInvoices)
                                  {
                                    stockOutwardInvoicesBetweenDatesSearchTextResultList.clear();
                                    stockOutwardInvoicesBetweenDatesSearchTextResultCount = 0;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultQty = 0;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = 0;
                                    stockOutwardInvoicesBetweenDatesInvoiceList.forEach((invoiceObject) {
                                      List<
                                          dynamic> billedProductObjects = invoiceObject['billedProducts'];
                                      billedProductObjects.forEach((
                                          billedProductObject) {
                                        if (billedProductObject['productName']
                                            .toString().toLowerCase()
                                            .contains(
                                            stockOutwardInvoicesBetweenDatesSearchTextInput.toString()
                                                .toLowerCase())) {
                                          stockOutwardInvoicesBetweenDatesSearchTextResultList.add(invoiceObject);
                                          stockOutwardInvoicesBetweenDatesSearchTextResultCount =  stockOutwardInvoicesBetweenDatesSearchTextResultCount + 1;
                                          // // stockOutwardSearchTextResultQty = stockOutwardSearchTextResultQty + billedProductObject['productBilledQty'];
                                          stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue =  stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue + (double.parse(billedProductObject['productPrice'].toString()) * double.parse(billedProductObject['productBilledQty'].toString()));
                                        }
                                      });
                                    });
                                    // print(stockOutwardInvoicesBetweenDatesSearchTextResultList.length);
                                  }
                                if(showingInvoicedProducts)
                                  {
                                    print('Product Map Size:' + stockOutwardInvoicesBetweenDatesProductMap.length.toString());

                                    stockOutwardInvoicesBetweenDatesProductList = [];

                                    stockOutwardInvoicesBetweenDatesProductMap.forEach((key, value) {
                                      stockOutwardInvoicesBetweenDatesProductList.add(value);
                                    });

                                    print('Product List Size:' + stockOutwardInvoicesBetweenDatesProductList.length.toString());

                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductList.clear();
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = 0;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = 0;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = 0;

                                    stockOutwardInvoicesBetweenDatesProductList.forEach((billedProductObject) {
                                        if (billedProductObject['productName']
                                            .toString().toLowerCase()
                                            .contains(
                                            stockOutwardInvoicesBetweenDatesSearchTextInput.toString()
                                                .toLowerCase())) {
                                          stockOutwardInvoicesBetweenDatesSearchTextResultProductList.add(billedProductObject);
                                          stockOutwardInvoicesBetweenDatesSearchTextResultProductCount =  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount + 1;
                                          stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = stockOutwardInvoicesBetweenDatesSearchTextResultProductQty + double.parse(billedProductObject['productBilledQty'].toString());
                                          stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue =  stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue + (double.parse(billedProductObject['productPrice'].toString()) * double.parse(billedProductObject['productBilledQty'].toString()));
                                        }
                                    });
                                    print(stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length);
                                  }

                                setState(() {

                                });
                              } else {
                                print(
                                    'Entered Text / Info is insufficient for search. Please enter more info.');
                                if(showingInvoices)
                                  {
                                    if(value.isEmpty)
                                    {
                                      stockOutwardInvoicesBetweenDatesSearchTextResultList = [];
                                      stockOutwardInvoicesBetweenDatesInvoiceList.reversed.forEach((element) {
                                        stockOutwardInvoicesBetweenDatesSearchTextResultList.add(element);
                                      });

                                      stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
                                      stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesProductCount;
                                      // stockOutwardSearchTextResultQty = stockOutwardProductQty;

                                      FocusScope.of(context)
                                          .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                                      setState(() {});
                                    }
                                    else
                                    {
                                      stockOutwardInvoicesBetweenDatesSearchTextResultList = [];
                                      FocusScope.of(context)
                                          .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                                      setState(() {});
                                    }
                                  }
                                if(showingInvoicedProducts)
                                  {

                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;

                                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

                                    FocusScope.of(context)
                                        .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                                    setState(() {});

                                  }
                              }
                            }))),
                // if(showingInvoices)
                SizedBox(
                    height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
                    child: RawKeyboardListener(
                      focusNode: stockOutwardInvoicesBetweenDatesListFocusNode,
                      onKey: _onEventKey,
                      child: ScrollablePositionedList.builder(
                          itemScrollController:
                          stockOutwardInvoicesBetweenDatesListItemScrollController,
                          itemPositionsListener:
                          stockOutwardInvoicesBetweenDatesListItemPositionsListener,
                          scrollOffsetController:
                          stockOutwardInvoicesBetweenDatesListItemScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: stockOutwardInvoicesBetweenDatesSearchTextResultList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onDoubleTap: (){
                                  // print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
                                  // print(stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['billedProducts']);
                                  stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = index;
                                  selectedStockOutwardInvoice2 = stockOutwardInvoicesBetweenDatesSearchTextResultList[stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex];
                                  // print(selectedStockOutwardInvoice2);
                                  Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                                      builder:(BuildContext context){
                                        return ShowBilledProducts();
                                      }
                                  ));
                                },
                                onTap: () {
                                  print('stockOutwardSearchTextResultList:Clicked item $index');
                                  stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = index;
                                  setState(() {
                                  });
                                },
                                child:
                                Container(
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(

                                      color: (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                          stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                              index)
                                          ? Colors.blue
                                          : Colors.white,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 60,

                                        child: Row(
                                          children: <Widget>[
                                            Expanded(
                                              flex: 8,
                                              child: Column(children: <Widget>[
                                                Expanded(
                                                  flex: 2,
                                                  child: SizedBox(
                                                    height: 60,
                                                    child:
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 2,
                                                          child: Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(2.0),
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      4.0),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .black),
                                                                  color:
                                                                  (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['invoiceDate']}",
                                                                    style:
                                                                    const TextStyle(
                                                                      fontFamily:
                                                                      'Montserrat',
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                      fontSize:
                                                                      36.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 2,
                                                          child: Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(2.0),
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      4.0),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .black),
                                                                  color:
                                                                  (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['invoiceTime'].toString().substring(0,8)}",
                                                                    style:
                                                                    const TextStyle(
                                                                      fontFamily:
                                                                      'Montserrat',
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                      fontSize:
                                                                      36.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 3,
                                                          child: Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(2.0),
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      4.0),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .black),
                                                                  color:
                                                                  (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    '\u20B9' + stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['stockOutwardValue'].toStringAsFixed(0) + '/-',
                                                                    textAlign: TextAlign.right,
                                                                    style:
                                                                    const TextStyle(
                                                                      fontFamily:
                                                                      'Montserrat',
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                      fontSize:
                                                                      36.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(2.0),
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      4.0),
                                                                  border: Border.all(
                                                                      color: Colors.black),
                                                                  color:
                                                                  (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['productCount']}",
                                                                    style:
                                                                    const TextStyle(
                                                                      fontFamily:
                                                                      'Montserrat',
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                      fontSize:
                                                                      36.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 2,
                                                          child: Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(2.0),
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      4.0),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .black),
                                                                  color:
                                                                  (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['productBilledQty'].toStringAsFixed(2)}",
                                                                    style:
                                                                    const TextStyle(
                                                                      fontFamily:
                                                                      'Montserrat',
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                      fontSize:
                                                                      36.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        // Expanded(
                                                        //   flex: 2,
                                                        //   child: Padding(
                                                        //     padding:
                                                        //     const EdgeInsets
                                                        //         .all(2.0),
                                                        //     child: Container(
                                                        //       decoration: BoxDecoration(
                                                        //           shape: BoxShape
                                                        //               .rectangle,
                                                        //           borderRadius:
                                                        //           BorderRadius
                                                        //               .circular(
                                                        //               4.0),
                                                        //           border: Border.all(
                                                        //               color: Colors
                                                        //                   .black),
                                                        //           color:
                                                        //           (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                                                        //               stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                                                        //                   index)
                                                        //               ? Colors.green
                                                        //               : Colors.grey),
                                                        //       child: Center(
                                                        //         child: FittedBox(
                                                        //           fit: BoxFit
                                                        //               .contain,
                                                        //           child: Text(
                                                        //             "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['paymentMode']}",
                                                        //             style:
                                                        //             const TextStyle(
                                                        //               fontFamily:
                                                        //               'Montserrat',
                                                        //               color: Colors
                                                        //                   .black,
                                                        //               fontWeight:
                                                        //               FontWeight
                                                        //                   .bold,
                                                        //               fontSize:
                                                        //               36.0,
                                                        //             ),
                                                        //           ),
                                                        //         ),
                                                        //       ),
                                                        //     ),
                                                        //   ),
                                                        // ),
                                                      ],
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
                    )
                ),
              // if(showingInvoicedProducts)
              //             SizedBox(
              //                 height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
              //             child: RawKeyboardListener(
              //             focusNode: stockOutwardInvoicesBetweenDatesProductListFocusNode,
              //             onKey: _onEventKey,
              //             child: ScrollablePositionedList.builder(
              //             itemScrollController:
              //             stockOutwardInvoicesBetweenDatesProductListItemScrollController,
              //             itemPositionsListener:
              //             stockOutwardInvoicesBetweenDatesProductListItemPositionsListener,
              //             scrollOffsetController:
              //             stockOutwardInvoicesBetweenDatesProductListItemScrollOffsetController,
              //             reverse: false,
              //             initialScrollIndex: 0,
              //             scrollDirection: Axis.vertical,
              //             itemCount: stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length,
              //             itemBuilder: (BuildContext context, int index) {
              //               // print(index);
              //               // print(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]);
              //               return Container(
              //                 // key: stockOutwardInvoiceListItemKeys[index],
              //                 margin: const EdgeInsets.all(2.0),
              //                 decoration: BoxDecoration(
              //                   // color: (highlightedListViewItemIndex == index)
              //                   //     ? listViewItemHighlightedColor
              //                   //     : Colors.grey,
              //                     color: (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex ==                                         index)
              //                         ? Colors.blue
              //                         : Colors.white,
              //                     borderRadius: const BorderRadius.all(
              //                         Radius.circular(5.0)),
              //                     border: Border.all(color: Colors.blueGrey)),
              //                 child:
              //                 Column(
              //                   children: [
              //                     SizedBox(
              //                       height: 120,
              //                       child: Row(
              //                         children: <Widget>[
              //                           Expanded(
              //                             flex: 4,
              //                             child: Padding(
              //                               padding: const EdgeInsets.all(8.0),
              //                               child: Container(
              //                                 //margin: new EdgeInsets.only(left: 46.0),
              //                                 decoration: BoxDecoration(
              //                                   shape: BoxShape.rectangle,
              //                                   borderRadius:
              //                                   BorderRadius.circular(8.0),
              //                                   image: DecorationImage(
              //                                     image: NetworkImage(
              //                                         stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]
              //                                         ['productImageURL']),
              //                                     fit: BoxFit.contain,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ),
              //                           ),
              //                           Expanded(
              //                             flex: 8,
              //                             child: Column(children: <Widget>[
              //                               Expanded(
              //                                 flex: 2,
              //                                 child: Center(
              //                                   child: Text(
              //                                     stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]
              //                                     ['productName']
              //                                         .toUpperCase(),
              //                                     maxLines: 3,
              //                                     style: const TextStyle(
              //                                         color: Colors.black,
              //                                         fontSize: 16.0,
              //                                         fontWeight:
              //                                         FontWeight.bold,
              //                                         fontFamily: "Montserrat"),
              //                                   ),
              //                                 ),
              //                               ),
              //                               Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Row(
              //                                     children: [
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   "\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productPrice'].toString()}/-",
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   stockOutwardInvoicesBetweenDatesSearchTextResultProductList[
              //                                                   index]
              //                                                   [
              //                                                   'productBilledQty']
              //                                                       .toString(),
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   "\u20B9" + (double.parse(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productPrice'].toString()) * double.parse(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productBilledQty'].toString())).toStringAsFixed(2) + "/-",
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ],
              //                                   ),
              //                                 ),
              //                               ),
              //                             ]),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               );
              //             }),
              //       )
              //   ),
              if(showingStockOutwardValueByDate)
                  SizedBox(
                      height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                      child: RawKeyboardListener(
                        focusNode: stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListFocusNode,
                        onKey: _onEventKey,
                        child: ScrollablePositionedList.builder(
                            itemScrollController:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollController,
                            itemPositionsListener:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemPositionsListener,
                            scrollOffsetController:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollOffsetController,
                            reverse: false,
                            initialScrollIndex: 0,
                            scrollDirection: Axis.vertical,
                            itemCount: stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.length,
                            itemBuilder: (BuildContext context, int index) {
                              // print(index);
                              // print(stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]);
                              return Container(
                                // key: stockOutwardInvoiceListItemKeys[index],
                                margin: const EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                  // color: (highlightedListViewItemIndex == index)
                                  //     ? listViewItemHighlightedColor
                                  //     : Colors.grey,
                                    color: (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex == index)
                                        ? Colors.blue
                                        : Colors.white,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                child:
                                Column(
                                  children: [
                                    SizedBox(
                                      height: 40,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            child: Center(
                                              child: Text(
                                                stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]['stockOutwardDate'],
                                                maxLines: 3,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16.0,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontFamily: "Montserrat"),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Center(
                                              child: Text(
                                                stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]['stockOutwardValue'].toStringAsFixed(0),
                                                maxLines: 3,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16.0,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontFamily: "Montserrat"),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                      )
                  ),
              ]),
            ),
          ),
        ));
    else
      return Scaffold(
        body: Container(
          margin: const EdgeInsets.all(2.0),
          child: Center(
            child: Text('LOADING DATA. PLEASE WAIT.',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12.0,
              ),
            ),
          ),
        ),
      );
  }
}

