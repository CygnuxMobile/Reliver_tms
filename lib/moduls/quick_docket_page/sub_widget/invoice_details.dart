// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:reliver_tms/moduls/quick_docket_page/quick_docket_controller.dart';
// import 'package:reliver_tms/widgets/tost.dart';
// import '../../../model/quick_docket_model/quick_docket_submit_models/new_quick_docket.dart';
// import '../../../model/quick_docket_model/quick_docket_submit_models/quick_docket_request.dart';
// import '../../../widgets/app_size.dart';
// import '../../../widgets/tms_button.dart';
//
// class InvoiceDetail extends StatefulWidget {
//   const InvoiceDetail({Key? key}) : super(key: key);
//
//   @override
//   State<InvoiceDetail> createState() => _InvoiceDetailAlertDialogState();
// }
//
// class _InvoiceDetailAlertDialogState extends State<InvoiceDetail> {
//   QuickDocketController quickDocketController =
//       Get.find<QuickDocketController>();
//   TextEditingController eWayBillNoController = TextEditingController();
//   TextEditingController invoiceNoController = TextEditingController();
//   RxBool isInvoiceTrue = false.obs;
//   RxBool isEWayTrue = false.obs;
//   RxList<String> invoiceImages = <String>[].obs;
//   RxList<String> eWayBillImages = <String>[].obs;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Invoice Details',
//           style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xff232F34),
//         elevation: 0,
//         leading: IconButton(
//             onPressed: () {
//               Get.back();
//             },
//             icon: const Icon(
//               Icons.arrow_back_rounded,
//               color: Colors.white,
//             )),
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Container(
//             width: double.maxFinite,
//             child: SingleChildScrollView(
//               child: Obx(
//                 () => Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: <Widget>[
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           width: 5,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(5),
//                                 border:
//                                     Border.all(color: Colors.grey, width: 1),
//                               ),
//                               padding: const EdgeInsets.only(left: 12),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Image(
//                                     image: AssetImage(
//                                       'assets/images/dashboardimages/Cheque.png',
//                                     ),
//                                     height: 30,
//                                   ),
//                                   Expanded(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(left: 8),
//                                       child: TextFormField(
//                                         controller: invoiceNoController,
//                                         decoration: const InputDecoration(
//                                           labelText: ' Invoice ',
//                                           labelStyle:
//                                               TextStyle(color: Colors.black),
//                                           border: InputBorder.none,
//                                         ),
//                                         onChanged: (value) {
//                                           if (mounted) {
//                                             if (value.isNotEmpty) {
//                                               isInvoiceTrue.value = true;
//                                             } else {
//                                               isInvoiceTrue.value = false;
//                                             }
//                                           }
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             if (isInvoiceTrue.value) ...{
//                               SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   border:
//                                       Border.all(color: Colors.grey, width: 1),
//                                 ),
//                                 padding: const EdgeInsets.only(left: 12),
//                                 width: double.infinity,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(10.0),
//                                   child: Column(
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           GestureDetector(
//                                             onTap: invoiceImagePick,
//                                             child: Image(
//                                               image: AssetImage(
//                                                 "assets/images/dashboardimages/image 27.png",
//                                               ),
//                                               height: 35,
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: 10,
//                                           ),
//                                           GestureDetector(
//                                             onTap: invoiceImagePickCamara,
//                                             child: Image(
//                                               image: AssetImage(
//                                                 "assets/images/dashboardimages/dslr-camera 1.png",
//                                               ),
//                                               height: 35,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 10,
//                               ),
//                               if (invoiceImages.isNotEmpty) ...{
//                                 Container(
//                                   height: AppSize.size(context).height * 0.10,
//                                   width: double.infinity,
//                                   child: invoiceImage(),
//                                 ),
//                               },
//                             },
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 10,
//                     ),
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           width: 5,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(5),
//                                 border:
//                                     Border.all(color: Colors.grey, width: 1),
//                               ),
//                               padding: const EdgeInsets.only(left: 12),
//                               width: double.infinity,
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Image(
//                                     image: AssetImage(
//                                       'assets/images/dashboardimages/E Way Bill no.png',
//                                     ),
//                                     height: 30,
//                                   ),
//                                   Expanded(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(left: 8),
//                                       child: TextFormField(
//                                         controller: eWayBillNoController,
//                                         decoration: const InputDecoration(
//                                           labelText: ' EWay Bill No ',
//                                           labelStyle:
//                                               TextStyle(color: Colors.black),
//                                           border: InputBorder.none,
//                                         ),
//                                         onChanged: (value) {
//                                           if (value.isNotEmpty) {
//                                             isEWayTrue.value = true;
//                                           } else {
//                                             isEWayTrue.value = false;
//                                           }
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             if (isEWayTrue.value) ...{
//                               SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(5),
//                                   border:
//                                       Border.all(color: Colors.grey, width: 1),
//                                 ),
//                                 padding: const EdgeInsets.only(left: 12),
//                                 width: double.infinity,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(10.0),
//                                   child: Column(
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           GestureDetector(
//                                             onTap: eWayImagePick,
//                                             child: Image(
//                                               image: AssetImage(
//                                                 "assets/images/dashboardimages/image 27.png",
//                                               ),
//                                               height: 35,
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: 10,
//                                           ),
//                                           GestureDetector(
//                                             onTap: eWayImagePickCamara,
//                                             child: Image(
//                                               image: AssetImage(
//                                                 "assets/images/dashboardimages/dslr-camera 1.png",
//                                               ),
//                                               height: 35,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 10,
//                               ),
//                               if (eWayBillImages.isNotEmpty) ...{
//                                 Container(
//                                   height: AppSize.size(context).height * 0.10,
//                                   width: double.infinity,
//                                   child: eWayImage(),
//                                 ),
//                               },
//                             },
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: TmsButton(
//           text: 'Add Invoice Details',
//           size: Size(double.infinity, AppSize.size(context).height * 0.06),
//           onPressed: () {
//             if (invoiceNoController.text.isEmpty &&
//                 invoiceImages.isEmpty &&
//                 eWayBillNoController.text.isEmpty &&
//                 eWayBillImages.isEmpty) {
//               print("all empty");
//             }else{
//               TmsToast.msg("Invoice Details add");
//               quickDocketController.invoiceDetailsList.add(DocketInvoiceList(
//                 invno: invoiceNoController.text,
//                 invImage: invoiceImages,
//                 eWayBillNo: eWayBillNoController.text,
//                 ewayBillImage: eWayBillImages,
//               ));
//             }
//
//             Get.back();
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget invoiceImage() {
//     return GridView.count(
//       scrollDirection: Axis.horizontal,
//       crossAxisCount: 1,
//       crossAxisSpacing: 20,
//       mainAxisSpacing: 20,
//       children: List.generate(invoiceImages.length, (index) {
//         return Padding(
//           padding: const EdgeInsets.all(3.0),
//           child: Stack(
//             children: [
//               Container(
//                 height: 80,
//                 width: 80,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     width: 3,
//                   ),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(7),
//                   child: Image.memory(
//                     base64Decode(invoiceImages[index]),
//                     fit: BoxFit.fill,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 0,
//                 right: 0,
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       invoiceImages.removeAt(index);
//                     });
//                   },
//                   child: Icon(
//                     CupertinoIcons.xmark_circle_fill,
//                     color: Colors.red,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   Widget eWayImage() {
//     return GridView.count(
//       scrollDirection: Axis.horizontal,
//       crossAxisCount: 1,
//       crossAxisSpacing: 20,
//       mainAxisSpacing: 20,
//       children: List.generate(eWayBillImages.length, (index) {
//         return Padding(
//           padding: const EdgeInsets.all(3.0),
//           child: Stack(
//             children: [
//               Container(
//                 height: 80,
//                 width: 80,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     width: 3,
//                   ),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(7),
//                   child: Image.memory(
//                     base64Decode(eWayBillImages[index]),
//                     fit: BoxFit.fill,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 0,
//                 right: 0,
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       eWayBillImages.removeAt(index);
//                     });
//                   },
//                   child: Icon(
//                     CupertinoIcons.xmark_circle_fill,
//                     color: Colors.red,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   Future<void> invoiceImagePick() async {
//     final List<XFile> selectedFiles = await ImagePicker().pickMultiImage();
//     List<String> tempImagesBase64 = [];
//     for (XFile file in selectedFiles) {
//       List<int> imageBytes = await File(file.path).readAsBytes();
//       String base64Image = base64Encode(imageBytes);
//       tempImagesBase64.add(base64Image);
//     }
//     setState(() {
//       invoiceImages.addAll(tempImagesBase64);
//     });
//   }
//
//   Future<void> invoiceImagePickCamara() async {
//     final XFile? capturedFile =
//         await ImagePicker().pickImage(source: ImageSource.camera);
//     if (capturedFile != null) {
//       List<int> imageBytes = await File(capturedFile.path).readAsBytes();
//       String base64Image = base64Encode(imageBytes);
//       setState(() {
//         invoiceImages.add(base64Image);
//       });
//     }
//   }
//
//   Future<void> eWayImagePick() async {
//     final List<XFile> selectedFiles = await ImagePicker().pickMultiImage();
//     List<String> tempImagesBase64 = [];
//     for (XFile file in selectedFiles) {
//       List<int> imageBytes = await File(file.path).readAsBytes();
//       String base64Image = base64Encode(imageBytes);
//       tempImagesBase64.add(base64Image);
//     }
//     setState(() {
//       eWayBillImages.addAll(tempImagesBase64);
//     });
//   }
//
//   Future<void> eWayImagePickCamara() async {
//     final XFile? capturedFile =
//         await ImagePicker().pickImage(source: ImageSource.camera);
//     if (capturedFile != null) {
//       List<int> imageBytes = await File(capturedFile.path).readAsBytes();
//       String base64Image = base64Encode(imageBytes);
//       setState(() {
//         eWayBillImages.add(base64Image);
//       });
//     }
//   }
// }
