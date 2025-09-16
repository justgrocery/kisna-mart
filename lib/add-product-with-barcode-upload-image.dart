import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../main.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AddProductWithBarcodeUploadImage extends StatefulWidget {
  const AddProductWithBarcodeUploadImage({super.key});

  @override
  _AddProductWithBarcodeUploadImageState createState() => _AddProductWithBarcodeUploadImageState();
}

class _AddProductWithBarcodeUploadImageState extends State<AddProductWithBarcodeUploadImage> {
   final storageRef = FirebaseStorage.instance.ref();

   // PlatformFile? file;
   // Future<void> uploadFile() async {
   //   final storageRef = FirebaseStorage.instance.ref();
   //   final uploadFile = File(selectedUploadImagePath);
   //   final metadata = SettableMetadata(contentType: "image/jpeg");
   //
   //   // Upload file and metadata to the path 'images/mountains.jpg'
   //   final uploadTask = storageRef
   //       .child("images")
   //        .child(selectedUploadImageName)
   //       .putFile(uploadFile, metadata);
   //
   //   // Listen for state changes, errors, and completion of the upload.
   //   uploadTask.snapshotEvents.listen((TaskSnapshot taskSnapshot) {
   //     switch (taskSnapshot.state) {
   //       case TaskState.running:
   //         final progress =
   //             100.0 * (taskSnapshot.bytesTransferred /
   //                 taskSnapshot.totalBytes);
   //         print("Upload is $progress% complete.");
   //         break;
   //       case TaskState.paused:
   //         print("Upload is paused.");
   //         break;
   //       case TaskState.canceled:
   //         print("Upload was canceled");
   //         break;
   //       case TaskState.error:
   //       // Handle unsuccessful uploads
   //         break;
   //       case TaskState.success:
   //         print('upload successful.');
   //         taskSnapshot.ref.getDownloadURL().then((value){
   //           newProductImageURL = value.toString();
   //           print(value.toString());
   //           Navigator.of(context).pop(newProductImageURL);
   //         });
   //         break;
   //     }
   //   });
   // }

   @override
  void initState() {
    super.initState();
    print('AddProductWithBarcodeUploadImage:' + selectedUploadImagePath);
    // uploadFile();
  }

  @override
  Widget build(BuildContext context) {
      return
        Scaffold(
            appBar: AppBar(
              title: Text('Add New Product'),
            ),
            body: Container(
              color: Colors.white,
              child: Dialog(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(flex: 2, child: new CircularProgressIndicator()),
                    SizedBox(width: 10.0),
                    Expanded(flex: 12, child: Text("Uploading Image.")),
                  ],
                ),
              ),
            ));
    }
}
