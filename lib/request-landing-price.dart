import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'single-product-stock-inward.dart';
import 'main.dart';

// class AddProductRequestPrice extends StatefulWidget {
//   const AddProductRequestPrice({super.key});
//
//   @override
//   _AddProductRequestPriceState createState() => _AddProductRequestPriceState();
// }
//
// class _AddProductRequestPriceState extends State<AddProductRequestPrice> {
//   String inputValue = '';
//   TextEditingController productPriceTextController =  TextEditingController();
//


class RequestLandingPrice extends StatefulWidget {

  const RequestLandingPrice({super.key});

  @override
  _RequestLandingPriceState createState() => _RequestLandingPriceState();
}

class _RequestLandingPriceState extends State<RequestLandingPrice> {


  FocusNode grossTotalPriceTextFieldFocusNode = new FocusNode();
  FocusNode grossTotalPriceInputTextFieldFocusNode = new FocusNode();

  FocusNode grossUnitPriceTextFieldFocusNode = new FocusNode();
  FocusNode grossUnitPriceInputTextFieldFocusNode = new FocusNode();

  FocusNode schemeDiscountTextFieldFocusNode = new FocusNode();
  FocusNode schemeDiscountInputTextFieldFocusNode = new FocusNode();

  FocusNode schemeDiscountAsPercentageTextFieldFocusNode = new FocusNode();
  FocusNode schemeDiscountAsPercentageInputTextFieldFocusNode = new FocusNode();

  FocusNode sgstSlabTextFieldFocusNode = new FocusNode();
  FocusNode sgstSlabInputTextFieldFocusNode = new FocusNode();

  FocusNode cgstSlabTextFieldFocusNode = new FocusNode();
  FocusNode cgstSlabInputTextFieldFocusNode = new FocusNode();

  FocusNode igstSlabTextFieldFocusNode = new FocusNode();
  FocusNode igstSlabInputTextFieldFocusNode = new FocusNode();

  FocusNode cessSlabTextFieldFocusNode = new FocusNode();
  FocusNode cessSlabInputTextFieldFocusNode = new FocusNode();

  FocusNode taxableAmountTextFieldFocusNode = new FocusNode();
  FocusNode taxableAmountInputTextFieldFocusNode = new FocusNode();

  FocusNode landingPriceTextFieldFocusNode = new FocusNode();
  FocusNode landingPriceInputTextFieldFocusNode = new FocusNode();

  FocusNode confirmInputDetailsButtonFocusNode = new FocusNode();

  FocusNode confirmLandingPriceButtonFocusNode = new FocusNode();
  //
  // FocusNode grossTotalPriceTextFieldFocusNode = new FocusNode();
  // FocusNode grossTotalPriceInputTextFieldFocusNode = new FocusNode();
  //
  // FocusNode grossUnitPriceTextFieldFocusNode = new FocusNode();
  // FocusNode grossUnitPriceInputTextFieldFocusNode = new FocusNode();
  //
  // FocusNode grossTotalPriceTextFieldFocusNode = new FocusNode();
  // FocusNode grossTotalPriceInputTextFieldFocusNode = new FocusNode();
  //
  // FocusNode grossUnitPriceTextFieldFocusNode = new FocusNode();
  // FocusNode grossUnitPriceInputTextFieldFocusNode = new FocusNode();


  String inputValue = '';


  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    singleProductStockInwardSGSTSlab  = 0;
    singleProductStockInwardCGSTSlab  = 0;
    singleProductStockInwardIGSTSlab  = 0;
    singleProductStockInwardCESSSlab  = 0;

    singleProductStockInwardSGSTAmount = 0;
    singleProductStockInwardCGSTAmount = 0;
    singleProductStockInwardIGSTAmount = 0;
    singleProductStockInwardCESSAmount = 0;

    singleProductStockInwardSGSTUnitAmount = 0;
    singleProductStockInwardCGSTUnitAmount = 0;
    singleProductStockInwardIGSTUnitAmount = 0;
    singleProductStockInwardCESSUnitAmount = 0;

    singleProductStockInwardTaxableAmount = 0;
    singleProductStockInwardTaxableUnitPrice = 0;

    singleProductStockInwardGrossTotalAmount = 0;
    singleProductStockInwardGrossUnitPrice = 0;

    singleProductStockInwardSchemeDiscount = 0;
    singleProductStockInwardSchemeDiscountAsPercentage = 0;

    singleProductStockInwardLandingPrice = 0;
    singleProductStockInwardUnitLandingPrice = 0;

