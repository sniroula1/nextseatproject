import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class ImagePickerHelper{
  static Future<File?> showImagePickerOption(BuildContext context) async{
    return showDialog<File>(
        context: context,
        builder: (BuildContext context){
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: Text('Pick an image'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.camera_alt_outlined),
                  title: Text('Camera'),
                  onTap: () async{
                    final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
                    Navigator.pop(context, pickedFile != null ? File(pickedFile.path) : null);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.photo_library_outlined),
                  title: Text('Gallery'),
                  onTap: () async {
                    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
                    Navigator.pop(context, pickedFile != null ? File(pickedFile.path) : null);
                  },
                ),
              ],
            ),
          );
        }
    );
  }
}