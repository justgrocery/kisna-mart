import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/retrieve-and-show-product-stock-outward-for-date.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../main.dart';
import 'product-update-category-brand.dart';
import 'product-update-create-duplicate.dart';
import 'product-update-delete-product.dart';
import 'product-update-overwrite-price.dart';
import 'product-update-request-name.dart';
import 'retrieve-and-show-product-stock-inward-history.dart';



class InventoryManagerShowProductStockPosition  extends StatefulWidget {
  @override
  _InventoryManagerShowProductStockPositionState createState() => _InventoryManagerShowProductStockPositionState();
}

class _InventoryManagerShowProductStockPositionState extends State<InventoryManagerShowProductStockPosition> {

  FocusNode changeNameButtonFocusNode = new FocusNode();
  FocusNode changeImageButtonFocusNode = new FocusNode();
  FocusNode changePriceButtonFocusNode = new FocusNode();
  FocusNode createDuplicateButtonFocusNode = new FocusNode();
  FocusNode changeCategoryButtonFocusNode = new FocusNode();
  FocusNode changeBrandButtonFocusNode = new FocusNode();
  FocusNode deleteProductButtonFocusNode = new FocusNode();
  FocusNode stockInwardButtonFocusNode = new FocusNode();
  FocusNode showStockInwardHistoryButtonFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    print('ProductUdpateOptions -> initState -> imSKUToUpdate:' + imSKUToUpdate.toString());
    print('ProductUdpateOptions -> initState -> imProductSearchResults:(See Below);');
    print(imProductSearchResult);
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pop();
        return true;
      },
      child:
      FocusScope(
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
      print('FocusScope -> Focus -> F5 -> Captured');
      print('FocusScope -> Focus -> F5 -> Handled');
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
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(changePriceButtonFocusNode);
          setState(() {

          });
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode' );
          FocusScope.of(context).requestFocus(createDuplicateButtonFocusNode);
          setState(() {

          });
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeImageButtonFocusNode');
          FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
          setState(() {

          });
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          FocusScope.of(context).requestFocus(changeCategoryButtonFocusNode);
          setState(() {

          });
        }
        if(changeCategoryButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: changeBrandButtonFocusNode');
            FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
            setState(() {

            });
          }
        if(changeBrandButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
            FocusScope.of(context).requestFocus(deleteProductButtonFocusNode);
            setState(() {

            });
          }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          FocusScope.of(context).requestFocus(showStockInwardHistoryButtonFocusNode);
          setState(() {

          });
        }

          if(showStockInwardHistoryButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: stockInwardButtonFocusNode');
            FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
            setState(() {

            });
          }
          if(stockInwardButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: changeNameButtonFocusNode');
            FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
            setState(() {

            });
          }

        print('FocusScope -> Focus ->arrowDown:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key UP Pressed.');
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: stockInwardButtonFocusNode');
          FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
          setState(() {

          });
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeNameButtonFocusNode' );
          FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
          setState(() {

          });
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(changePriceButtonFocusNode);
          setState(() {

          });
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode');
          FocusScope.of(context).requestFocus(createDuplicateButtonFocusNode);
          setState(() {

          });
        }
        if(changeCategoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeImageButtonFocusNode');
          FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
          setState(() {

          });
        }
        if(changeBrandButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          FocusScope.of(context).requestFocus(changeCategoryButtonFocusNode);
          setState(() {

          });
        }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeBrandButtonFocusNode');
          FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
          setState(() {

          });
        }

        if(showStockInwardHistoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: deleteProductButtonFocusNode');
          FocusScope.of(context).requestFocus(deleteProductButtonFocusNode);
          setState(() {

          });
        }
        if(stockInwardButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          FocusScope.of(context).requestFocus(showStockInwardHistoryButtonFocusNode);
          setState(() {

          });
        }

        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }

      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
      print('FocusScope -> Focus ->Tab:Handled');

      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        if(changeNameButtonFocusNode.hasFocus)
          {
            Navigator.of(context).pop();
          }
        else
          {
            FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
            setState(() {
            });
          }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
      event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Pressed');
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateRequestName();
                  }
              )
          );
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateOverwritePrice();
                  }
              )
          );
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateCreateDuplicate();
                  }
              )
          );
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateChangeImage();
                  }
              )
          );
        }
        if(changeCategoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
        Navigator.of(context).pop();
        Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(
        builder:(BuildContext context){
        return ProductUpdateCategoryBrand();
        }
        )
        );
        }
        if(changeBrandButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateCategoryBrand();
                  }
              )
          );
        }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeBrandButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateDeleteProduct();
                  }
              )
          );
        }

        if(showStockInwardHistoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return RetrieveAndShowProductStockInwardHistory();
                  }
              )
          );
        }
        if(stockInwardButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            return const SingleProductStockInward();
          }));
        }

      return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
      },
      child:
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          // centerTitle:  true,
          // title:Text('UPDATE OPTIONS',
          //   style:TextStyle(
          //     fontFamily: 'Montserrat',
          //     fontSize:18.0,
          //     fontWeight:FontWeight.bold,
          //     color:Colors.white,
          //   )
          // ),
          // leading:IconButton(
          //   icon:Icon(Icons.keyboard_backspace),
          //   onPressed:(){
          //     Navigator.of(context).pop();
          //     Navigator.of(context).push<dynamic>(
          //         MaterialPageRoute<dynamic>(
          //             builder:(BuildContext context){
          //               return ProductLookUp();
          //             }
          //         )
          //     );
          //   }
          // )
          actions: [
            IconButton(
             icon: Icon(Icons.clear),
              onPressed: () {
                Navigator.of(context).pop();
              }
            )
          ],
        ),
                body: SingleChildScrollView(
                  child: Container(
                  decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 2.0),
                  borderRadius: BorderRadius.all(Radius.circular(5.0))),
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>
                  [
                    Container(
                      padding: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(color:(changeNameButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                      width:MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        // color:Colors.blue,
                        onPressed:(){
                        },
                        child: Text(
                          'PRODUCT CREATION DATE: ' + imProductCreationTimeStamp,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                     Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(changeNameButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                          },
                          child: Text(
                            'RECENT STOCK OUTWARD DATE: ' + imRecentStockOutwardDate,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Montserrat"),
                          ),
                        ),
                      ),
                    Container(
                      padding: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(color:(changeNameButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                      width:MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        // color:Colors.blue,
                        onPressed:(){
                          confirmIMProductDeletion = true;
                          Navigator.of(context).pop();
                        },
                        child: Text(
                            'CONFIRM DELETION?',
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ]),
        ),
                ),
      ),
    ),
    ),);
  }
}