    singleProductStockInwardTotalGSTAmount = 0;
    singleProductStockInwardTotalGSTUnitAmount = 0;

    singleProductStockInwardLandingPrice = double.parse(productSearchResult.productPrice.toString());
    singleProductStockInwardGrossUnitPrice = double.parse(productSearchResult.productPrice.toString());
    singleProductStockInwardGrossTotalAmount = double.parse(productSearchResult.productPrice.toString()) * singleProductStockInwardQuantity;
    singleProductStockInwardTaxableAmount = double.parse(productSearchResult.productPrice.toString()) * singleProductStockInwardQuantity;

    grossUnitPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();
    inwardQuantityInputTextEditingController.text = singleProductStockInwardQuantity.toString();
    grossUnitPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();
    grossTotalPriceInputTextEditingController.text = singleProductStockInwardGrossTotalAmount.toString();

    schemeDiscountAsPercentageInputTextEditingController.text = '0.0';
    schemeDiscountInputTextEditingController.text = '0.0';

    taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
    cgstSlabInputTextEditingController.text = cgstSlab;
    sgstSlabInputTextEditingController.text = sgstSlab;
    igstSlabInputTextEditingController.text = igstSlab;
    cessSlabInputTextEditingController.text = cessSlab;
    landingPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();

    grossTotalPriceInputTextFieldFocusNode.addListener(() {
      if (grossTotalPriceInputTextFieldFocusNode.hasFocus) {
        grossTotalPriceInputTextEditingController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: grossTotalPriceInputTextEditingController.text
                .length);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      FocusScope.of(context).requestFocus(grossTotalPriceInputTextFieldFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      title: const Text(
          'LANDING PRICE',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14.0,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          )
      ),
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon:Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: (){
          Navigator.of(context).pop(null);
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return UpdateProductDetails();
//                }));
        },
      ),
    );

