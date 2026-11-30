///File name : farmer_profile_screen.dart
///Developer: Parmar Mahendra
///Date: 7th June 2023
///Purpose : profile view

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/FarmerDetails/Api/farmerInfo_request.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/FarmerDetails/Api/farmerInfo_state.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Profile%20Screen/Api/FarmerEditprofile_response.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Profile%20Screen/Api/FarmerEditprofile_state.dart';
import 'package:milk_basket/main.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_style_fix.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/app_bar_widget.dart';
import '../../../Utils/app_utils.dart';
import '../../../Utils/bottomsheet_header.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/globalButton.dart';
import '../../../Utils/globalTextFiled.dart';
import '../FarmerDetails/Api/farmerInfo_bloc.dart';
import '../FarmerDetails/Api/farmerInfo_response.dart';
import '../Menu Screen/farmer_menu_screen.dart';
import 'Api/FarmerEditprofile_bloc.dart';
import 'Api/FarmerEditprofile_request.dart';

class ProfileFarmerScreen extends StatefulWidget {
  const ProfileFarmerScreen({Key? key}) : super(key: key);

  @override
  State<ProfileFarmerScreen> createState() => _ProfileFarmerScreenState();
}

class _ProfileFarmerScreenState extends State<ProfileFarmerScreen> {
  final _formKey = GlobalKey<FormState>();
  CroppedFile? profilePhoto;
  CroppedFile? qrPhoto;
  bool isEdit = false;
  //
  // String? fileName = profilePhoto.path.split('/').last;
  // String extension = fileName.split('.').last;


  bool imageSizeError = false;
  TextEditingController profilepicController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController qrController = TextEditingController();
  TextEditingController upiController = TextEditingController();
  

  FarmerInfoBloc farmerInfoBloc = FarmerInfoBloc();
  FarmerData farmerdata = FarmerData();
  FarmerEditProfileBloc farmerEditProfileBloc = FarmerEditProfileBloc();
  FarmerEditProfileRequest farmerEditProfileRequest = FarmerEditProfileRequest();
  FarmerInfoRequest farmerInfoRequest = FarmerInfoRequest();
  FarmerEditProfileResponse editProfileResponse =FarmerEditProfileResponse();


  dynamic qrPhotoSelect;
  dynamic profilePhotoSelect;

