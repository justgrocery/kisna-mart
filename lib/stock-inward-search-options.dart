import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:store_admin/pages/request-quantity.dart';
// import 'package:store_admin/pages/retrieve-and-show-stock-inward-for-date.dart';
// import 'package:store_admin/pages/select-supplier.dart';
// import 'package:store_admin/pages/show-product-stock-outward-between-dates.dart';
// import '../../../justgrocery/lib/single-product-stock-inward.dart';
// import 'package:store_admin/pages/single-product-stock-outward.dart';
// import 'package:store_admin/pages/stock-outward-for-date.dart';
// import '../main.dart';
// import 'product-update-category-brand.dart';
// import 'product-update-create-duplicate.dart';
// import 'product-update-delete-product.dart';
// import 'product-update-overwrite-price.dart';
// import 'product-update-request-name.dart';
import 'package:intl/intl.dart';
import 'package:firebase_database/firebase_database.dart';



class StockInwardSearchOptions extends StatefulWidget {
  @override
  _StockInwardSearchOptionsState createState() => _StockInwardSearchOptionsState();
}

class _StockInwardSearchOptionsState extends State<StockInwardSearchOptions> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (kDebugMode) {
      print('StockInwardSearchOptions:initState');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle:  true,
        title:const Text('SEARCH FILTERS',
          style:TextStyle(
            fontFamily: 'Montserrat',
            fontSize:18.0,
            fontWeight:FontWeight.bold,
            color:Colors.white,
          )
        ),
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
              body: Container(
              decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2.0),
              borderRadius: BorderRadius.all(Radius.circular(5.0))),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
              // Container(
              //   padding: EdgeInsets.all(8.0),
              //   width:MediaQuery.of(context).size.width,
              //   child: Text(
              //     barCodeSearchResultsMap[skuToUpdate].productName.toString(),
              //     maxLines: 3,
              //     textAlign: TextAlign.center,
              //     style: TextStyle(
              //         color: Colors.black,
              //         fontSize: 16.0,
              //         fontWeight: FontWeight.bold,
              //         fontFamily: "Montserrat"),
              //   ),
              // ),
              // Container(
              //   padding: EdgeInsets.all(8.0),
              //   width:MediaQuery.of(context).size.width,
              //   child: Text(
              //     barCodeSearchResultsMap[skuToUpdate].productPrice.toString(),
              //     maxLines: 2,
              //     textAlign: TextAlign.center,
              //     style: TextStyle(
              //         color: Colors.black,
              //         fontSize: 16.0,
              //         fontWeight: FontWeight.bold,
              //         fontFamily: "Montserrat"),
              //   ),
              // ),
              Container(
              // padding: EdgeInsets.all(8.0),
              width:MediaQuery.of(context).size.width,
              child: ElevatedButton(
              // color:Colors.blue,
                onPressed:(){
                  // Navigator.of(context).push<dynamic>(
                  //   MaterialPageRoute<dynamic>(
                  //   builder:(BuildContext context){
                  //     return const SelectSupplier();
                  //   })).then((dynamic returnedSupplier) {
                  //     if (returnedSupplier != null) {
                  //       selectedSupplier = returnedSupplier.toString();
                  //       Navigator.of(context).pop(selectedSupplier);
                  //     }
                  //   });
                },
                child: const Text(
                  'SUPPLIER',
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
              // padding: EdgeInsets.all(8.0),
              width:MediaQuery.of(context).size.width,
              child: ElevatedButton(
                // color:Colors.blue,
                onPressed:(){
                  // Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder:(BuildContext context){
                  //           return ProductUpdateOverwritePrice();
                  //         }
                  //     )
                  // );
                },
                child: Text(
                  'BRAND',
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
              // padding: EdgeInsets.all(8.0),
              width:MediaQuery.of(context).size.width,
              child: ElevatedButton(
                // color:Colors.blue,
                onPressed:(){
                  // stockInwardSearchByNameEnabled = true;
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder:(BuildContext context){
                  //           return const StockInwardForDate();
                  //         }
                  //     )
                  // );
                },
                child: Text(
                  'NAME',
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
      // Container(
      //         // padding:EdgeInsets.all(8.0),
      //         width:MediaQuery.of(context).size.width,
      //         child: ElevatedButton(
      //           color:Colors.blue,
      //           onPressed:(){
      //             Navigator.of(context).pop();
      //             Navigator.of(context).push<dynamic>(
      //                 MaterialPageRoute<dynamic>(
      //                     builder:(BuildContext context){
      //                       return ProductUpdateStatus();
      //                     }
      //                 )
      //             );
      //           },
      //
      //
      //           child: Text(
      //             'CHANGE PRODUCT STATUS IN STORE',
      //             textAlign: TextAlign.center,
      //             style: TextStyle(
      //                 color: Colors.white,
      //                 fontSize: 16.0,
      //                 fontWeight: FontWeight.bold,
      //                 fontFamily: "Montserrat"),
      //           ),
      //         ),
      //       ),
            // Container(
            //   // padding:EdgeInsets.all(8.0),
            //   width:MediaQuery.of(context).size.width,
            //   child: ElevatedButton(
            //     color:Colors.blue,
            //     onPressed:(){
            //       Navigator.of(context).pop();
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(
            //               builder:(BuildContext context){
            //                 return InventoryManagerUpdateProductLookupImage();
            //               }
            //           )
            //       );
            //     },
            //
            //
            //     child: Text(
            //       'CHANGE PRODUCT IMAGE',
            //       textAlign: TextAlign.center,
            //       style: TextStyle(
            //           color: Colors.white,
            //           fontSize: 16.0,
            //           fontWeight: FontWeight.bold,
            //           fontFamily: "Montserrat"),
            //     ),
            //   ),
            // ),
            // Container(
            //   // padding:EdgeInsets.all(8.0),
            //   width:MediaQuery.of(context).size.width,
            //   child: ElevatedButton(
            //     color:Colors.blue,
            //     onPressed:(){
            //       Navigator.of(context).pop();
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(
            //               builder:(BuildContext context){
            //                 return InventoryManagerChangeDiscount();
            //               }
            //           )
            //       );
            //     },
            //
            //
            //     child: Text(
            //       'CHANGE DISCOUNT DETAILS',
            //       textAlign: TextAlign.center,
            //       style: TextStyle(
            //           color: Colors.white,
            //           fontSize: 16.0,
            //           fontWeight: FontWeight.bold,
            //           fontFamily: "Montserrat"),
            //     ),
            //   ),
            // ),
        ]),
      ),
    );
  }
}