    return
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
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
        Navigator.of(context).pop(null);
        // return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('confirmInputDetailsButtonFocusNode.hasFocus:' + confirmInputDetailsButtonFocusNode.hasFocus.toString());
        print('confirmLandingPriceButtonFocusNode.hasFocus:' + confirmLandingPriceButtonFocusNode.hasFocus.toString());
        if(confirmInputDetailsButtonFocusNode.hasFocus) {
          print('RequestNumber -> FocusScope -> Focus -> Enter -> Handled');
          print('RequestLandingPrice:Gross Unit Price' +
              singleProductStockInwardGrossUnitPrice.toString());
          print('RequestLandingPrice:Gross Unit Price' +
              singleProductStockInwardGrossTotalAmount.toString());
          print('RequestLandingPrice:Scheme Discount' +
              singleProductStockInwardSchemeDiscount.toString());
          print('RequestLandingPrice:Scheme Discount As Percentage' +
              singleProductStockInwardSchemeDiscountAsPercentage.toString());
          print('RequestLandingPrice:Taxable Unit Price' +
              singleProductStockInwardTaxableUnitPrice.toString());
          print('RequestLandingPrice:Qty' +
              singleProductStockInwardQuantity.toString());
          print('RequestLandingPrice:CGST:' +
              singleProductStockInwardCGSTSlab.toString());
          print('RequestLandingPrice:SGST:' +
              singleProductStockInwardSGSTSlab.toString());
          print('RequestLandingPrice:IGST:' +
              singleProductStockInwardIGSTSlab.toString());
          print('RequestLandingPrice:CESS:' +
              singleProductStockInwardCESSSlab.toString());
          print('RequestLandingPrice:CGST Value:' +
              (singleProductStockInwardGrossTotalAmount *
                  singleProductStockInwardCGSTSlab / 100).toString());
          print('RequestLandingPrice:SGST Value:' +
              (singleProductStockInwardGrossTotalAmount *
                  singleProductStockInwardSGSTSlab / 100).toString());
          print('RequestLandingPrice:IGST Value:' +
              (singleProductStockInwardGrossTotalAmount *
                  singleProductStockInwardIGSTSlab / 100).toString());
          print('RequestLandingPrice:CESS Value:' +
              (singleProductStockInwardGrossTotalAmount *
                  singleProductStockInwardCESSSlab / 100).toString());

          taxableAmountInputTextEditingController.text =
              singleProductStockInwardTaxableAmount.toString();

          singleProductStockInwardTaxableAmount =
              singleProductStockInwardGrossTotalAmount -
                  singleProductStockInwardSchemeDiscount;
          singleProductStockInwardTaxableUnitPrice =
              singleProductStockInwardTaxableAmount /
                  singleProductStockInwardQuantity;

          singleProductStockInwardLandingPrice =
              (singleProductStockInwardTaxableAmount) +
                  (singleProductStockInwardTaxableAmount *
                      singleProductStockInwardCGSTSlab / 100) +
                  (singleProductStockInwardTaxableAmount *
                      singleProductStockInwardSGSTSlab / 100) +
                  (singleProductStockInwardTaxableAmount *
                      singleProductStockInwardIGSTSlab / 100) +
                  (singleProductStockInwardTaxableAmount *
                      singleProductStockInwardCESSSlab / 100);
          landingPriceInputTextEditingController.text =
              singleProductStockInwardLandingPrice.toString();
          print(singleProductStockInwardLandingPrice.toString());
          singleProductStockInwardUnitLandingPrice =
              singleProductStockInwardLandingPrice /
                  singleProductStockInwardQuantity;
          FocusScope.of(context).requestFocus(landingPriceInputTextFieldFocusNode);
        }
        if(confirmLandingPriceButtonFocusNode.hasFocus)
          {
            if(double.parse(singleProductStockInwardLandingPrice.toString()) > 0) {
              Navigator.of(context).pop(
                  singleProductStockInwardUnitLandingPrice);
            }
          }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
      Scaffold(
       appBar:appBar,
          body:
          SingleChildScrollView(
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[

                  Container(
                    child:Text('INWARD QUANTITY'),
                  ),
                  Container(
                    child:Text(singleProductStockInwardQuantity.toString()),
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:inwardQuantityTextController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         // if(!grossUnitPriceEntered)
//                         // {
//                         singleProductStockInwardGrossUnitPrice = (double.parse(grossTotalPriceTextController.text.toString()) / double.parse(inwardQuantityTextController.text.toString()));
//                         grossUnitPriceTextController.text = singleProductStockInwardGrossUnitPrice.toString();
//                         singleProductStockInwardGrossUnitPrice = double.parse(singleProductStockInwardGrossUnitPrice.toString());
//
//                         singleProductStockInwardTaxableAmount = (double.parse(grossUnitPriceTextController.text.toString()) * double.parse(inwardQuantityTextController.text.toString()));
//                         singleProductStockInwardTaxableUnitPrice = (double.parse(singleProductStockInwardTaxableAmount.toString()) / double.parse(inwardQuantityTextController.text.toString()));
//                         taxableAmountTextController.text = singleProductStockInwardTaxableAmount.toString();
//                         // }
//                         // else
//                         // {
//                         //   grossTotalPrice = (double.parse(grossUnitPriceTextController.text.toString()) * double.parse(inwardQuantityTextController.text.toString())).toString();
//                         //   grossTotalPriceTextController.text = grossTotalPrice;
//                         //   singleProductStockInwardGrossUnitPrice = double.parse(grossUnitPrice);
//                         // }
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('GROSS TOTAL PRICE'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: grossTotalPriceTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: grossTotalPriceInputTextFieldFocusNode,
                            controller: grossTotalPriceInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                          keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              inputValue = value;
                              singleProductStockInwardGrossTotalAmount = double.parse(value.toString());
                              singleProductStockInwardTaxableAmount = double.parse(value.toString());
                              taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
                              singleProductStockInwardGrossUnitPrice = (double.parse(value.toString()) / singleProductStockInwardQuantity);
                              singleProductStockInwardTaxableUnitPrice = (double.parse(singleProductStockInwardTaxableAmount.toString()) / singleProductStockInwardQuantity);
                              grossUnitPriceInputTextEditingController.text = singleProductStockInwardGrossUnitPrice.toString();
                              FocusScope.of(context).requestFocus(grossUnitPriceInputTextFieldFocusNode);
                            }
                        ),
                      )
                  ),
                  Container(
                    child:Text('GROSS UNIT PRICE'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: grossUnitPriceTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: grossUnitPriceInputTextFieldFocusNode,
                            controller: grossUnitPriceInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                            keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              inputValue = value;
                              singleProductStockInwardGrossUnitPrice = double.parse(value.toString());
                              singleProductStockInwardGrossTotalAmount = (double.parse(value.toString()) * singleProductStockInwardQuantity);
                              grossTotalPriceInputTextEditingController.text = singleProductStockInwardGrossTotalAmount.toString();

                              singleProductStockInwardTaxableAmount = singleProductStockInwardGrossTotalAmount;
                              taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();

                              singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
                              FocusScope.of(context).requestFocus(schemeDiscountAsPercentageInputTextFieldFocusNode);

                            }
                        ),
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:grossUnitPriceTextController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         singleProductStockInwardGrossUnitPrice = double.parse(value.toString());
//                         singleProductStockInwardGrossTotalAmount = (double.parse(value.toString()) * singleProductStockInwardQuantity);
//                         grossTotalPriceTextController.text = singleProductStockInwardGrossTotalAmount.toString();
//
//                         singleProductStockInwardTaxableAmount = singleProductStockInwardGrossTotalAmount;
//                         taxableAmountTextController.text = singleProductStockInwardTaxableAmount.toString();
//
//                         singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('SCHEME DISCOUNT (%)'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: schemeDiscountAsPercentageTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: schemeDiscountAsPercentageInputTextFieldFocusNode,
                            controller: schemeDiscountAsPercentageInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                            keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              singleProductStockInwardSchemeDiscountAsPercentage = double.parse(value.toString());
                              singleProductStockInwardSchemeDiscount = double.parse(singleProductStockInwardGrossUnitPrice.toString()) * singleProductStockInwardQuantity * singleProductStockInwardSchemeDiscountAsPercentage / 100;
                              singleProductStockInwardTaxableAmount = double.parse(singleProductStockInwardGrossTotalAmount.toString()) - singleProductStockInwardSchemeDiscount;
                              singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
                              taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
                              schemeDiscountInputTextEditingController.text = singleProductStockInwardSchemeDiscount.toString();
                              FocusScope.of(context).requestFocus(schemeDiscountInputTextFieldFocusNode);

                            }
                        ),
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:schemeDiscountAsPercentageInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         singleProductStockInwardSchemeDiscountAsPercentage = double.parse(value.toString());
//                         singleProductStockInwardSchemeDiscount = double.parse(singleProductStockInwardGrossUnitPrice.toString()) * singleProductStockInwardQuantity * singleProductStockInwardSchemeDiscountAsPercentage / 100;
//                         singleProductStockInwardTaxableAmount = double.parse(singleProductStockInwardGrossTotalAmount.toString()) - singleProductStockInwardSchemeDiscount;
//                         singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
//                         taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
//                         schemeDiscountInputTextEditingController.text = singleProductStockInwardSchemeDiscount.toString();
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('SCHEME DISCOUNT (AMOUNT)'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: schemeDiscountTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: schemeDiscountInputTextFieldFocusNode,
                            controller: schemeDiscountInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                            keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              singleProductStockInwardSchemeDiscount = double.parse(value.toString());
                              // singleProductStockInwardSchemeDiscount = double.parse(grossUnitPrice) * double.parse(inwardQuantityTextController.toString()) * singleProductStockInwardSchemeDiscountAsPercentage / 100;
                              singleProductStockInwardTaxableAmount = double.parse(singleProductStockInwardGrossTotalAmount.toString()) - singleProductStockInwardSchemeDiscount;
                              singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
                              taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
                              FocusScope.of(context).requestFocus(taxableAmountInputTextFieldFocusNode);

                            }
                        ),
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:schemeDiscountInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         singleProductStockInwardSchemeDiscount = double.parse(value.toString());
//                         // singleProductStockInwardSchemeDiscount = double.parse(grossUnitPrice) * double.parse(inwardQuantityTextController.toString()) * singleProductStockInwardSchemeDiscountAsPercentage / 100;
//                         singleProductStockInwardTaxableAmount = double.parse(singleProductStockInwardGrossTotalAmount.toString()) - singleProductStockInwardSchemeDiscount;
//                         singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
//                         taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('TAXABLE AMOUNT'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: taxableAmountTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: taxableAmountInputTextFieldFocusNode,
                            controller: taxableAmountInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                            keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              singleProductStockInwardTaxableAmount = double.parse(value.toString());
                              singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;

                              singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                  singleProductStockInwardSGSTAmount +
                                  singleProductStockInwardIGSTAmount +
                                  singleProductStockInwardCESSAmount;

                              singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                  singleProductStockInwardSGSTUnitAmount +
                                  singleProductStockInwardIGSTUnitAmount +
                                  singleProductStockInwardCESSUnitAmount;

                              FocusScope.of(context).requestFocus(cgstSlabInputTextFieldFocusNode);

                            }
                        ),
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:taxableAmountInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         singleProductStockInwardTaxableAmount = double.parse(value.toString());
//                         singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('CGST'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      Row(
                        children: [
                          Expanded(
                            child: RawKeyboardListener(
                              onKey:null,
                              focusNode: cgstSlabTextFieldFocusNode,
                              child: TextFormField(
                                  focusNode: cgstSlabInputTextFieldFocusNode,
                                  controller: cgstSlabInputTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.number,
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
                                  onFieldSubmitted: (value) {
                                    inputValue = value;
                                    singleProductStockInwardCGSTSlab = double.parse(cgstSlabInputTextEditingController.text.toString());
                                    singleProductStockInwardCGSTAmount = singleProductStockInwardCGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;
                                    singleProductStockInwardCGSTUnitAmount = singleProductStockInwardCGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;

                                    singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                        singleProductStockInwardSGSTAmount +
                                        singleProductStockInwardIGSTAmount +
                                        singleProductStockInwardCESSAmount;

                                    singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                        singleProductStockInwardSGSTUnitAmount +
                                        singleProductStockInwardIGSTUnitAmount +
                                        singleProductStockInwardCESSUnitAmount;

                                    setState(() {

                                    });
                                    FocusScope.of(context).requestFocus(sgstSlabInputTextFieldFocusNode);
                                  }
                              ),
                            ),
                          ),
                          Expanded(
                            child:Text(singleProductStockInwardCGSTUnitAmount.toStringAsFixed(2),
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.black,
                              ),)
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardCGSTAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),
                              )
                          )
                        ],
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:cgstSlabInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         singleProductStockInwardCGSTSlab = double.parse(cgstSlabInputTextEditingController.text.toString());
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('SGST'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      Row(
                        children: [
                          Expanded(
                            child: RawKeyboardListener(
                              onKey:null,
                              focusNode: sgstSlabTextFieldFocusNode,
                              child: TextFormField(
                                  focusNode: sgstSlabInputTextFieldFocusNode,
                                  controller: sgstSlabInputTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.number,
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
                                  onFieldSubmitted: (value) {
                                    inputValue = value;
                                    singleProductStockInwardSGSTSlab = double.parse(sgstSlabInputTextEditingController.text.toString());

                                    singleProductStockInwardSGSTUnitAmount = singleProductStockInwardSGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                    singleProductStockInwardSGSTAmount = singleProductStockInwardSGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;

                                    singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                        singleProductStockInwardSGSTAmount +
                                        singleProductStockInwardIGSTAmount +
                                        singleProductStockInwardCESSAmount;

                                    singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                        singleProductStockInwardSGSTUnitAmount +
                                        singleProductStockInwardIGSTUnitAmount +
                                        singleProductStockInwardCESSUnitAmount;

                                    singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                        singleProductStockInwardSGSTAmount +
                                        singleProductStockInwardIGSTAmount +
                                        singleProductStockInwardCESSAmount;

                                    singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                        singleProductStockInwardSGSTUnitAmount +
                                        singleProductStockInwardIGSTUnitAmount +
                                        singleProductStockInwardCESSUnitAmount;

                                    setState(() {

                                    });

                                    FocusScope.of(context).requestFocus(igstSlabInputTextFieldFocusNode);

                                  }
                              ),
                            ),
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardSGSTUnitAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),)
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardSGSTAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),
                              )
                          )
                        ],
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:sgstSlabInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         singleProductStockInwardSGSTSlab = double.parse(sgstSlabInputTextEditingController.text.toString());
//
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('IGST'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      Row(
                        children: [
                          Expanded(
                            child: RawKeyboardListener(
                              onKey:null,
                              focusNode: igstSlabTextFieldFocusNode,
                              child: TextFormField(
                                  focusNode: igstSlabInputTextFieldFocusNode,
                                  controller: igstSlabInputTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.number,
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
                                  onFieldSubmitted: (value) {
                                    inputValue = value;
                                    igstSlab = igstSlabInputTextEditingController.text;
                                    singleProductStockInwardIGSTSlab = double.parse(igstSlabInputTextEditingController.text.toString());

                                    singleProductStockInwardIGSTUnitAmount = singleProductStockInwardIGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                    singleProductStockInwardIGSTAmount = singleProductStockInwardIGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;

                                    singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                        singleProductStockInwardSGSTAmount +
                                        singleProductStockInwardIGSTAmount +
                                        singleProductStockInwardCESSAmount;

                                    singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                        singleProductStockInwardSGSTUnitAmount +
                                        singleProductStockInwardIGSTUnitAmount +
                                        singleProductStockInwardCESSUnitAmount;

                                    setState(() {

                                    });

                                    FocusScope.of(context).requestFocus(cessSlabInputTextFieldFocusNode);

                                  }
                              ),
                            ),
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardIGSTUnitAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),)
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardIGSTAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),
                              )
                          )
                        ],
                      )
                  ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:igstSlabInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         igstSlab = igstSlabInputTextEditingController.text;
