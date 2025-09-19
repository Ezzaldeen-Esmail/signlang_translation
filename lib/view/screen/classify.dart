import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/alert_message.dart';
import 'package:signlang_translation/view/widget/sidebar.dart';
import 'package:signlang_translation/view/widget/text_widget.dart';
import 'package:signlang_translation/controller/classify_image_api.dart';

class ClassifyScreen extends StatefulWidget {
  const ClassifyScreen({super.key});

  @override
  State<ClassifyScreen> createState() => _ClassifyScreenState();
}

class _ClassifyScreenState extends State<ClassifyScreen> {
  //
  String isImageUploade = "";
  bool isLoading = false;
  XFile? selectedImage;
  String? elements;

  String classifyResult = 'No Result Yet';

  UploadApiImage uploadImage = UploadApiImage();

  final picker = ImagePicker(); //allows us to pick image from gallery or camera

  pickImage() async {
    //this function to grab the image from camera
    final image = await picker.pickImage(
      source: ImageSource.camera,
      maxHeight: 224,
      maxWidth: 224,
    );
    selectedImage = XFile(image!.path);
    setState(() {});
  }

  pickGalleryImage() async {
    //this function to grab the image from gallery
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 224,
      maxWidth: 224,
    );
    selectedImage = XFile(image!.path);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.mainColor, AppColor.primaryColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: ListView(
              children: [
                SizedBox(
                  height: 30,
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      selectedImage != null
                          ? Image.file(
                              File(selectedImage!.path),
                            )
                          : const TextWidget(
                              data: 'اختر صورة',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                      const SizedBox(height: 20),

                      const SizedBox(height: 20),
                      // ButtonWidget(data: 'من المعرض', onPressed: pickGalleryImage),
                      MaterialButton(
                        onPressed: pickGalleryImage,
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 100, vertical: 15),
                            decoration: BoxDecoration(
                                color: AppColor.primaryColor,
                                borderRadius: BorderRadius.circular(15)),
                            child: const TextWidget(
                              data: ' اختر من المعرض',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                      const SizedBox(height: 20),
                      const SizedBox(height: 20),
                      Stack(
                        children: [
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              width: 230,
                              decoration: const BoxDecoration(
                                  color: AppColor.mainColor,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(15))),
                              child: MaterialButton(
                                onPressed: pickGalleryImage,
                                child: isLoading
                                    ? const CircularProgressIndicator()
                                    : Text(
                                        classifyResult,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 18),
                                      ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.mainColor,
        onPressed: () async {
          if (selectedImage != null) {
            uploadImageToAPI(selectedImage!);
          } else {
            showDialog(
              context: context,
              builder: (context) => const MessageAlert(
                title: "تنبية",
                content: "الرجاء اختيار صورة ",
                icon: Icon(
                  Icons.notification_important,
                  size: 70,
                  color: AppColor.mainColor,
                ),
              ),
            );
          }
        },
        child: const Icon(
          Icons.image_search,
          color: Colors.white,
        ),
      ),
      drawer: const SideBar(),
    );
  }

  void uploadImageToAPI(XFile image) async {
    setState(() {
      isLoading = true;
    });
    // it takes some time to uploade images
    Uint8List bytes = await image.readAsBytes();
    await UploadApiImage().uploadImage(bytes, image.name).then((value) {
      setState(() {
        isLoading = false;

        classifyResult = value;
      });
    }).onError((error, stackTrace) {
      setState(() {
        classifyResult = error.toString();
        isLoading = false;
      });
    });
  }
}
