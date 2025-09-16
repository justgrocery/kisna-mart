import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:store_admin/pages/product-update-category-brand.dart';

import '../../main.dart';


class UpdateProductSelectCategory extends StatefulWidget {
  const UpdateProductSelectCategory({super.key});

  @override
  _UpdateProductSelectCategoryState createState() => _UpdateProductSelectCategoryState();
}

class _UpdateProductSelectCategoryState extends State<UpdateProductSelectCategory> {

  @override
  void initState() {
    // TODO: implement initState
    categorySearchResults = <String>[];
    categorySearchResults = productCategories;
  }
  @override
  Widget build(BuildContext context) {
   if(retrievingBrands)
     return
       Scaffold(
         appBar:
         AppBar(
           title:Text(
               'Change Product Brand',
               style:TextStyle(
                 fontFamily: 'Montserrat',
                 fontSize:12.0,
                 fontWeight: FontWeight.bold,
               )
           ),
         ),
         body:
         Container(
           color: Colors.white,
           child: Dialog(
             child: new Row(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Expanded(
                     flex:2,
                     child: new CircularProgressIndicator()
                 ),
                 SizedBox(width:10.0),
                 Expanded(
                     flex:12,
                     child: Text("Retrieving Brands,",
                         style:TextStyle(
                           fontFamily: 'Montserrat',
                           fontSize:12.0,
                           fontWeight: FontWeight.bold,
                         )
                     )
                 ),
               ],
             ),
           ),
         ),
       );
   else
      return
        Scaffold(appBar:
        AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          leading:IconButton(
            icon:const Icon(Icons.keyboard_backspace),
            onPressed:(){
              // Navigator.of(context).pop();
              // Navigator.of(context).push<dynamic>(
              //     MaterialPageRoute<dynamic>(
              //         builder:(BuildContext context){
              //           return ProductUpdateCategoryBrand();
              //         }
              //     )
              // );
            }
          ),
          title:const Text(
              'SELECT CATEGORY',
              style:TextStyle(
                fontFamily: 'Montserrat',
                fontSize:24.0,
                fontWeight: FontWeight.bold,
              )
          ),
        ),
            body:
            Column(
                children:<Widget>[

                  Expanded(
                    flex:2,
                    child: TextField(
                      autofocus: false,
                      decoration: const InputDecoration(
                          hintText: 'Search Category...',
                          hintStyle: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize:24.0,
                              fontWeight: FontWeight.bold,
                              color:Colors.black
                          )
                      ),
                      onChanged: (value){
//                        print(value);
                        if(value.isNotEmpty)
                        {
                          categorySearchResults = [];
                          for (var category in productCategories) {
                            if(category.toLowerCase().contains(value.toLowerCase()))
                            {
                              categorySearchResults.add(category);
                            }
                          }
                          setState(() {

                          });
                        }
                      },
                    ),
                  ),
                  Expanded(
                    flex:20,
                    child: ListView.builder(
                      itemCount:categorySearchResults.length,
                      itemBuilder: (BuildContext context, int index){
                        return Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ElevatedButton(
                            // color:Colors.blue,
                            child: Text(categorySearchResults[index],
                                style:const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize:24.0,
                                    fontWeight: FontWeight.bold,
                                    color:Colors.white
                                )),
                            onPressed: (){
                              selectedCategory = categorySearchResults[index];
                              if (kDebugMode) {
                                print(selectedCategory);
                              }
                              Navigator.of(context).pop(selectedCategory);
                            },
                          ),
                        );
                      },
                    ),
                  )
                ]
              //  DropdownButton(
              //     hint: Text('Select Brand'), // Not necessary for Option 1
              //     value: selectedBrand,
              //     onChanged: (newValue) {
              //       setState(() {
              //         selectedBrand = newValue;
              //       });
              //     },
              //     underline: Container(
              //             height: 2,
              //             color: Colors.deepPurpleAccent,
              //           ),
              //     items: brands.map((Brand brand) {
              //       return DropdownMenuItem(
              //         child: new Text(brand.brandName),
              //         value: brand,
              //       );
              //     }).toList(),
              //   ),
            )
        );
  }
}