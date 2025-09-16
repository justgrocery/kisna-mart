import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
// import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-show-upload-status.dart';
import 'package:ansimart/add-payment-request-stock-inward-amount.dart';
import 'package:ansimart/add-payment-select-supplier.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/request-grn-stock-inward-date-object.dart';
import 'package:ansimart/request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-grn-upload-status.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:file_picker/file_picker.dart';


import 'package:ansimart/add-grn-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-request-stock-inward-product-count.dart';
import 'package:ansimart/add-grn-select-supplier.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-date.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-date.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-select-supplier.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment-request-stock-inward-date.dart';
import 'package:ansimart/add-payment-select-payment-mode.dart';
import 'package:ansimart/add-payment-show-upload-status.dart';
import 'package:widget_zoom/widget_zoom.dart';

// import 'camera.dart';
import 'admin-home-page.dart';
import 'main.dart';
import 'package:image_picker/image_picker.dart';



class AddPayment extends StatefulWidget {
  const AddPayment({super.key});

  @override
  _AddPaymentState createState() => _AddPaymentState();
}

class _AddPaymentState extends State<AddPayment> {
  TextEditingController stockInwardAmountTextController = TextEditingController();
  TextEditingController supplierNameTextController = TextEditingController();
  String stockInwardDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();

  FocusNode stockInwardAmountTextFormFieldFocusNode = new FocusNode();
  FocusNode stockInwardAmountTextInputFieldFocusNode = new FocusNode();
  FocusNode confirmGRNDetailsButtonFocusNode = new FocusNode();

  FocusNode stockInwardAmountButtonFocusNode = new FocusNode();
  GlobalKey _stockInwardAmountButtonContainerKey = GlobalKey();

  FocusNode addPicturesFromCameraButtonFocusNode = new FocusNode();
  GlobalKey _addPicturesFromCameraButtonContainerKey = GlobalKey();

  FocusNode addPicturesFromGalleryButtonFocusNode = new FocusNode();
  GlobalKey _addPicturesFromGalleryButtonContainerKey = GlobalKey();

  GlobalKey _stockInwardDateContainerKey = GlobalKey();
  GlobalKey _confirmGRNDetailsContainerKey = GlobalKey();
  GlobalKey _supplierNameButtonContainerKey = GlobalKey();
  GlobalKey _paymentModeButtonContainerKey = GlobalKey();


  FocusNode stockInwardDateButtonFocusNode = new FocusNode();
  FocusNode supplierNameButtonFocusNode = new FocusNode();
  FocusNode paymentModeButtonFocusNode = new FocusNode();


  File? _imgFile;

  void TakeSnapshot() async {
    final ImagePicker picker = ImagePicker();
    final XFile? img = await picker.pickImage(
      source: ImageSource.camera, // alternatively, use ImageSource.gallery
      imageQuality: 100
    );
    if (img == null) return;
    print('Image Captured:' + img.path);

    imagePathListForPaymentUpload.add(img.path);
    imageFileListForPaymentUpload.add(File(img.path));

    setState(() {
      _imgFile = File(img.path); // convert it to a Dart:io file
    });
  }