  /// Farmer Information
  listenForFarmerInfo() {
    farmerInfoBloc.farmerState.listen((value) async {
      print("Value is is ${value}");

      if (value.isCompleted()) {
        if (value.data!.data!.name!.isNotEmpty) {
        farmerdata = value.data!.data!;
        nameController.text = farmerdata.name.toString();
        emailController.text = farmerdata.email.toString();
        mobileController.text = farmerdata.mobile.toString();
        // upiController.text = farmerdata.upiId.toString();
        // SharedPreference.localStorage.setString(SharedPrefConstraint.qrcode, farmerdata.upiId!);

        // SharedPreference.localStorage.setString(SharedPrefConstraint.qrcode, farmerdata.qrcode!);
        // qrPhotoSelect = SharedPreference.localStorage.getString(SharedPrefConstraint.qrcode);

        SharedPreference.localStorage.setString(SharedPrefConstraint.profile, farmerdata.image!);
        profilePhotoSelect = SharedPreference.localStorage.getString(SharedPrefConstraint.profile);

        print("Qr Photo select is is is is ${qrPhotoSelect}");
          setState(() {});

        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }});
  }




  getAll(){
    farmerInfoRequest.id = SharedPreference.localStorage.getString(SharedPrefConstraint.mrId).toString();
    farmerInfoBloc.farmerMe(farmerInfoRequest: farmerInfoRequest);
    listenForFarmerInfo();
  }


  listenForEditProfile() {
    farmerEditProfileBloc.farmerEditProfileState.listen((value) async {
      print("value${value}");
      if (value.isCompleted()) {

        if (value.data!.data!.id != null) {
          setState(() {
            // indicator = false;
          });
          // "${value.data!.data!}".showToast(context);
        } else {
          value.data!.data!.toString().showToast(context);
          setState(() {
            // indicator = false;
          });
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong2.showToast(context);
        setState(() {
          // indicator = false;
        });
      }
    });
  }

  /// display a error message for not select a Image

  @override
  void initState() {
   listenForEditProfile();
    getAll();
    super.initState();
  }


  Widget _userProfileViewMain(Size size,context) => StreamBuilder<FarmerInfoState>(
      stream: farmerInfoBloc.farmerState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return SizedBox(
              height: size.height * 0.7,
              child: Center(child: CustomLoader(size: size.width * 0.2)));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget1(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget1(size);
        }
        return mainWidget1(size);
      });


  /// Stream Builder
  Widget _editUserProfileMain(Size size,context) => StreamBuilder<FarmerEditProfileState>(
      stream: farmerEditProfileBloc.farmerEditProfileState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return SizedBox(
              height: size.height * 0.7,
              child: Center(child: CustomLoader(size: size.width * 0.2)));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget1(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget1(size);
        }
        return mainWidget1(size);
      });



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return
      WillPopScope(
        onWillPop: () async {
     AppUtils.backScreen(context);
      return false;
    },
        child: Scaffold(
          body: Form(
            key: _formKey,
            child: Column(
              children: [
                AppBarWidget(
                    icon: Icons.arrow_back,
                    appName: StringConstraint.editProfile,
                    onTap: () => AppUtils.backScreen(context)),
            isEdit == true ? _editUserProfileMain(size,context) : _userProfileViewMain(size,context)
              ],
            ),
          ),
          bottomNavigationBar: Container(
            height: MediaQuery.of(context).size.height * 0.07,
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: size.height * 0.011,
                  left: size.width * 0.15,
                  right: size.width * 0.15),
              child: GlobalButton(
                onTap: () async {
                  try {
                    setState(() {
                      isEdit = true;
                    });

                    // Rest of your code here
                    print(" ======================= qrphoto${profilePhoto}");
                    // print(profilePhoto!.path);

                    farmerEditProfileRequest.name = nameController.text;
                    farmerEditProfileRequest.mobile = mobileController.text;
                    farmerEditProfileRequest.email = emailController.text;
                    farmerEditProfileRequest.upiId = "0987654321@ybl";
                    // farmerEditProfileRequest.qrcode = profilePhoto == null ? null : await MultipartFile.fromFile(profilePhoto!.path, filename: profilePhoto?.path.split('/').last);
                    farmerEditProfileRequest.image  =
                    profilePhoto == null ?
                    null : await MultipartFile.fromFile(profilePhoto!.path, filename: profilePhoto?.path.split('/').last);
                    print("profilePhoto===========================${profilePhoto}");
                    print("SharedPrefConstraint.profile===========================${SharedPrefConstraint.profile.isEmpty}");

                    print("FFFFFFFF${farmerEditProfileRequest.toJson()}");
                    farmerEditProfileBloc.FarmerEditProfileDS(
                        farmerEditProfileRequest:
                        farmerEditProfileRequest);
                    AppUtils.backScreen(context);

                  } catch (e) {
                    print("Error while saving profile: $e");
                  }




                },
                buttonName: StringConstraint.profileSave,
                width: size.width * 0.03,
                fontSize: size.height * 0.02,
                color: ColorConstraint.appSecondaryColor,
                textColor: ColorConstraint.appPrimaryColor,
                borderColor: ColorConstraint.appPrimaryColor,
              ),
            ),
          ),
        ),
      );
  }


    mainWidget1(Size size) {
     return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.0, horizontal: size.width * 0.03),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: size.height * 0.02,
                  ),

                  ///User Profile Pic
                  Stack(
                    children: [
                      ClipOval(
                        child: profilePhoto != null ?
                        ClipOval(
                          child: Container(
                            height: size.height * 0.15,
                            width: size.height * 0.15,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: ColorConstraint
                                      .appSecondaryColor),
                            ),
                            child: Image.file(
                              File(profilePhoto!.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ) : profilePhotoSelect != "" ?
                        ClipOval(
                          child: InkWell(
                            onTap: (){
                              chooseFromGalleryOrCamera("profile");
                              print("scscdcdcdcdcdcdc");
                            },
                            child: Container(
                              height: size.height * 0.15,
                              width: size.height * 0.15,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: ColorConstraint
                                        .appSecondaryColor),
                              ),
                              child: Image.network(
                                profilePhotoSelect.toString(),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        )
                            : InkWell(
                                onTap: () {
                                  chooseFromGalleryOrCamera("profile");
                                },
                                child: Container(
                                  height: size.height * 0.15,
                                  width: size.height * 0.15,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: ColorConstraint
                                            .appSecondaryColor),
                                  ),
                                  child: Icon(
                                    Icons.camera_alt_outlined,
                                    color: Colors.black,
                                    size: size.width * 0.08,
                                  ),
                                ),
                              )

                      ),
                      profilePhoto != null || profilePhotoSelect != ""
                          ? Positioned(
                              left: size.width * 0.22,
                              top: size.height * 0.091,
                              child: InkWell(
                                onTap: () {

                                  setState(() {
                                    profilePhoto = null;
                                    profilePhotoSelect = "";


                                  });
                                },
                                child: Container(
                                  height: size.height * 0.07,
                                  width: size.width * 0.07,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorConstraint.appPrimaryColor,
                                  ),
                                  child: const Icon(
                                    Icons.delete,
                                    color:
                                        ColorConstraint.appSecondaryColor,
                                  ),
                                ),
                              ))
                          : const SizedBox.shrink(),
                    ],
                  ),

                  /// name
                  GlobalTextFiled(
                      controller: nameController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      maxLine: 1,
                      autofocus: false,
                      isRequired: true,
                      inputType: TextInputType.text,
                      hintName: StringHintConstraint.enterYourName,
                      titleName: StringConstraint.name,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.sentences,
                      inputFormatters: const []),

                  /// Email
                  GlobalTextFiled(
                      controller: emailController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      maxLine: 1,
                      autofocus: false,
                      readOnly: false,
                      isRequired: true,
                      inputType: TextInputType.text,
                      hintName: StringHintConstraint.enterYourName,
                      titleName: StringConstraint.emailID,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.sentences,
                      inputFormatters: const []),

                  /// phone
                  GlobalTextFiled(
                      controller: mobileController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      maxLine: 1,
                      autofocus: false,
                      readOnly: true,
                      isRequired: true,
                      inputType: TextInputType.number,
                      hintName: StringHintConstraint.enterYourMobileNo,
                      titleName: StringConstraint.mobileNo,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.sentences,
                      inputFormatters: const []),

                  /// upi id
                ],
              ),
            ),
          ),
        );
   }

  chooseFromGalleryOrCamera(String name) {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.23,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  children: [
                    BottomSheetHeader(
                      text: StringConstraint.chooseFrom,
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      showFilterIcon: false,
                    ),
                    Container(
                      height: size.height,
                      width: size.width,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              addImageFunction(0, name);
                              //addqrImageFunction(0);
                              AppUtils.backScreen(context);
                            },
                            child: SizedBox(
                              height: size.height * 0.05,
                              width: size.width * 0.4,
                              child: ListTile(
                                title: Icon(
                                  Icons.photo_outlined,
                                  size: size.width * 0.075,
                                  color: Colors.black,
                                ),
                                trailing: Text(
                                  StringConstraint.gallery,
                                  style: GlobalFontStyle.productPriceFontStyle(
                                      context),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          InkWell(
                            onTap: () {
                              addImageFunction(1, name);
                              // addqrImageFunction(1);
                              AppUtils.backScreen(context);
                            },
                            child: SizedBox(
                              height: size.height * 0.05,
                              width: size.width * 0.4,
                              child: ListTile(
                                title: Icon(Icons.camera_alt_outlined,
                                    size: size.width * 0.075,
                                    color: Colors.black),
                                trailing: Text(StringConstraint.camera,
                                    style:
                                        GlobalFontStyle.productPriceFontStyle(
                                            context)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          });
        });
  }

  getUserSelectedImage(ImageSource imageSource, bool isProfilephoto) async {
    try {

      final ImagePicker picker = ImagePicker();
      final pickedFile =
          await picker.pickImage(source: imageSource, imageQuality: 20);
      File file = File(pickedFile!.path);
      final bytes = file.readAsBytesSync().lengthInBytes;
      final kb = bytes / 1024;
      final mb = kb / 1024;
      // print('MBBBB =========>>>>>>> $mb');
      if (mb < 10.00) {
        List<CropAspectRatioPreset> aspectRatioPresets = [];
        if (isProfilephoto) {
          aspectRatioPresets = [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ];
        } else {
          aspectRatioPresets = [CropAspectRatioPreset.square];
        }

        CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: pickedFile.path,
          compressFormat: ImageCompressFormat.png,
          cropStyle: CropStyle.rectangle,
          aspectRatioPresets: aspectRatioPresets,
          uiSettings: [
            AndroidUiSettings(
                toolbarTitle: 'Crop Your Image',
                toolbarWidgetColor: Colors.black,
                toolbarColor: ColorConstraint.appSecondaryColor,
                initAspectRatio: CropAspectRatioPreset.ratio16x9),
            IOSUiSettings(
              title: 'Crop Your Image',
            )
          ],
        );
        // print("${croppedFile!.path}:::::::::");
        return croppedFile;
      } else {
        setState(() {
          imageSizeError = true;
        });
        //print('Your Image is too large, Maximum allowed size is 10 MB');
      }
    } catch (e) {
      setState(() {
        imageSizeError = false;
      });
      debugPrint(e.toString());
    }
  }

  addImageFunction(int i, String name) async {
      try {
      if (name == "profile") {
        if (i == 0) {
          CroppedFile imageData =
              await getUserSelectedImage(ImageSource.gallery, true);
          // ignore: unnecessary_null_comparison
          if (imageData != null) {
            setState(() {
              profilePhoto = imageData;
            });
            print("====================> i am profile click");
            print("====================> i am profile path $profilePhoto");
            String? fileName = profilePhoto?.path.split('/').last;
            // String extension = fileName!.split('.').last;
            // print("extension ======> ${extension}");
            print("profilefilename =======> ${fileName}");
          } else {
            //  print("Image not Selected");
          }
        } else if (i == 1) {
          CroppedFile imageData =
              await getUserSelectedImage(ImageSource.camera, true);
          // ignore: unnecessary_null_comparison
          if (imageData != null) {
            setState(() {
              //print(imageData);
              profilePhoto = imageData;
              //print(coverPhoto);
              print("====================> i am profile click for camera");
              print("====================> i am profile path $profilePhoto");
              String? fileName = profilePhoto?.path.split('/').last;
              // String extension = fileName!.split('.').last;
              // print("extension ======> ${extension}");
              print("profilefilename =======> ${fileName}");

            });
          } else {
            //print("Image not Selected");

          }
        }
      }
      if (name == "qr") {
        if (i == 0) {
          CroppedFile imageData =
              await getUserSelectedImage(ImageSource.gallery, false);
          // ignore: unnecessary_null_comparison
          if (imageData != null) {
            setState(() {
              //print(imageData);
              qrPhoto = imageData;
              //print(coverPhoto);
              print("====================> i am QR click ");
              print("====================> i am QR path ${imageData.path}");
              String? qrfileName = qrPhoto?.path.split('/').last;
              // String qrextension = qrfileName!.split('.').last;
              // print("extension ======> ${qrextension}");
              print("qrfilename =======> ${qrfileName}");
            });
          } else {
            //print("Image not Selected");
          }
        } else if (i == 1) {
          CroppedFile imageData =
              await getUserSelectedImage(ImageSource.camera, false);
          // ignore: unnecessary_null_comparison
          if (imageData != null) {
            setState(() {
              //print(imageData);
              qrPhoto = imageData;
              //print(coverPhoto);
              print("====================> i am QR click for camera ");
              print("====================> i am QR path $qrPhoto");
              String? qrfileName = qrPhoto?.path.split('/').last;
              // String qrextension = qrfileName!.split('.').last;
              // print("extension ======> ${qrextension}");
              print("qrfilename =======> ${qrfileName}");
            });
          } else {
            //print("Image not Selected");
          }
        }
      }
    } catch (e) {
      //print("Something Went Wrong");
    }
  }
}
