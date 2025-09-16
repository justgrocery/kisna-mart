import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/algolia-product-name-lookup-standalone.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:ansimart/show-product-details.dart';
import 'inventory-manager-show-product-details.dart';
import 'inventory-manager-text-based-product-lookup.dart';
import 'main.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

class ProductUpdateChangeImage extends StatefulWidget {
  @override
  _ProductUpdateChangeImageState createState() => _ProductUpdateChangeImageState();
}

class _ProductUpdateChangeImageState extends State<ProductUpdateChangeImage> {

  String productImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
  late ProductBasicDetails algoliaReturnedProduct;

  FocusNode localFolderButtonFocusNode = new FocusNode();
  FocusNode productDatabaseButtonFocusNode = new FocusNode();
  FocusNode confirmButtonFocusNode = new FocusNode();


  PlatformFile? file;
  // Future<void> picksinglefile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
  //   if (result != null) {
  //     // print(result);
  //     // print(result.files.first);
  //     Uint8List? uploadfile = result.files.single.bytes;
  //     // file == null ? false : OpenFile.open(file!.path.toString());
  //     if (uploadfile != null) {
  //       print('Preparing to upload image.');
  //       selectedUploadImagePath = file!.path.toString();
  //       selectedUploadImageName = file!.name.toString();
  //       print(selectedUploadImagePath);
  //       print(selectedUploadImageName);
  //       Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
  //         return UploadImage();
  //       })).then((value) {
  //         print('Add Product With BarCode: Returned Image URL:' + value.toString());
  //         setState(() {
  //           productImageURL = value.toString();
  //         });
  //       });
  //     }
  //   }
  // }

  Future<void> picksinglefile() async {
    FilePickerResult? result;

   result = await FilePicker.platform.pickFiles(  withData: true,
                                                  type: FileType.custom,
                                                  allowedExtensions: ['jpg', 'jpeg', 'pdf', 'docx', 'doc', 'txt'],
                                              );
    if (result != null) {
      PlatformFile file = result.files.first;

      if(kDebugMode)
        {
          print(file.name);
          print(file.bytes);
          print(file.size);
          print(file.extension);
          // print(file.path);
        }

        var fileBytes = file.bytes;
        // String filename = basename(result.files.single.name);
        String filename = file.name.toString();
        // // print(result.files.single.path);
        final metadata = SettableMetadata(contentType: "image/jpeg");
        if(kDebugMode)
          {
            print(filename);
            print(fileBytes);
            print(String.fromCharCodes(file.bytes as Iterable<int>));
          }

        final List<int> codeUnits = (String.fromCharCodes(fileBytes as Iterable<int>)).codeUnits;
        final Uint8List uint8List = Uint8List.fromList(codeUnits);

        FirebaseStorage.instance
            .ref()
            .child('images/' + filename)
            .putData(uint8List, metadata).then((taskSnapshot){
              print('Image upladed successfully');
              print(taskSnapshot);
              print(taskSnapshot.metadata);
              print(taskSnapshot.metadata?.fullPath!.toString());
            switch (taskSnapshot.state) {
              case TaskState.running:
                final progress =
                    100.0 * (taskSnapshot.bytesTransferred /
                        taskSnapshot.totalBytes);
                print("Upload is $progress% complete.");
                break;
              case TaskState.paused:
                print("Upload is paused.");
                break;
              case TaskState.canceled:
                print("Upload was canceled");
                break;
              case TaskState.error:
              // Handle unsuccessful uploads
                break;
              case TaskState.success:
                print('upload successful.');
                taskSnapshot.ref.getDownloadURL().then((value){
                  setState(() {
                    newProductImageURL = value.toString();
                  });
                  print(value.toString());
                  // uploadImageToFirebase();
                  // Navigator.of(context).pop(newProductImageURL);
                });
                break;
            }
        });

        //9
        // fs.Reference storageRef = fs.FirebaseStorage.instance.ref().child(
        //     '$dirpath$filename');
        //
        // final fs.UploadTask uploadTask = storageRef.putData(uploadfile);
        //
        // final fs.TaskSnapshot downloadUrl = await uploadTask;
        //
        // final String attchurl = (await downloadUrl.ref.getDownloadURL());
        //
        // await AttachmentService(orgid: orgID, orgname: orgName, projid: projID)
        //     .addattachmentobjs(objType, objID, attchdate, filename, attchurl);
    }
  }

