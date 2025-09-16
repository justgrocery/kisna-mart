import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/pos-android-show-customers.dart';
import 'package:ansimart/show-customers-old.dart';

import 'point-of-sale.dart';

class RequestCustomerDetails extends StatefulWidget {
  final String title = "KIRANAWALA";

  const RequestCustomerDetails({super.key});

  @override
  _RequestCustomerDetailsState createState() => _RequestCustomerDetailsState();
}

class _RequestCustomerDetailsState extends State<RequestCustomerDetails> {
  _RequestCustomerDetailsState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  bool customerDetailsUploading = false;
  bool customerDetailsUploaded = false;

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode customerMobileNumberInputFocusNode = new FocusNode();
  FocusNode customerMobileNumberTextFormFieldFocusNode = new FocusNode();

  FocusNode customerNameInputFocusNode = new FocusNode();
  FocusNode customerNameTextFormFieldFocusNode = new FocusNode();

  FocusNode customerAddressInputFocusNode = new FocusNode();
  FocusNode customerAddressTextFormFieldFocusNode = new FocusNode();

  String customerMobileNumber = '1234567890';
  String customerName = 'N/A';
  String customerAddress = 'N/A';

  TextEditingController customerMobileNumberInputTextEditingController = new TextEditingController();
  TextEditingController customerNameInputTextEditingController = new TextEditingController();
  TextEditingController customerAddressInputTextEditingController = new TextEditingController();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    customerDetailsUploading = false;
    customerDetailsUploaded = false;

    customerMobileNumber = '1234567890';
    customerMobileNumberInputTextEditingController.text = customerMobileNumber;

    customerName = 'N/A';
    customerNameInputTextEditingController.text = customerName;

    customerAddress = 'N/A';
    customerAddressInputTextEditingController.text = customerAddress;