//                         singleProductStockInwardIGSTSlab = double.parse(igstSlabInputTextEditingController.text.toString());
//
//                       },
//                     ),
//                   ),
                  Container(
                    child:Text('CESS'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      Row(
                        children: [
                          Expanded(
                            child: RawKeyboardListener(
                              onKey:null,
                              focusNode: cessSlabTextFieldFocusNode,
                              child: TextFormField(
                                  focusNode: cessSlabInputTextFieldFocusNode,
                                  controller: cessSlabInputTextEditingController,
                                  textCapitalization: TextCapitalization.characters,
                                  keyboardType: TextInputType.number,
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
                                  onFieldSubmitted: (value) {
                                    inputValue = value;
                                    cessSlab = cessSlabInputTextEditingController.text;
                                    singleProductStockInwardCESSSlab = double.parse(cessSlabInputTextEditingController.text.toString());

                                    singleProductStockInwardCESSUnitAmount = singleProductStockInwardCESSSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                    singleProductStockInwardCESSAmount = singleProductStockInwardCESSSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;

                                    singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount +
                                        singleProductStockInwardSGSTAmount +
                                        singleProductStockInwardIGSTAmount +
                                        singleProductStockInwardCESSAmount;

                                    singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount +
                                        singleProductStockInwardSGSTUnitAmount +
                                        singleProductStockInwardIGSTUnitAmount +
                                        singleProductStockInwardCESSUnitAmount;

                                    setState(() {

                                    });

                                    FocusScope.of(context).requestFocus(confirmInputDetailsButtonFocusNode);
                                  }
                              ),
                            ),
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardCESSUnitAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),)
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardCESSAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  color: Colors.black,
                                ),
                              )
                          )
                        ],
                      )
                  ),
                  Container(
                    child:Text('TOTAL GST'),
                  ),
                  Container(
                    child:Text(singleProductStockInwardTotalGSTAmount.toString()),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: appBar.preferredSize.height,
                    child:
                    Row(
                        children:[
                          Expanded(
                              child:Text('SGST')
                          ),
                          Expanded(
                              child:Text('CGST')
                          ),
                          Expanded(
                              child:Text('IGST')
                          ),
                          Expanded(
                              child:Text('CESS')
                          ),
                        ]
                    ),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                          Row(
                            children:[
                              Expanded(
                                  child:Text(singleProductStockInwardSGSTAmount.toString())
                              ),
                              Expanded(
                                  child:Text(singleProductStockInwardCGSTAmount.toString())
                              ),
                              Expanded(
                                  child:Text(singleProductStockInwardIGSTAmount.toString())
                              ),
                              Expanded(
                                  child:Text(singleProductStockInwardCESSAmount.toString())
                              ),
                            ]
                          ),
                  ),

                  SizedBox(
                    width:MediaQuery.of(context).size.width,
                    child: RawKeyboardListener(
                      focusNode: confirmInputDetailsButtonFocusNode,
                      onKey: null,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: (confirmInputDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                          border: Border.all(color:(confirmInputDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
                          child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: (confirmInputDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                              ),
                              onPressed: (){
                                print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossUnitPrice.toString());
                                print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossTotalAmount.toString());
                                print('RequestLandingPrice:Scheme Discount' + singleProductStockInwardSchemeDiscount.toString());
                                print('RequestLandingPrice:Scheme Discount As Percentage' + singleProductStockInwardSchemeDiscountAsPercentage.toString());
                                print('RequestLandingPrice:Taxable Unit Price' + singleProductStockInwardTaxableUnitPrice.toString());
                                print('RequestLandingPrice:Qty' + singleProductStockInwardQuantity.toString());
                                print('RequestLandingPrice:CGST:' + singleProductStockInwardCGSTSlab.toString());
                                print('RequestLandingPrice:SGST:' + singleProductStockInwardSGSTSlab.toString());
                                print('RequestLandingPrice:IGST:' + singleProductStockInwardIGSTSlab.toString());
                                print('RequestLandingPrice:CESS:' + singleProductStockInwardCESSSlab.toString());
                                print('RequestLandingPrice:CGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCGSTSlab / 100).toString());
                                print('RequestLandingPrice:SGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardSGSTSlab / 100).toString());
                                print('RequestLandingPrice:IGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardIGSTSlab / 100).toString());
                                print('RequestLandingPrice:CESS Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCESSSlab / 100).toString());

                                taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();

                                singleProductStockInwardTaxableAmount = singleProductStockInwardGrossTotalAmount - singleProductStockInwardSchemeDiscount;
                                singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;

                                singleProductStockInwardLandingPrice = (singleProductStockInwardTaxableAmount) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardSGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardIGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCESSSlab / 100);
                                landingPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();
                                print(singleProductStockInwardLandingPrice.toString());
                                singleProductStockInwardUnitLandingPrice = singleProductStockInwardLandingPrice / singleProductStockInwardQuantity;
                                FocusScope.of(context).requestFocus(landingPriceInputTextFieldFocusNode);
                              },
                              child: Text('CONFIRM INPUT DETAILS')
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child:Text('LANDING PRICE'),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:null,
                        focusNode: landingPriceTextFieldFocusNode,
                        child: TextFormField(
                            focusNode: landingPriceInputTextFieldFocusNode,
                            controller: landingPriceInputTextEditingController,
                            textCapitalization: TextCapitalization.characters,
                            keyboardType: TextInputType.number,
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
                            onFieldSubmitted: (value) {
                              inputValue = value;
                              singleProductStockInwardLandingPrice = double.parse(landingPriceInputTextEditingController.text.toString());
                              FocusScope.of(context).requestFocus(confirmLandingPriceButtonFocusNode);
                            }
                        ),
                      )
                  ),
                  SizedBox(
                    width:MediaQuery.of(context).size.width,
                    child: RawKeyboardListener(
                      focusNode: confirmLandingPriceButtonFocusNode,
                      onKey: null,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: (confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                          border: Border.all(color:(confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
                          child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: (confirmLandingPriceButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                              ),
                              onPressed: (){
                                if(double.parse(singleProductStockInwardLandingPrice.toString()) > 0)
                                  Navigator.of(context).pop(singleProductStockInwardUnitLandingPrice);
                              },
                              child: Text('CONFIRM STOCK INWARD QTY')
                          ),
                        ),
                      ),
                    ),
                  ),

                  // SizedBox(
                  //   width:MediaQuery.of(context).size.width,
                  //   child: RawKeyboardListener(
                  //     focusNode: confirmLandingPriceButtonFocusNode,
                  //     onKey: null,
                  //     child: Container(
                  //       decoration: BoxDecoration(
                  //         shape: BoxShape.rectangle,
                  //         color: (confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                  //         border: Border.all(color:(confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  //       ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
                  //         child: ElevatedButton(
                  //             style: ButtonStyle(
                  //                 backgroundColor: (confirmLandingPriceButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                  //             ),
                  //             onPressed: (){
                  //               print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossUnitPrice.toString());
                  //               print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossTotalAmount.toString());
                  //               print('RequestLandingPrice:Scheme Discount' + singleProductStockInwardSchemeDiscount.toString());
                  //               print('RequestLandingPrice:Scheme Discount As Percentage' + singleProductStockInwardSchemeDiscountAsPercentage.toString());
                  //               print('RequestLandingPrice:Taxable Unit Price' + singleProductStockInwardTaxableUnitPrice.toString());
                  //               print('RequestLandingPrice:Qty' + singleProductStockInwardQuantity.toString());
                  //               print('RequestLandingPrice:CGST:' + singleProductStockInwardCGSTSlab.toString());
                  //               print('RequestLandingPrice:SGST:' + singleProductStockInwardSGSTSlab.toString());
                  //               print('RequestLandingPrice:IGST:' + singleProductStockInwardIGSTSlab.toString());
                  //               print('RequestLandingPrice:CESS:' + singleProductStockInwardCESSSlab.toString());
                  //               print('RequestLandingPrice:CGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCGSTSlab / 100).toString());
                  //               print('RequestLandingPrice:SGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardSGSTSlab / 100).toString());
                  //               print('RequestLandingPrice:IGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardIGSTSlab / 100).toString());
                  //               print('RequestLandingPrice:CESS Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCESSSlab / 100).toString());
                  //
                  //               taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
                  //
                  //               singleProductStockInwardTaxableAmount = singleProductStockInwardGrossTotalAmount - singleProductStockInwardSchemeDiscount;
                  //               singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
                  //
                  //               singleProductStockInwardLandingPrice = (singleProductStockInwardTaxableAmount) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardSGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardIGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCESSSlab / 100);
                  //               landingPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();
                  //               print(singleProductStockInwardLandingPrice.toString());
                  //               singleProductStockInwardUnitLandingPrice = singleProductStockInwardLandingPrice / singleProductStockInwardQuantity;
                  //             },
                  //             child: Text('CONFIRM LANDING PRICE')
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
//                   SizedBox(
//                     height:appBar.preferredSize.height,
//                     width: MediaQuery.of(context).size.width,
//                     child: TextField(
//                       controller:landingPriceInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         print(singleProductStockInwardLandingPrice.toString());
//                         if(double.parse(singleProductStockInwardLandingPrice.toString()) > 0)
//                           Navigator.of(context).pop(singleProductStockInwardUnitLandingPrice);
//                       },
//                     ),
//                   ),
//                   Container(
//                     height:100.0,
//                     child: TextField(
//                       controller:cessSlabInputTextEditingController,
//                       textCapitalization: TextCapitalization.characters,
//                       keyboardType: TextInputType.number,
//                       minLines: 3,
//                       maxLines: 3,
// //                    keyboardType: TextInputType.text,
//                       style:TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight:FontWeight.bold,
//                         fontSize: 24.0,
//                         color:Colors.black,
//                       ),
//                       autofocus: true,
//                       textAlign: TextAlign.center,
//                       cursorColor: Colors.black,
//                       cursorWidth: 8.0,
//                       decoration: InputDecoration(
//                           hintStyle: TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontSize: 30.0,
//                               fontWeight: FontWeight.bold)),
//                       onSubmitted: (value) {
//                         inputValue = value;
//                         cessSlab = cessSlabInputTextEditingController.text;
//                         singleProductStockInwardCESSSlab = double.parse(cessSlabInputTextEditingController.text.toString());
//
//                       },
//                     ),
//                   ),
//                   Container(
//                     width: MediaQuery.of(context).size.width,
//                     child: ElevatedButton(
//                         // color:Colors.blue,
//                         onPressed:(){
//                           print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossUnitPrice.toString());
//                           print('RequestLandingPrice:Gross Unit Price' + singleProductStockInwardGrossTotalAmount.toString());
//                           print('RequestLandingPrice:Scheme Discount' + singleProductStockInwardSchemeDiscount.toString());
//                           print('RequestLandingPrice:Scheme Discount As Percentage' + singleProductStockInwardSchemeDiscountAsPercentage.toString());
//                           print('RequestLandingPrice:Taxable Unit Price' + singleProductStockInwardTaxableUnitPrice.toString());
//                           print('RequestLandingPrice:Qty' + singleProductStockInwardQuantity.toString());
//                           print('RequestLandingPrice:CGST:' + singleProductStockInwardCGSTSlab.toString());
//                           print('RequestLandingPrice:SGST:' + singleProductStockInwardSGSTSlab.toString());
//                           print('RequestLandingPrice:IGST:' + singleProductStockInwardIGSTSlab.toString());
//                           print('RequestLandingPrice:CESS:' + singleProductStockInwardCESSSlab.toString());
//                           print('RequestLandingPrice:CGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCGSTSlab / 100).toString());
//                           print('RequestLandingPrice:SGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardSGSTSlab / 100).toString());
//                           print('RequestLandingPrice:IGST Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardIGSTSlab / 100).toString());
//                           print('RequestLandingPrice:CESS Value:' + (singleProductStockInwardGrossTotalAmount * singleProductStockInwardCESSSlab / 100).toString());
//
//                           taxableAmountInputTextEditingController.text = singleProductStockInwardTaxableAmount.toString();
//
//                           singleProductStockInwardTaxableAmount = singleProductStockInwardGrossTotalAmount - singleProductStockInwardSchemeDiscount;
//                           singleProductStockInwardTaxableUnitPrice = singleProductStockInwardTaxableAmount / singleProductStockInwardQuantity;
//
//                           singleProductStockInwardLandingPrice = (singleProductStockInwardTaxableAmount) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardSGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardIGSTSlab / 100) + (singleProductStockInwardTaxableAmount * singleProductStockInwardCESSSlab / 100);
//                           landingPriceInputTextEditingController.text = singleProductStockInwardLandingPrice.toString();
//                           print(singleProductStockInwardLandingPrice.toString());
//                           singleProductStockInwardUnitLandingPrice = singleProductStockInwardLandingPrice / singleProductStockInwardQuantity;
//                           // if(double.parse(landingPrice.toString()) > 0)
//                           //   Navigator.of(context).pop(landingPrice);
//                         },
//                         child:Text('CONFIRM',
//                             style:TextStyle(
//                               fontFamily: 'Montserrat',
//                               fontWeight:FontWeight.bold,
//                               fontSize: 24.0,
//                               color:Colors.white,
//                             ))
//                     ),
//                   ),


                ],
              )

          )
      )));

  }
}