  uploadImageToFirebase()
  {
  FirebaseDatabase.instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('products')
      .child(stockPositionProductSearchResult.productSKU.toString())
      .child('imageurl')
      .set( newProductImageURL)
      .then((value) {
  FirebaseDatabase.instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockPosition')
      .child(stockPositionProductSearchResult.productSKU.toString())
      .child('imageurl')
      .set( newProductImageURL)
      .then((value) {
  print(
  'stockPosition Node udpated successfully with New Image.');

  stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
  (
  stockPositionProductSearchResult
      .productName.toUpperCase(),
  stockPositionProductSearchResult
      .productPrice,
  stockPositionProductSearchResult.productSKU,
  stockPositionProductSearchResult
      .productBarCode.toString(),
  newProductImageURL,
  stockPositionProductSearchResult.productCategory
      .toUpperCase(),
  stockPositionProductSearchResult
      .productBrand.toUpperCase(),
  stockPositionProductSearchResult.productRecentStockOutwardDate,
  stockPositionProductSearchResult.productRecentStockOutwardTime,
  stockPositionProductSearchResult.productRecentStockOutwardTimeStamp,
  stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
  stockPositionProductSearchResult.productStockInwardTillDate,
  stockPositionProductSearchResult.productStockOutwardTillDate,
  stockPositionProductSearchResult.productRecentStockInwardDate,
  stockPositionProductSearchResult.productRecentStockInwardTime,
  stockPositionProductSearchResult.productRecentStockPositionResetDate,
  stockPositionProductSearchResult.productRecentStockPositionResetTime,
  stockPositionProductSearchResult.productRecentStockInwardQty,
      0,
      'N/A',
      'N/A',
    stockPositionProductSearchResult
        .productStatus.toUpperCase(),stockPositionProductSearchResult
      .productOnlineStatus.toUpperCase(),
  );


  stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] =
  l_stockPositionProductDetails;

  stockPositionProductDetailsList = [];
  stockPositionSKUToProductDetailsMap.forEach((key,
  value) {
  stockPositionProductDetailsList.add(value);
  });


  stockPositionProductSearchResult
      .productImageURL =
  newProductImageURL;
  print(
  'Product Update Options -> Change Image ->' +
  stockPositionProductSearchResult
      .productImageURL.toString());
  print(stockPositionProductSearchResult);

  imProductFound = true;
  newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
  Navigator.of(context).pop(null);
  Navigator.of(context).push<dynamic>(
  MaterialPageRoute<dynamic>(
  builder: (BuildContext context) {
  return InventoryManagerShowProductDetails();
  }
  )
  );

  // if(textBasedSearchResultList.length > 0)
  // {
  //   Navigator.of(context).pop();
  //   Navigator.of(context).push<dynamic>(
  //       MaterialPageRoute<dynamic>(
  //           builder:(BuildContext context){
  //             return InventoryManagerTextBasedProductLookup();
  //           }
  //       )
  //   );
  // }
  // else {
  //   imProductFound = true;
  //   Navigator.of(context).pop();
  //   Navigator.of(context).push<dynamic>(
  //       MaterialPageRoute<dynamic>(
  //           builder: (BuildContext context) {
  //             return ShowProductDetails();
  //           }
  //       )
  //   );
  // }


  // imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
  // imBarCodeSearchResultsMap[imSKUToUpdate] = l_productBasicDetails;
  //
  // imBarCodeSearchResults = [];
  // imBarCodeSearchResultsMap.forEach((key, value) {
  //   imBarCodeSearchResults.add(value);
  // });
  //
  // imProductSearchResult = l_productBasicDetails;
  // productUpdateInProgress = false;
  //
  // Navigator.of(context).pop();
  // Navigator.of(context).push<dynamic>(
  //     MaterialPageRoute<dynamic>(
  //         builder: (BuildContext context) {
  //           return ShowProductDetails();
  //         }
  //     )
  // );
  });
  });
}


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    // TODO: implement initState
    super.initState();
    print(stockPositionProductSearchResult);
    // algoliaReturnedProduct = imBarCodeSearchResultsMap[imSKUToUpdate];
    productImageURL = stockPositionProductSearchResult.productImageURL.toString();
    print(productImageURL);
    newProductImageURL = productImageURL;
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(localFolderButtonFocusNode);
    });
  }


  @override
  Widget build(BuildContext context) {
    AppBar appBar =  AppBar(
      automaticallyImplyLeading: false,
      title: const Text('DELETE PRODUCT',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.bold,
          color: Colors.white,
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
        if(localFolderButtonFocusNode.hasFocus)
          {
            FocusScope.of(context).requestFocus(productDatabaseButtonFocusNode);
            setState(() {

            });
          }
        if(productDatabaseButtonFocusNode.hasFocus)
          {
            FocusScope.of(context).requestFocus(confirmButtonFocusNode);
            setState(() {

            });
          }
        if(confirmButtonFocusNode.hasFocus)
          {
            FocusScope.of(context).requestFocus(localFolderButtonFocusNode);
            setState(() {

            });
          }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if(localFolderButtonFocusNode.hasFocus)
        {
          FocusScope.of(context).requestFocus(confirmButtonFocusNode);
          setState(() {

          });
        }
        if(productDatabaseButtonFocusNode.hasFocus)
        {
          FocusScope.of(context).requestFocus(localFolderButtonFocusNode);
          setState(() {

          });
        }
        if(confirmButtonFocusNode.hasFocus)
        {
          FocusScope.of(context).requestFocus(productDatabaseButtonFocusNode);
          setState(() {

          });
        }
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowRight)) {
        print('FocusScope:Arrow Key Down Pressed.');
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
        print('FocusScope:Arrow Key Up Pressed.');
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');

        if(inventoryManagerSearchMode)
        {
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder: (BuildContext context) {
                    return const TextBasedProductLookup();
                  })
          );
        }
        if(inventoryManagerSingleProductMode)
        {
          singleProductStockInwardQuantity = 0;
          stockInwardQuantityAvailable = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return InventoryManagerShowProductDetails();
              }));
        }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Handled');
        if (productDatabaseButtonFocusNode.hasFocus) {

          searchTextInput = '';
          searchTextInputTextEditingController.text = searchTextInput;
          stockPositionTextSearchResultList = [];
          stockPositionSKUToProductDetailsMap.forEach((key, value) {
            stockPositionTextSearchResultList.add(value);
          });

          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return AlgoliaSearchReturnProduct(title: 'KIRANAWALA');
              })).then((POSTextBasedProductLookupReturnedValue) {
            if (POSTextBasedProductLookupReturnedValue != null) {
              stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
              print(textBasedProductLookupResult);
                print('Selected Product For Image:(See Below)');
                print(textBasedProductLookupResult);
                print('Selected Image:' +
                    textBasedProductLookupResult.productImageURL);
                setState(() {
                  newProductImageURL =
                      textBasedProductLookupResult.productImageURL;
                });
            }
          });
        }
        if (localFolderButtonFocusNode.hasFocus )
          {
            picksinglefile();
          }
        if(confirmButtonFocusNode.hasFocus)
           uploadImageToFirebase();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
    Scaffold(
    appBar: AppBar(
    automaticallyImplyLeading: false,
    title: const Text('DELETE PRODUCT',
    style: TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    color: Colors.white,
    ),
    ),

    ),
    body: SingleChildScrollView(
          child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      border: Border.all(color:Colors.grey,)
                  ),
                  height:appBar.preferredSize.height * 9,
                  child:
                ElevatedButton(
                  style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.white)),
                  onPressed: (){
                    // picksinglefile();
                  },
                  child: Center(
                      child: Image.network(newProductImageURL,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          fit: BoxFit.contain)),
                ),),
                RawKeyboardListener(
                  focusNode: localFolderButtonFocusNode,
                  onKey: null,
                  child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                  border: Border.all(color:Colors.grey,),
                  color:Colors.blueGrey
                  ),
                  height:appBar.preferredSize.height * 2,
                  child:
                    ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor:  (localFolderButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.red):MaterialStateProperty.all(Colors.grey)),
                      ),
                      onPressed: (){
                        picksinglefile();
                        },
                      child: Center(
                       child: Text('SEARCH ON LOCAL DEVICE',style:TextStyle(
                         color:Colors.black
                       )),
                      ),
                    ),
                  ),
                ),

                RawKeyboardListener(
                  focusNode: productDatabaseButtonFocusNode,
                  onKey: null,
                  child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            border: Border.all(color:Colors.grey,),
                                color:(productDatabaseButtonFocusNode.hasFocus?Colors.red:Colors.blueGrey)
                        ),
                        height:appBar.preferredSize.height * 2,
                        child:
                        ElevatedButton(
                          style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.grey
                          )),
                          onPressed: (){
                            searchTextInput = '';
                            searchTextInputTextEditingController.text = searchTextInput;
                            stockPositionTextSearchResultList = [];
                            stockPositionSKUToProductDetailsMap.forEach((key, value) {
                              stockPositionTextSearchResultList.add(value);
                            });

                            pointOfSaleSearchMode = true;

                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute(builder: (BuildContext context) {
                                  return AlgoliaSearchReturnProduct(title: 'KIRANAWALA');
                                })).then((POSTextBasedProductLookupReturnedValue) {
                              if (POSTextBasedProductLookupReturnedValue != null) {
                                stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
                                print(textBasedProductLookupResult);
                                print('Selected Product For Image:(See Below)');
                                print(textBasedProductLookupResult);
                                print('Selected Image:' +
                                    textBasedProductLookupResult.productImageURL);
                                setState(() {
                                  newProductImageURL =
                                      textBasedProductLookupResult.productImageURL;
                                });
                              }
                            });
                          },
                          child: Center(
                            child: Text('SEARCH IN PRODUCT DATABASE',style:TextStyle(
                                color:Colors.black
                            )),
                          ),

                        )
                  ),
                ),
                RawKeyboardListener(
                  focusNode: confirmButtonFocusNode,
                  onKey: null,
                  child: Container(
                    height: appBar.preferredSize.height * 2,
                    decoration:BoxDecoration(
                        border: Border.all(color:Colors.grey,),
                        color:(confirmButtonFocusNode.hasFocus?Colors.red:Colors.blueGrey)
                    ),
                    padding: EdgeInsets.all(8),
                    child: ElevatedButton(
                      style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.grey)),
                      onPressed: (){
                        print('Updating product details with new image URL');
                        print(stockPositionProductSearchResult.productSKU.toString());
                        print(newProductImageURL);
                        uploadImageToFirebase();
                      },
                      child: Center(
                          child: Text('CONFIRM',style:TextStyle(color:Colors.black))
                      ),
                    ),
                  ),
                ),
              ]),
        ),
    ))
      );

  }
}
