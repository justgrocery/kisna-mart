import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/show-customer-invoice-summary.dart';
import 'package:ansimart/main.dart';

class ShowInvoicesRequestCustomerMobileNumber extends StatefulWidget {
  @override
  _ShowInvoicesRequestCustomerMobileNumberState createState() => _ShowInvoicesRequestCustomerMobileNumberState();
}

class _ShowInvoicesRequestCustomerMobileNumberState extends State<ShowInvoicesRequestCustomerMobileNumber> {
  TextEditingController productNameTextController = TextEditingController();

  FocusNode productNameTextFormFieldFocusNode = new FocusNode();
  FocusNode productNameTextInputFieldFocusNode = new FocusNode();

  String inputValue = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    print('ProductUpdateRequestName: SKU' + stockPositionProductSearchResult.productSKU.toString() );
    print('ProductUpdateRequestName: NAME' + stockPositionProductSearchResult.productName);
    productNameTextController.text = stockPositionProductSearchResult.productName;
  }

  getInvoicesForCustomer(String customerMobileNumber)
  {
    setState(() {
      retrievingCustomerInvoices = true;
    });

    print('ShowCustomers -> getInvoicesForCustomers -> Entered Mobile Number:' + customerMobileNumber);

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('customerDetails')
        .child(customerMobileNumber)
        .get()
        .then((databaseSnapshot) {
          if (databaseSnapshot.value != null) {
            selectedCustomerDetails = databaseSnapshot.value as Map<String, dynamic>;
            print('ShowInvoicesRequestCustomerMobileNumber -> getInvoicesForCustomer -> customerDetails');
            print(selectedCustomerDetails);

            FirebaseDatabase
                .instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('stockOutwardInvoicesByCustomer')
                .child(customerMobileNumber)
                .once()
                .then((DatabaseEvent databaseEvent) {
              if (databaseEvent != null && databaseEvent.snapshot.value != null) {
                // print(databaseEvent.snapshot.value);

                customerInvoiceMap =
                databaseEvent.snapshot.value as Map<String, dynamic>;
                // print('Customer Invoice Map:(See Below)');
                // print(customerInvoiceMap);
                // print(selectedCustomerDetails);
                print('No. Of Invoices:' + customerInvoiceMap.length.toString());
                retrievingCustomerInvoices = false;

                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return ShowCustomerInvoiceSummary();
                    }));
              }
            });
      }
      else {
        print('No Customers Found!!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    {
      AppBar appBar = AppBar(
        automaticallyImplyLeading: false,
        title:Text('CUSTOMER INVOICE HISTORY',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
            fontSize: 18.0,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      );
      return  WillPopScope(
          onWillPop: () async {
          return false;
      },
        child: Scaffold(
            appBar:appBar,
            body:
            (retrievingCustomerInvoices)?
            Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                      alignment: Alignment.center,
                      child:Text('LOADING PURCHASE SUMMARY.....',
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          backgroundColor: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      )
                  )]



            ):
            Container(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Container(
                          width:MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Colors.grey
                          ),
                          child: Text('REGISTERED MOBILE NUMBER',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 24.0,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: appBar.preferredSize.height * 2,
                            child: RawKeyboardListener(
                                onKey: (key) {
                                  print(key);
                                  print(key.data);
                                  print(key.runtimeType.toString());
                                  print(key.logicalKey.keyId);
                                  print(key.logicalKey.keyLabel);
                                  if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                                    if(key.logicalKey.keyLabel == 'Arrow Down')
                                    {
                                      print('Arrow Down Pressed');
                                    }
                                    if(key.logicalKey.keyLabel == 'Arrow Up')
                                    {
                                      print('Arrow Up Pressed');
                                    }
                                    if(key.logicalKey.keyLabel == 'Escape')
                                    {
                                      print('Escape Pressed');
                                    }
                                  }
                                },
                                focusNode: productNameTextFormFieldFocusNode,
                                child: TextFormField(
                                    focusNode: productNameTextInputFieldFocusNode,
                                    controller: productNameTextController,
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
                                        inputValue = value;
                                    },
                                  onFieldSubmitted: (value){
                                    print('Entered Text For Mobile Number :' + productNameTextController.text);
                                    if(productNameTextController.text != null && productNameTextController.text != '' && productNameTextController.text.length == 10)
                                    {
                                      print('Registered Mobile Number:' + productNameTextController.text);
                                      getInvoicesForCustomer(productNameTextController.text.toString());
                                    }
                                    else
                                      {
                                        print('Entered Mobile Number INVALID');
                                      }
                                  }
                                ))),
                      ],
                    ),

                    Container(
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                          // color: Colors.blue,
                          onPressed: () {
                            print('Entered Text For Mobile Number :' + productNameTextController.text);
                            if(productNameTextController.text != null && productNameTextController.text != '' && productNameTextController.text.length == 10)
                            {
                              print('Registered Mobile Number:' + productNameTextController.text);
                              getInvoicesForCustomer(productNameTextController.text.toString());
                            }
                            else
                            {
                              print('Entered Mobile Number INVALID');
                            }
                          },
                          child: Text('CONFIRM',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.blueGrey,
                              ))),
                    )
                  ],
                ))),
      );
    }
  }
}