  void pickFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? img = await picker.pickImage(
      source: ImageSource.gallery, // alternatively, use ImageSource.gallery
      imageQuality: 100
    );
    if (img == null) return;
    print('Image Selected:' + img.path);
    imagePathListForPaymentUpload.add(img.path);
    imageFileListForPaymentUpload.add(File(img.path));
    setState(() {
      _imgFile = File(img.path); // convert it to a Dart:io file
    });
  }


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

      // if(kDebugMode)
      //   {
      //     print(file.name);
      //     print(file.bytes);
      //     print(file.size);
      //     print(file.extension);
      //     if(!kIsWeb) {
      //       print(file.path);
      //     }
      //   }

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


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // takeSnapshot();
    // pickFromGallery();

    // availableCameras().then((value){
    //   cameras = value;
    //   // Get a specific camera from the list of available cameras.
    //   firstCamera = cameras.first;
    // });


    supplierNameTextController.text =  grnSupplierName;
    stockInwardAmountTextController.text = grnStockInwardAmount.toString();

    print('focusGRNSupplierNameButtonNode:' + focusGRNSupplierNameButtonNode.toString());
    print('focusGRNSupplierInvoiceIdNode:' + focusGRNSupplierInvoiceIdButtonNode.toString());
    print('focusGRNSupplierInvoiceAmountNode:' + focusGRNSupplierInvoiceAmountButtonNode.toString());
    print('focusGRNStockInwardAmountNode:' + focusGRNStockInwardAmountButtonNode.toString());
    print('focusGRNStockInwardProductCountNode:' + focusGRNStockInwardProductCountButtonNode.toString());
    print('focusGRNStockInwardItemQtyNode:' + focusGRNStockInwardItemQtyButtonNode.toString());
    print('focusGRNSupplierInvoiceDateButtonNode:' + focusGRNSupplierInvoiceDateButtonNode.toString());
    print('focusGRNStockInwardDateButtonNode:' + focusGRNStockInwardDateButtonNode.toString());
    print('focusConfirmGRNDetailsButtonNode:' + focusConfirmGRNDetailsButtonNode.toString());

    stockInwardAmountTextInputFieldFocusNode.addListener(() {
      if(stockInwardAmountTextInputFieldFocusNode.hasFocus) {
        stockInwardAmountTextController.selection = TextSelection(baseOffset: 0, extentOffset: stockInwardAmountTextController.text.length);
      }
    });

    if(focusGRNSupplierNameButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(supplierNameButtonFocusNode);
      });
    }
    if(focusGRNStockInwardAmountButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(stockInwardAmountButtonFocusNode);
      });
    }

    if(focusGRNStockInwardDateButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
      });
    }

    if(focusPaymentModeButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(paymentModeButtonFocusNode);
      });
    }

    if(focusConfirmGRNDetailsButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(confirmGRNDetailsButtonFocusNode);
      });
    }
    // imageListForPaymentUpload.add(File('assets/sounds/kiranawala.jpg'));
  }

  bool supplierInvoiceGRNUploadSuccessful = false;
  bool supplierInvoiceGRNUploading = false;


  @override
  Widget build(BuildContext context) {
    AppBar appBar=  AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.home),
        tooltip: 'Go Home',
        onPressed: () {
          Navigator.pop(context);
          Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
              builder:(BuildContext context){
                return AdminHomePage();
              }
            )
          );
        },
      ),
      title:Text('ADD PAYMENT'),
      centerTitle: true,

    );

        return FocusScope(
            autofocus: true,
            child: Focus(
              autofocus: true,
              canRequestFocus: true,
              onKey: (data, event) {
                print('addProductWithBarCode:data');
                print(data);
                print('addProductWithBarCode:event');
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

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceIdButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = true;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardAmountButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardAmountButtonFocusNode.hasFocus - > ' +
                            stockInwardAmountButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: stockInwardProductCountButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardDateButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: confirmGRNDetailsButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        confirmGRNDetailsButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: confirmGRNDetailsButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusPaymentModeButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;


                    FocusScope.of(context).requestFocus(
                        paymentModeButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (paymentModeButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: confirmGRNDetailsButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusPaymentModeButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = true;


                    FocusScope.of(context).requestFocus(
                        confirmGRNDetailsButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (confirmGRNDetailsButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmGRNDetailsButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierNameButtonFocusNode');

                    focusGRNSupplierNameButtonNode = true;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusPaymentModeButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierNameButtonFocusNode);
                    setState(() {

                    });
                  }

                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                  print('FocusScope:Arrow Key Down Pressed.');

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: confirmGRNDetailsButtonFocusNode');



                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        confirmGRNDetailsButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardAmountButtonFocusNode.hasFocus - > ' +
                            stockInwardAmountButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierInvoiceAmountButtonFocusNode');

                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierNameButtonNode = true;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierNameButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceDateButtonFocusNode');

                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = true;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardAmountButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (paymentModeButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmGRNDetailsButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: stockInwardDateButtonFocusNode');

                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusPaymentModeButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;


                    FocusScope.of(context).requestFocus(
                        stockInwardDateButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (confirmGRNDetailsButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmGRNDetailsButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: stockInwardDateButtonFocusNode');

                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusPaymentModeButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;


                    FocusScope.of(context).requestFocus(
                        paymentModeButtonFocusNode);
                    setState(() {

                    });
                  }


                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }
                // if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                //   print('FocusScope:Arrow Key UP Pressed.');
                //   if (getImageButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getImageButtonFocusNode.hasFocus - > ' +
                //             getBarCodeButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: stockInwardButtonFocusNode');
                //     FocusScope.of(context).requestFocus(addProductButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //
                //   if (getBarCodeButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getBarCodeButtonFocusNode.hasFocus - > ' +
                //             getBarCodeButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: stockInwardButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getImageButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getNameButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getNameButtonFocusNode.hasFocus - > ' +
                //             getNameButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeNameButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getBarCodeButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getPriceButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                //             getPriceButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changePriceButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getNameButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getCategoryButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                //             getCategoryButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: createDuplicateButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getPriceButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getBrandButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                //             getBrandButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeImageButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getCategoryButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (addProductButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                //             addProductButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeCategoryButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getBrandButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //
                //   print('FocusScope -> Focus ->arrowDown:Handled');
                //   return KeyEventResult.handled;
                // }

                if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                  print('FocusScope -> Focus ->Tab:Handled');

                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                  Navigator.of(context).pop();
                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                    event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                  print('FocusScope -> Focus ->Enter:Pressed');

                  if(stockInwardAmountButtonFocusNode.hasFocus)
                    {
                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                                return const AddPaymentRequestStockInwardAmount();
                              }));

                    }

                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus.toString());
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddPaymentRequestStockInwardDate();
                            }));
                  }

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddPaymentSelectSupplier();
                            }));
                  }

                  if (paymentModeButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> paymentModeButtonFocusNode.hasFocus - > ' +
                            paymentModeButtonFocusNode.hasFocus.toString());
                    Navigator.pop(context);
                    Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                      return AddPaymentSelectPaymentMode();
                    }));
                  }

                  if(confirmGRNDetailsButtonFocusNode.hasFocus)
                    {
                      print(
                          'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                              confirmGRNDetailsButtonFocusNode.hasFocus
                                  .toString());


                      print('Supplier Name:' + grnSupplierName.toString().toUpperCase());
                      print('Supplier Invoice Id:' + grnSupplierInvoiceId.toString());
                      print('Supplier Invoice Date:' + grnSupplierInvoiceDate.toString());
                      print('Stock Inward Date:' + grnStockInwardDate.toString());
                      print('Stock Inward GRN Id:' + grnStockInwardId.toString());
                      print('Stock Inward Amount:' + grnStockInwardAmount.toString());
                      print('Supplier Invoice Amount:' + grnSupplierInvoiceAmount.toString());
                      print('Stock Inward Product Count:' + grnStockInwardProductCount.toString());
                      print('Stock Inward Item Qty:' + grnStockInwardItemQty.toString());


                      FirebaseDatabase
                          .instance
                          .ref()
                          .child('dailyPayments')
                          .child(grnStockInwardId)
                          .set({
                        'receiverName': paymentReceiver.toUpperCase(),
                        'paymentId': paymentId.toString().toUpperCase(),
                        'paymentDate':paymentDate.toString().toUpperCase(),
                        'amountPaid':amountPaid,
                        'paymentMode':paymentMode,
                        'paymentRemarks':paymentRemarks,
                        'milliSecondsSinceEpoch': DateTime.now().millisecondsSinceEpoch / 1000
                      }).then((value) {
                        print('Payment uploaded successfully');
                        paymentList.add(
                          {
                            'receiverName': paymentReceiver.toUpperCase(),
                            'paymentId': paymentId.toString().toUpperCase(),
                            'paymentDate':paymentDate.toString().toUpperCase(),
                            'amountPaid':amountPaid,
                            'paymentMode':paymentMode,
                            'paymentRemarks':paymentRemarks,
                          }
                        );
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                          return AddPaymentShowUploadStatus();
                        }));
                      });
                    }
                }
                return KeyEventResult.ignored;
              },
              child:
              Scaffold(
            appBar: appBar,
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    height:appBar.preferredSize.height * 0.5,
                    child: Container(
                      child: Text('RECEIVER'),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: RawKeyboardListener(
                          focusNode:supplierNameButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_supplierNameButtonContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (supplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(supplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                    child: ElevatedButton(
                                        style: ButtonStyle(
                                            backgroundColor: (supplierNameButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                        ),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute<dynamic>(
                                                  builder: (BuildContext context) {
                                                    return const AddPaymentSelectSupplier();
                                                  }));
                                        },
                                        child: Text(paymentReceiver.toString(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold))))
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height * 0.5,
                    child: Container(
                      child: Text('AMOUNT PAID'),
                    ),
                  ),
                  SizedBox(
                  height:appBar.preferredSize.height,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: RawKeyboardListener(
                          focusNode:stockInwardAmountButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_stockInwardAmountButtonContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (stockInwardAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(stockInwardAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                    child: ElevatedButton(
                                        style: ButtonStyle(
                                            backgroundColor: (stockInwardAmountButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                        ),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute<dynamic>(
                                                  builder: (BuildContext context) {
                                                    return const AddPaymentRequestStockInwardAmount();
                                                  }));
                                        },
                                        child: Text(amountPaid.toString(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold))))
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height * 0.5,
                    child: Container(
                      child: Text('PAYMENT DATE'),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Container(
                      height: appBar.preferredSize.height,

                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode:stockInwardDateButtonFocusNode,
                            onKey: null,
                            child: Container(
                              key:_stockInwardDateContainerKey,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: (stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                                border: Border.all(color:(stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {
                                    // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                                    Navigator.of(context).pop(null);
                                    Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                      return AddPaymentRequestStockInwardDate();
                                    }));
                                    //     showDatePickerDialog(
                                    //     context: context,
                                    //     minDate: DateTime(2024, 06, 01),
                                    //     maxDate: DateTime.now(),
                                    //     ).then((value){
                                    //     print(value);
                                    //     DateTime? selectedDate = value;
                                    //     print(selectedDate.toString());
                                    //
                                    //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                                    //     print('SingleProductStockInward -> stockInwardDate ->');
                                    //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                                    //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                                    //     if (kDebugMode) {
                                    //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                                    //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                                    //     }
                                    //     setState(() {});
                                    // });
                                  },
                                  child: Text(paymentDate.toString(),
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.bold))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height * 0.5,
                    child: Container(
                      child: Text('PAYMENT MODE'),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Container(
                      height: appBar.preferredSize.height,

                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode:paymentModeButtonFocusNode,
                            onKey: null,
                            child: Container(
                              key:_paymentModeButtonContainerKey,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: (paymentModeButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                                border: Border.all(color:(paymentModeButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (paymentModeButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {
                                    // // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                                    Navigator.pop(context);
                                    Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                      return AddPaymentSelectPaymentMode();
                                    }));
                                    //     showDatePickerDialog(
                                    //     context: context,
                                    //     minDate: DateTime(2024, 06, 01),
                                    //     maxDate: DateTime.now(),
                                    //     ).then((value){
                                    //     print(value);
                                    //     DateTime? selectedDate = value;
                                    //     print(selectedDate.toString());
                                    //
                                    //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                                    //     print('SingleProductStockInward -> stockInwardDate ->');
                                    //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                                    //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                                    //     if (kDebugMode) {
                                    //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                                    //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                                    //     }
                                    //     setState(() {});
                                    // });
                                  },
                                  child: Text(paymentMode,
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.bold))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Container(
                      height: appBar.preferredSize.height,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode:addPicturesFromCameraButtonFocusNode,
                            onKey: null,
                            child: Container(
                              key:_addPicturesFromCameraButtonContainerKey,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: (confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                                border: Border.all(color:(confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (confirmGRNDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {

                                    // imageForPaymentUpload = new File('');
                                    // imageListForPaymentUpload = [];
                                    // Navigator.of(context).pop();
                                    // Navigator.of(context).push<dynamic>(
                                    //     MaterialPageRoute<dynamic>(
                                    //         builder:(BuildContext context){
                                    //           return TakePictureScreen(
                                    //             // Pass the appropriate camera to the TakePictureScreen widget.
                                    //             camera: firstCamera,
                                    //           );
                                    //         }
                                    //     )
                                    // );

                                    TakeSnapshot();
                                  },
                                  child: Text('TAKE A PHOTO',
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.bold))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Container(
                      height: appBar.preferredSize.height,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode:addPicturesFromGalleryButtonFocusNode,
                            onKey: null,
                            child: Container(
                              key:_addPicturesFromGalleryButtonContainerKey,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: (confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                                border: Border.all(color:(confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (confirmGRNDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {
                                    pickFromGallery();
                                  },
                                  child: Text('ADD PICS FROM GALLERY',
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.bold))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height * 6,
                    child: Container(
                      margin: EdgeInsets.all(8.0),
                      padding: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        border: Border.all(color:Colors.blueGrey),
                      ),
                      child:
                      ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: imagePathListForPaymentUpload.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Stack(
                              children:[
                                Container(
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .width,
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width,
                                  padding: EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                                    border: Border.all(color: Colors.blueGrey),
                                  ),
                                  child:WidgetZoom(
                                    heroAnimationTag: 'tag',
                                    zoomWidget: Image.file(
                                    File(imagePathListForPaymentUpload[index]),
                                  ),
                                )
                              ),

                                Positioned(
                                  top:0,
                                  left:0,
                                  child: Container(
                                decoration: new BoxDecoration(
                                shape: BoxShape.circle,
                                    color:Colors.white),
                                      child:IconButton(
                                        iconSize: 40.0,
                                    onPressed: (){
                                      print('Removing Image from upload list.');
                                      print('Image index:' + index.toString());
                                      imagePathListForPaymentUpload.removeAt(index);
                                      setState(() {

                                      });
                                    },
                                    icon:Icon(Icons.highlight_remove_outlined, color:Colors.red)
                                  )
                                )),
                              ]
                            );
                          }),

                    ),
                  ),
                  SizedBox(
                    height:appBar.preferredSize.height,
                    child: Container(
                      height: appBar.preferredSize.height,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode:confirmGRNDetailsButtonFocusNode,
                            onKey: null,
                            child: Container(
                              key:_confirmGRNDetailsContainerKey,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: (confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                                border: Border.all(color:(confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (confirmGRNDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {


                                    print('Supplier Name:' + grnSupplierName.toString().toUpperCase());
                                    print('Supplier Invoice Id:' + grnSupplierInvoiceId.toString());
                                    print('Supplier Invoice Date:' + grnSupplierInvoiceDate.toString());
                                    print('Stock Inward Date:' + grnStockInwardDate.toString());
                                    print('Stock Inward GRN Id:' + grnStockInwardId.toString());
                                    print('Stock Inward Amount:' + grnStockInwardAmount.toString());
                                    print('Supplier Invoice Amount:' + grnSupplierInvoiceAmount.toString());
                                    print('Stock Inward Product Count:' + grnStockInwardProductCount.toString());
                                    print('Stock Inward Item Qty:' + grnStockInwardItemQty.toString());




                                    if(imageFileListForPaymentUpload.length > 0) {
                                      imagePathListFromFirebaseStorage = [];
                                      imagesUploaded = 0;
                                      imageFileListForPaymentUpload.forEach((
                                          File imageFile) {
                                        print(imageFile.path);
                                        imageFile.readAsBytes().then((value) {
                                          Uint8List fileBytes = value;
                                          final List<int> codeUnits = (String
                                              .fromCharCodes(
                                              fileBytes as Iterable<int>))
                                              .codeUnits;
                                          final Uint8List uint8List = Uint8List
                                              .fromList(codeUnits);
                                          final metadata = SettableMetadata(
                                              contentType: "image/jpeg");
                                          String fileName = DateFormat(
                                              'yyyyMMddHHmmssSSS').format(
                                              DateTime.now()) + '.jpg';
                                          FirebaseStorage.instance
                                              .ref()
                                              .child('images/' + fileName)
                                              .putData(uint8List, metadata)
                                              .then((taskSnapshot) {
                                            print('Image upladed successfully');
                                            print(taskSnapshot);
                                            print(taskSnapshot.metadata);
                                            print(
                                                taskSnapshot.metadata?.fullPath!
                                                    .toString());
                                            switch (taskSnapshot.state) {
                                              case TaskState.running:
                                                final progress =
                                                    100.0 * (taskSnapshot
                                                        .bytesTransferred /
                                                        taskSnapshot
                                                            .totalBytes);
                                                print(
                                                    "Upload is $progress% complete.");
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
                                                taskSnapshot.ref
                                                    .getDownloadURL().then((
                                                    value) {
                                                  print(
                                                      'Image uploaded:' + value
                                                          .toString());
                                                  imagesUploaded =
                                                      imagesUploaded + 1;
                                                  imagePathListFromFirebaseStorage
                                                      .add(value.toString());
                                                  if (imagesUploaded ==
                                                      imagePathListForPaymentUpload
                                                          .length) {
                                                    print(
                                                        'All Images uploaded successfully');
                                                    FirebaseDatabase
                                                        .instance
                                                        .ref()
                                                        .child('stores')
                                                        .child(
                                                        'KIRANAWALA_STORE_11')
                                                        .child('dailyPayments')
                                                        .child(grnStockInwardId)
                                                        .set({
                                                      'receiverName': paymentReceiver
                                                          .toUpperCase(),
                                                      'paymentId': paymentId
                                                          .toString()
                                                          .toUpperCase(),

                                                      'paymentDate': paymentDate
                                                          .toString()
                                                          .toUpperCase(),
                                                      'amountPaid': amountPaid,
                                                      'paymentMode': paymentMode,
                                                      'paymentRemarks': paymentRemarks,
                                                      'uploadedImages': imagePathListFromFirebaseStorage,
                                                      'milliSecondsSinceEpoch': supplierPaymentDate.millisecondsSinceEpoch / 1000
                                                    }).then((value) {
                                                      print(
                                                          'Payment uploaded successfully');
                                                      Navigator.of(context).pop(
                                                          null);
                                                      Navigator
                                                          .of(context)
                                                          .push<dynamic>(
                                                          MaterialPageRoute<
                                                              dynamic>(
                                                              builder: (
                                                                  BuildContext context) {
                                                                return AddPaymentShowUploadStatus();
                                                              }));
                                                    });
                                                  }
                                                });
                                                break;
                                            }
                                          });
                                        });
                                      });
                                    }
                                    else
                                    {
                                      FirebaseDatabase
                                          .instance
                                          .ref()
                                          .child('stores')
                                          .child(
                                          'KIRANAWALA_STORE_11')
                                          .child('dailyPayments')
                                          .child(grnStockInwardId)
                                          .set({
                                        'receiverName': paymentReceiver
                                            .toUpperCase(),
                                        'paymentId': paymentId
                                            .toString()
                                            .toUpperCase(),

                                        'paymentDate': paymentDate
                                            .toString()
                                            .toUpperCase(),
                                        'amountPaid': amountPaid,
                                        'paymentMode': paymentMode,
                                        'paymentRemarks': paymentRemarks,
                                        'uploadedImages': imagePathListFromFirebaseStorage,
                                        'milliSecondsSinceEpoch': supplierPaymentDate
                                            .millisecondsSinceEpoch / 1000
                                      }).then((value) {
                                        print(
                                            'Payment uploaded successfully');
                                        Navigator.of(context).pop(
                                            null);
                                        Navigator
                                            .of(context)
                                            .push<dynamic>(
                                            MaterialPageRoute<
                                                dynamic>(
                                                builder: (
                                                    BuildContext context) {
                                                  return AddPaymentShowUploadStatus();
                                                }));
                                      });
                                    }
                                  },
                                  child: Text('ADD PAYMENT',
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.bold))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ))));
  }
}