    customerMobileNumberInputFocusNode.addListener(() {
      if(customerMobileNumberInputFocusNode.hasFocus) {
        customerMobileNumberInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: customerMobileNumberInputTextEditingController.text.length);
      }
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(customerMobileNumberInputFocusNode);
    });
  }

  @override
  void dispose() {
    // ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        onPressed: (){
          customerDetailsUploading = false;
          customerDetailsUploaded = false;
          customerMobileNumber = '1234567890';
          customerName = 'N/A';
          customerAddress = 'N/A';
          setState(() {

          });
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
    if(customerDetailsUploading)
    return
      Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child: Text(
                'Uploading Customer Details. Please wait',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          color: Colors.black,
                        ),
                      )
                     ),
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child: TextFormField(
                    focusNode: customerNameInputFocusNode,
                    controller: customerNameInputTextEditingController,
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
                      customerName = customerNameInputTextEditingController.text;
                    })
            ),
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 3,
                child: TextFormField(
                    focusNode: customerAddressInputFocusNode,
                    controller: customerAddressInputTextEditingController,
                    textCapitalization: TextCapitalization.characters,
                    keyboardType: TextInputType.text,
                    maxLines: 3,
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
                      customerAddress = customerAddressInputTextEditingController.text;
                    })
            ),
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 1,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: TextButton(
                    child:Text('CONFIRM',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 48.0,
                        backgroundColor: Colors.white,
                      ),),
                    onPressed:() {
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
    ]
    )
    );
    if(customerDetailsUploaded)
      return
        Scaffold(
          appBar: appBar,
            body: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child: Text(
                        'Customer Details Uploaded Successfully',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          color: Colors.black,
                        ),
                      )
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child: Text(customerMobileNumber,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.black,
                          ),
                        textAlign: TextAlign.center,
                         )
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child: Text(customerName,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      )
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child: Text(customerAddress,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      )
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: appBar.preferredSize.height * 1,
                    child: FittedBox(
                        fit: BoxFit.contain,
                        child: TextButton(
                            child:Text('GO BACK',
                              style: const TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 48.0,
                                backgroundColor: Colors.white,
                              ),),
                            onPressed:() {
                              customerDetailsUploading = false;
                              customerDetailsUploaded = false;
                              customerMobileNumber = '1234567890';
                              customerName = 'N/A';
                              customerAddress = 'N/A';
                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                                return POSAndroidShowCustomers();
                              }));

                              }
                        )
                    ),
                  ),
                   ]
                    ),
                  );
    else if(!customerDetailsUploaded && !customerDetailsUploading)
                return Scaffold(
                    body: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height,
                              child: TextFormField(
                                  focusNode: customerMobileNumberInputFocusNode,
                                  controller: customerMobileNumberInputTextEditingController,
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
                                    customerMobileNumber = customerMobileNumberInputTextEditingController.text;
                                  })
                          ),
                          SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height,
                              child: TextFormField(
                                  focusNode: customerNameInputFocusNode,
                                  controller: customerNameInputTextEditingController,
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
                                    customerName = customerNameInputTextEditingController.text;
                                  })
                          ),
                          SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height * 3,
                              child: TextFormField(
                                  focusNode: customerAddressInputFocusNode,
                                  controller: customerAddressInputTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.text,
                                  maxLines: 3,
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
                                    customerAddress = customerAddressInputTextEditingController.text;
                                  })
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: appBar.preferredSize.height * 1,
                            child: FittedBox(
                                fit: BoxFit.contain,
                                child: TextButton(
                                    child:Text('CONFIRM',
                                      style: const TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 48.0,
                                        backgroundColor: Colors.white,
                                      ),),
                                    onPressed:() {
                                      print('Entered Customer Details(See Below):');

                                      print('Customer Mobile Number:' + customerMobileNumber);
                                      print('Customer Name:' + customerName);
                                      print('Customer Address:' + customerAddress);
                                      if (
                                      customerMobileNumber != null &&
                                          customerMobileNumber != '1234567890' &&
                                          customerMobileNumber.length == 10 &&
                                          customerName != null &&
                                          customerName != 'N/A' &&
                                          customerName.length > 0 &&
                                          customerAddress != null &&
                                          customerAddress != 'N/A' &&
                                          customerAddress.length > 0
                                      ) {
                                        // // setState(() {
                                        // customerDetailsUploading = true;
                                        // // });
                                        print('Entered Customer Details(See Below):');

                                        print('Customer Mobile Number:' + customerMobileNumber);
                                        print('Customer Name:' + customerName);
                                        print('Customer Address:' + customerAddress);

                                        print('Address Confirmed. Saving to Store: ' + storeId.toString());

                                        FirebaseDatabase
                                            .instance
                                            .ref()
                                            .child('stores')
                                            .child(storeId.toUpperCase())
                                            .child('customerDetails')
                                            .child(customerMobileNumber.toString())
                                            .set(
                                            {
                                              'customerMobileNumber': customerMobileNumber,
                                              'customerName': customerName,
                                              'customerAddress': customerAddress,
                                            }).then((result) {
                                          print('Customer Details uploaded successfully');
                                          print('customerDetailsUploading:' + customerDetailsUploading.toString());
                                          print('customerDetailsUploaded:' + customerDetailsUploaded.toString());
                                          customerDetailsUploading = false;
                                          customerDetailsUploaded = true;
                                          setState(() {

                                          });
                                          // print('Stock Inward/Outward Till Date Updated Successfully!!');
                                        }).catchError((onError) {
                                          print('Customer Details uploaded successfully');
                                          print('customerDetailsUploading:' + customerDetailsUploading.toString());
                                          print('customerDetailsUploaded:' + customerDetailsUploaded.toString());
                                          customerDetailsUploading = false;
                                          customerDetailsUploaded = false;
                                          setState(() {

                                          });
                                          // print('Stock Inward/Outward Till Date Could NOT be updated. Try Again Later!!');
                                        });
                                      }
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
                        ]
                    )
                );
    else return Container();
  }
}
